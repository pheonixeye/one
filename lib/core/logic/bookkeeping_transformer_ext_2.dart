import 'package:one/models/bookkeeping/bookkeeping_direction.dart';
import 'package:one/models/bookkeeping/bookkeeping_item.dart';
import 'package:one/models/bookkeeping/bookkeeping_name.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/models/visits/visit.dart';

/// Canonical contract-aware bookkeeping for visit create/update.
///
/// Both create and update use the same billing-leg model so that the ledger
/// stays consistent:
/// - Only attended visits have billable legs.
/// - No contract: one collected patient leg.
/// - Booking application: collected patient leg + negative app-fee leg
///   (payable to the app, due next month on the configured due day).
/// - Insurance company: collected patient-share leg + to-be-collected company
///   leg (due after the configured due duration).
/// - Procedures are billed directly to the patient at clinic procedure rates;
///   contract fee schedules only define consultation and follow-up fees.
///
/// Updates append delta entries instead of mutating existing ledger rows.
extension BookkeepingItemsFromVisitExpanded on VisitExpanded {
  static const REGULAR_DUE_DATE_FOR_BOOKING_APPS = 10; // day 10 in the month

  static const REGULAR_DUE_DURATION_FOR_INSURANCE_COMPANIES =
      90; // 90 days after the visit

  /// Generates the initial bookkeeping entries for a newly created visit.
  List<BookkeepingItem> generateBookkeepingEntriesFromVisitCreate({
    required String item_id,
    required String collection_id,
    required String added_by,
    String? visit_data_id,
  }) {
    final legs = _buildBillingLegs(this);
    if (legs.isEmpty) {
      return const <BookkeepingItem>[];
    }

    return legs
        .map(
          (leg) => BookkeepingItem(
            id: '',
            item_name: BookkeepingName.visit_create.name,
            item_id: item_id,
            collection_id: collection_id,
            added_by: added_by,
            updated_by: '',
            amount: leg.amount,
            type: _directionFor(leg.amount),
            update_reason: '',
            auto_add: true,
            created: DateTime.now(),
            visit_id: id,
            visit_date: visit_date,
            visit_data_id: visit_data_id ?? '',
            patient_id: patient_id,
            procedure_id: '',
            supply_movement_id: '',
            contract_id: leg.contractId,
            status: leg.status,
            due_date: leg.dueDate,
          ),
        )
        .toList();
  }

  /// `this` is the old/current visit; [updated_visit] is the new state.
  ///
  /// Emits only append-only adjustment entries:
  /// - removed leg -> reverse the old amount;
  /// - added leg -> add the new amount;
  /// - existing leg -> emit the non-zero difference between old and new.
  List<BookkeepingItem> generateBookkeepingEntriesFromVisitUpdate({
    required VisitExpanded updated_visit,
    required String item_id,
    required String collection_id,
    required String added_by,
  }) {
    final oldVisit = this;

    // Non-financial edits must not touch the ledger.
    final financiallyRelevant =
        oldVisit.visit_status != updated_visit.visit_status ||
        oldVisit.visit_type != updated_visit.visit_type ||
        oldVisit.contract_id != updated_visit.contract_id ||
        oldVisit.clinic_id != updated_visit.clinic_id ||
        oldVisit.clinic.id != updated_visit.clinic.id;

    if (!financiallyRelevant) return const <BookkeepingItem>[];

    final oldLegs = _buildBillingLegs(oldVisit);
    final newLegs = _buildBillingLegs(updated_visit);

    final oldByKey = <String, _BillingLeg>{
      for (final leg in oldLegs) leg.key: leg,
    };
    final newByKey = <String, _BillingLeg>{
      for (final leg in newLegs) leg.key: leg,
    };

    final itemName = _resolveUpdateItemName(oldVisit, updated_visit);
    final entries = <BookkeepingItem>[];

    BookkeepingItem makeEntry({
      required _BillingLeg leg,
      required num amount,
      required String reason,
    }) {
      return BookkeepingItem(
        id: '',
        item_name: itemName.name,
        item_id: item_id,
        collection_id: collection_id,
        added_by: added_by,
        updated_by: added_by,
        amount: amount,
        type: _directionFor(amount),
        update_reason: reason,
        auto_add: true,
        created: DateTime.now(),
        visit_id: updated_visit.id,
        contract_id: leg.contractId,
        visit_date: updated_visit.visit_date,
        visit_data_id: '',
        procedure_id: '',
        patient_id: updated_visit.patient_id,
        supply_movement_id: '',
        status: leg.status,
        due_date: leg.dueDate,
      );
    }

    // 1) Reverse removed legs and adjust changed legs.
    for (final oldLeg in oldLegs) {
      final newLeg = newByKey[oldLeg.key];
      final reason = _buildUpdateReason(
        oldVisit,
        updated_visit,
        oldLeg,
        newLeg,
      );

      if (newLeg == null) {
        entries.add(
          makeEntry(
            leg: oldLeg,
            amount: -oldLeg.amount,
            reason: reason,
          ),
        );
        continue;
      }

      final delta = newLeg.amount - oldLeg.amount;
      if (delta != 0) {
        entries.add(
          makeEntry(
            leg: newLeg,
            amount: delta,
            reason: reason,
          ),
        );
      }
    }

    // 2) Add legs that did not exist before.
    for (final newLeg in newLegs) {
      if (oldByKey.containsKey(newLeg.key)) continue;
      final reason = _buildUpdateReason(
        oldVisit,
        updated_visit,
        null,
        newLeg,
      );
      entries.add(
        makeEntry(
          leg: newLeg,
          amount: newLeg.amount,
          reason: reason,
        ),
      );
    }

    return entries;
  }
}

// ---------------------------------------------------------------------------
// Billing leg model & calculations
// ---------------------------------------------------------------------------

const String _legConsultation = 'Consultation';
const String _legFollowUp = 'Follow Up';
const String _legProcedure = 'Procedure';
const String _legNotAttended = 'Not Attended';
const String _legAttended = 'Attended';

BookkeepingDirection _directionFor(num amount) {
  if (amount > 0) return BookkeepingDirection.IN;
  if (amount < 0) return BookkeepingDirection.OUT;
  return BookkeepingDirection.NONE;
}

List<_BillingLeg> _buildBillingLegs(VisitExpanded visit) {
  if (visit.visit_status == _legNotAttended) {
    return const <_BillingLeg>[];
  }

  final clinic = visit.clinic;

  // Procedures are not covered by contract fee schedules — bill the clinic fee
  // directly to the patient and do not attach a contract to this leg.
  if (visit.visit_type == _legProcedure) {
    if (clinic.procedure_fees == 0) return const <_BillingLeg>[];
    return [
      _BillingLeg(
        kind: _BillingLegKind.patient,
        contractId: '',
        contractType: ContractType.not_specified,
        amount: clinic.procedure_fees,
        status: BookkeepingItemStatus.collected,
        dueDate: visit.visit_date,
      ),
    ];
  }

  final isFollowUp = visit.visit_type == _legFollowUp;
  if (!isFollowUp && visit.visit_type != _legConsultation) {
    return const <_BillingLeg>[];
  }

  final clinicFee = isFollowUp
      ? clinic.followup_fees
      : clinic.consultation_fees;
  final contract = visit.contract;

  switch (contract.contract_type) {
    case ContractType.not_specified:
      if (clinicFee == 0) return const <_BillingLeg>[];
      return [
        _BillingLeg(
          kind: _BillingLegKind.patient,
          contractId: visit.contract_id,
          contractType: ContractType.not_specified,
          amount: clinicFee,
          status: BookkeepingItemStatus.collected,
          dueDate: visit.visit_date,
        ),
      ];

    case ContractType.booking_application:
      final data =
          contract.contract_data as ContractDataBookingApplication;

      final contractedFee = isFollowUp
          ? (data.followup_fees ?? clinicFee)
          : (data.consultation_fees ?? clinicFee);
      final appCollectsFollowUp =
          data.app_collects_fees_on_followups == true;

      // If the app does not collect follow-up fees, the patient pays the
      // clinic's normal follow-up fee directly at the clinic.
      final num patientCollected = isFollowUp && !appCollectsFollowUp
          ? clinicFee
          : contractedFee;

      final num appFee;
      if (isFollowUp && !appCollectsFollowUp) {
        appFee = 0;
      } else if (data.is_fixed_fees == true) {
        appFee = isFollowUp
            ? (data.application_fees_followup ?? 0)
            : (data.application_fees_consultation ?? 0);
      } else {
        final percent = isFollowUp
            ? (data.application_percentage_followup ?? 0)
            : (data.application_percentage_consultation ?? 0);
        appFee = contractedFee * (percent / 100);
      }

      final dueDay = (data.due_date_day ??
              BookkeepingItemsFromVisitExpanded
                  .REGULAR_DUE_DATE_FOR_BOOKING_APPS)
          .toInt();
      final legs = <_BillingLeg>[];

      if (patientCollected != 0) {
        legs.add(
          _BillingLeg(
            kind: _BillingLegKind.patient,
            contractId: visit.contract_id,
            contractType: ContractType.booking_application,
            amount: patientCollected,
            status: BookkeepingItemStatus.collected,
            dueDate: visit.visit_date,
          ),
        );
      }
      if (appFee != 0) {
        legs.add(
          _BillingLeg(
            kind: _BillingLegKind.bookingAppFee,
            contractId: visit.contract_id,
            contractType: ContractType.booking_application,
            amount: -appFee,
            status: BookkeepingItemStatus.to_be_paid,
            dueDate: _bookingApplicationDueDate(
              visit.visit_date,
              dueDay,
            ),
          ),
        );
      }
      return legs;

    case ContractType.insurance_company:
      final data =
          contract.contract_data as ContractDataInsuranceCompany;

      final contractedFee = isFollowUp
          ? (data.followup_fees ?? clinicFee)
          : (data.consultation_fees ?? clinicFee);
      final patientPaysPercentage =
          data.patient_pays_percentage == true;
      final patientPercent = patientPaysPercentage
          ? (data.patient_percent ?? 0)
          : 0;

      final patientCollected = contractedFee * patientPercent / 100;
      final companyCollectable = contractedFee - patientCollected;
      final dueDays = (data.due_duration_days ??
              BookkeepingItemsFromVisitExpanded
                  .REGULAR_DUE_DURATION_FOR_INSURANCE_COMPANIES)
          .toInt();

      final legs = <_BillingLeg>[];

      if (patientCollected != 0) {
        legs.add(
          _BillingLeg(
            kind: _BillingLegKind.patient,
            contractId: visit.contract_id,
            contractType: ContractType.insurance_company,
            amount: patientCollected,
            status: BookkeepingItemStatus.collected,
            dueDate: visit.visit_date,
          ),
        );
      }
      if (companyCollectable != 0) {
        legs.add(
          _BillingLeg(
            kind: _BillingLegKind.insuranceCompany,
            contractId: visit.contract_id,
            contractType: ContractType.insurance_company,
            amount: companyCollectable,
            status: BookkeepingItemStatus.to_be_collected,
            dueDate: _addDays(visit.visit_date, dueDays),
          ),
        );
      }
      return legs;
  }
}

enum _BillingLegKind {
  patient,
  bookingAppFee,
  insuranceCompany,
}

class _BillingLeg {
  const _BillingLeg({
    required this.kind,
    required this.contractId,
    required this.contractType,
    required this.amount,
    required this.status,
    required this.dueDate,
  });

  final _BillingLegKind kind;
  final String contractId;
  final ContractType contractType;
  final num amount;
  final BookkeepingItemStatus status;
  final DateTime dueDate;

  String get key => '${kind.name}|$contractId|${contractType.name}';
}

BookkeepingName _resolveUpdateItemName(
  VisitExpanded oldVisit,
  VisitExpanded updatedVisit,
) {
  if (oldVisit.visit_status != updatedVisit.visit_status) {
    return updatedVisit.visit_status == _legAttended
        ? BookkeepingName.visit_attendance_update_attended
        : BookkeepingName.visit_attendance_update_not_attended;
  }

  if (oldVisit.visit_type != updatedVisit.visit_type) {
    return switch (updatedVisit.visit_type) {
      _legConsultation =>
        BookkeepingName.visit_type_update_consultation,
      _legFollowUp => BookkeepingName.visit_type_update_followup,
      _legProcedure => BookkeepingName.visit_type_update_procedure,
      _ => BookkeepingName.visit_type_update,
    };
  }

  if (oldVisit.contract_id != updatedVisit.contract_id) {
    // Prefer adding a dedicated BookkeepingName.visit_contract_update later.
    return BookkeepingName.visit_type_update;
  }

  if (oldVisit.clinic_id != updatedVisit.clinic_id ||
      oldVisit.clinic.id != updatedVisit.clinic.id) {
    // Prefer adding BookkeepingName.visit_clinic_update later.
    return BookkeepingName.visit_type_update;
  }

  return BookkeepingName.visit_type_update;
}

String _buildUpdateReason(
  VisitExpanded oldVisit,
  VisitExpanded updatedVisit,
  _BillingLeg? oldLeg,
  _BillingLeg? newLeg,
) {
  final legKind = (newLeg ?? oldLeg)?.kind.name ?? 'unknown';
  final oldState =
      '${oldVisit.visit_type}/${oldVisit.visit_status}/${oldVisit.patient_progress_status}';
  final newState =
      '${updatedVisit.visit_type}/${updatedVisit.visit_status}/${updatedVisit.patient_progress_status}';

  final parts = <String>[
    'leg:$legKind',
    '$oldState -> $newState',
  ];

  if (oldVisit.contract_id != updatedVisit.contract_id) {
    parts.add(
      'contract:${oldVisit.contract_id}->${updatedVisit.contract_id}',
    );
  }
  if (oldVisit.clinic_id != updatedVisit.clinic_id) {
    parts.add('clinic:${oldVisit.clinic_id}->${updatedVisit.clinic_id}');
  }

  if (oldLeg != null && newLeg != null) {
    final delta = newLeg.amount - oldLeg.amount;
    parts.add(
      'amount:${oldLeg.amount}->${newLeg.amount} (delta:$delta)',
    );
  } else if (oldLeg != null) {
    parts.add('removed:${oldLeg.amount}');
  } else if (newLeg != null) {
    parts.add('added:${newLeg.amount}');
  }

  return parts.join(' | ');
}

DateTime _addDays(DateTime date, int days) {
  return DateTime(date.year, date.month, date.day).add(
    Duration(days: days),
  );
}

DateTime _bookingApplicationDueDate(DateTime visitDate, int dueDay) {
  final nextMonth = DateTime(visitDate.year, visitDate.month + 1, 1);
  final lastDay = DateTime(nextMonth.year, nextMonth.month + 1, 0).day;
  final safeDay = dueDay.clamp(1, lastDay).toInt();
  return DateTime(nextMonth.year, nextMonth.month, safeDay);
}
