import 'package:one/models/bookkeeping/bookkeeping_direction.dart';
import 'package:one/models/bookkeeping/bookkeeping_item.dart';
import 'package:one/models/bookkeeping/bookkeeping_name.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/models/visits/visit.dart';

extension BookkeepingItemsFromVisitExpanded on VisitExpanded {
  static const _attended_id = 'Attended';
  static const _not_attended_id = 'Not Attended';
  static const _consultation_id = 'Consultation';
  static const _followup_id = 'Follow Up';
  static const _procedure_id = 'Procedure';

  static const REGULAR_DUE_DATE_FOR_BOOKING_APPS = 10; // day 10 in the month

  static const REGULAR_DUE_DURATION_FOR_INSURANCE_COMPANIES =
      90; // 90 days after the visit

  ///types of bookkeeing items according to contracts:
  ///1) no contract => only one item -> status : collected
  ///2) booking app => 2 items A] collected(what the patient paid), B] to be paid(the app fees)
  ///3) insurance company => 2 items A] collected(if the patient pays a percentage), B] to be collected(what the company will pay in due time)

  List<BookkeepingItem> generateBookkeepingEntriesFromVisitCreate({
    required String item_id,
    required String collection_id,
    required String added_by,
    String? visit_data_id,
  }) {
    if (visit_status == _not_attended_id) {
      ///@Case: unattended visit
      return [
        BookkeepingItem(
          id: '',
          item_name: BookkeepingName.visit_create.name,
          item_id: item_id,
          collection_id: collection_id,
          added_by: added_by,
          updated_by: '',
          amount: 0,
          type: BookkeepingDirection.IN,
          update_reason: '',
          auto_add: true,
          created: DateTime.now(),
          visit_id: id,
          visit_date: visit_date,
          visit_data_id: '$visit_data_id',
          patient_id: patient_id,
          procedure_id: '',
          supply_movement_id: '',
          contract_id: contract_id,
          status: BookkeepingItemStatus.not_specified,
          due_date: DateTime.now(),
        ),
      ];
    } else {
      ///@Case: attended visit
      return switch (contract.contract_type) {
        ContractType.not_specified => [
          BookkeepingItem(
            id: '',
            item_name: BookkeepingName.visit_create.name,
            item_id: item_id,
            collection_id: collection_id,
            added_by: added_by,
            updated_by: '',
            amount: switch (visit_type) {
              _consultation_id => clinic.consultation_fees,
              _followup_id => clinic.followup_fees,
              _procedure_id => clinic.procedure_fees,
              _ => 0,
            },
            type: BookkeepingDirection.IN,
            update_reason: '',
            auto_add: true,
            created: DateTime.now(),
            visit_id: id,
            visit_date: visit_date,
            visit_data_id: '$visit_data_id',
            patient_id: patient_id,
            procedure_id: '',
            supply_movement_id: '',
            contract_id: contract_id,
            status: BookkeepingItemStatus.collected,
            due_date: DateTime.now(),
          ),
        ],

        ContractType.booking_application => [
          ///A) what the patient paid => collected (+ve)
          BookkeepingItem(
            id: '',
            item_name: BookkeepingName.visit_create.name,
            item_id: item_id,
            collection_id: collection_id,
            added_by: added_by,
            updated_by: '',
            amount: switch (visit_type) {
              _consultation_id =>
                contract.contract_data.calculateFeesCollectedConsultation(),
              _followup_id =>
                contract.contract_data.calculateFeesCollectedFollowUp(),
              _procedure_id => clinic.procedure_fees, //TODO: handle later
              _ => 0,
            },
            type: BookkeepingDirection.IN,
            update_reason: '',
            auto_add: true,
            created: DateTime.now(),
            visit_id: id,
            visit_date: visit_date,
            visit_data_id: '$visit_data_id',
            patient_id: patient_id,
            procedure_id: '',
            supply_movement_id: '',
            contract_id: contract_id,
            status: BookkeepingItemStatus.collected,
            due_date: DateTime.now(),
          ),

          ///B) what we owe the app => to be paid (-ve)
          BookkeepingItem(
            id: '',
            item_name: BookkeepingName.visit_create.name,
            item_id: item_id,
            collection_id: collection_id,
            added_by: added_by,
            updated_by: '',
            amount: switch (visit_status) {
              _consultation_id =>
                -contract.contract_data.calculateFeesToBePaidConsultation(),
              _followup_id =>
                -contract.contract_data.calculateFeesToBePaidFollowUp(),
              _procedure_id =>
                0, //apps do not collect fees on procedures - no need to cover this case
              _ => 0,
            },
            type: BookkeepingDirection.OUT,
            update_reason: '',
            auto_add: true,
            created: DateTime.now(),
            visit_id: id,
            visit_date: visit_date,
            visit_data_id: '$visit_data_id',
            patient_id: patient_id,
            procedure_id: '',
            supply_movement_id: '',
            contract_id: contract_id,
            status: BookkeepingItemStatus.to_be_paid,
            due_date: visit_date.copyWith(
              month: visit_date.month + 1,
              day:
                  ((contract.contract_data as ContractDataBookingApplication)
                      .due_date_day
                      ?.toInt()) ??
                  REGULAR_DUE_DATE_FOR_BOOKING_APPS, // constant day 10 of the month on which the app receipt is due
            ),
          ),
        ],

        ContractType.insurance_company => [
          ///A) what is collected from the patient
          BookkeepingItem(
            id: '',
            item_name: BookkeepingName.visit_create.name,
            item_id: item_id,
            collection_id: collection_id,
            added_by: added_by,
            updated_by: '',
            amount: switch (visit_type) {
              _consultation_id =>
                contract.contract_data.calculateFeesCollectedConsultation(),
              _followup_id =>
                contract.contract_data.calculateFeesCollectedFollowUp(),
              _procedure_id => clinic.procedure_fees, //TODO: handle later
              _ => 0,
            },
            type: BookkeepingDirection.IN,
            update_reason: '',
            auto_add: true,
            created: DateTime.now(),
            visit_id: id,
            visit_date: visit_date,
            visit_data_id: '$visit_data_id',
            patient_id: patient_id,
            procedure_id: '',
            supply_movement_id: '',
            contract_id: contract_id,
            status: BookkeepingItemStatus.collected,
            due_date: DateTime.now(),
          ),

          ///B) what is to be collected from the company
          BookkeepingItem(
            id: '',
            item_name: BookkeepingName.visit_create.name,
            item_id: item_id,
            collection_id: collection_id,
            added_by: added_by,
            updated_by: '',
            amount: switch (visit_type) {
              _consultation_id =>
                contract.contract_data.calculateFeesToBeCollectedConsultation(),
              _followup_id =>
                contract.contract_data.calculateFeesToBeCollectedFollowUp(),
              _procedure_id => clinic.procedure_fees, //TODO: handle later
              _ => 0,
            },
            type: BookkeepingDirection.IN,
            update_reason: '',
            auto_add: true,
            created: DateTime.now(),
            visit_id: id,
            visit_date: visit_date,
            visit_data_id: '$visit_data_id',
            patient_id: patient_id,
            procedure_id: '',
            supply_movement_id: '',
            contract_id: contract_id,
            status: BookkeepingItemStatus.to_be_collected,
            due_date:
                visit_date.copyWith(
                  month: visit_date.month,
                  day: 1,
                )..add(
                  Duration(
                    days:
                        ((contract.contract_data
                                as ContractDataInsuranceCompany)
                            .due_duration_days
                            ?.toInt()) ??
                        REGULAR_DUE_DURATION_FOR_INSURANCE_COMPANIES, // constant 90 days for collection of contract fees
                  ),
                ),
          ),
        ],
      };
    }
  }

  ///the old visit is the current one
  List<BookkeepingItem> generateBookkeepingEntriesFromVisitUpdate({
    required VisitExpanded updated_visit,
    required String item_id,
    required String collection_id,
    required String added_by,
  }) {
    final _initial_item = BookkeepingItem.initial(
      item_id: item_id,
      collection_id: collection_id,
      added_by: added_by,
    );

    final _visits_statuses = (
      old: visit_status,
      updated: updated_visit.visit_status,
    );

    final _visits_types = (
      old: visit_type,
      updated: updated_visit.visit_type,
    );
    //TODO: find a better way - too verbose - error prone
    return switch (_visits_statuses) {
      /// visit attended => visit attended
      (
        old: _attended_id,
        updated: _attended_id,
      ) =>
        switch (_visits_types) {
          (
            old: _consultation_id,
            updated: _consultation_id,
          ) =>
            switch (contract.contract_type) {
              ContractType.not_specified => [
                _initial_item..copyWith(
                  item_name: BookkeepingName.visit_no_update.name,
                  update_reason: formateUpdateReason(updated_visit),
                  patient_id: patient_id,
                  visit_id: id,
                  contract_id: contract_id,
                  type: BookkeepingDirection.NONE,
                  status: BookkeepingItemStatus.collected,
                  visit_date: visit_date,
                  amount: 0,
                ),
              ],

              ContractType.booking_application => [],

              ContractType.insurance_company => [],
            },
          (
            old: _consultation_id,
            updated: _followup_id,
          ) =>
            [],
          (
            old: _consultation_id,
            updated: _procedure_id,
          ) =>
            [],
          (
            old: _followup_id,
            updated: _consultation_id,
          ) =>
            [],
          (
            old: _followup_id,
            updated: _followup_id,
          ) =>
            [],
          (
            old: _followup_id,
            updated: _procedure_id,
          ) =>
            [],
          (
            old: _procedure_id,
            updated: _consultation_id,
          ) =>
            [],
          (
            old: _procedure_id,
            updated: _followup_id,
          ) =>
            [],
          (
            old: _procedure_id,
            updated: _procedure_id,
          ) =>
            [],
          _ => [],
        },

      /// visit not attended => visit not attended
      (
        old: _not_attended_id,
        updated: _not_attended_id,
      ) =>
        [],

      /// visit attended => visit not attended
      (
        old: _attended_id,
        updated: _not_attended_id,
      ) =>
        [],

      /// visit not attended => visit attended
      (
        old: _not_attended_id,
        updated: _attended_id,
      ) =>
        [],
      _ => [],
    };
  }
}
