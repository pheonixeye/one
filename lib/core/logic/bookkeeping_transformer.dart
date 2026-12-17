import 'package:one/extensions/datetime_ext.dart';
import 'package:one/models/bookkeeping/bookkeeping_direction.dart';
import 'package:one/models/bookkeeping/bookkeeping_item.dart';
import 'package:one/models/bookkeeping/bookkeeping_name.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/models/doctor_items/pi_procedure.dart';
import 'package:one/models/supplies/supply_movement.dart';
import 'package:one/models/supplies/supply_movement_type.dart';
import 'package:one/models/visit_data/visit_data.dart';
import 'package:one/models/visits/visit.dart';

class BookkeepingTransformer {
  //TODO: add patient contracts implementation
  BookkeepingTransformer({
    required this.item_id,
    required this.collection_id,
    required this.added_by,
  });

  final String item_id;
  final String collection_id;
  final String added_by;

  static const _attended_id = 'Attended';
  static const _not_attended_id = 'Not Attended';
  static const _consultation_id = 'Consultation';
  static const _followup_id = 'Follow Up';
  static const _procedure_id = 'Procedure';

  static const REGULAR_DUE_DATE_FOR_BOOKING_APPS = 10; // day 10 in the month

  static const REGULAR_DUE_DURATION_FOR_INSURANCE_COMPANIES =
      90; //90 days after the visit

  List<BookkeepingItem> fromVisitCreate(
    VisitExpanded visit, [
    String? visit_data_id,
  ]) {
    //TODO: implementation needs to be refactored to handle patient contracts

    ///types of bookkeeing items according to contracts:
    ///1) no contract => only one item -> status : collected
    ///2) booking app => 2 items A] collected(what the patient paid), B] to be paid(the app fees)
    ///3) insurance company => 2 items A] collected(if the patient pays a percentage), B] to be collected(what the company will pay in due time)
    late num _bk_item_amount;

    if (visit.visit_status == _not_attended_id) {
      _bk_item_amount = 0;
    } else {
      //@Consultation
      if (visit.visit_type == _consultation_id) {
        _bk_item_amount = switch (visit.contract.contract_type) {
          //@no Contract
          ContractType.not_specified =>
            visit.contract.contract_data.calculateFeesCollectedConsultation(
              visit.clinic.consultation_fees,
            ),
          _ =>
            visit.contract.contract_data.calculateFeesCollectedConsultation(),
        };
      }
      //@FollowUp
      if (visit.visit_type == _followup_id) {
        _bk_item_amount = switch (visit.contract.contract_type) {
          //@no Contract
          ContractType.not_specified =>
            visit.contract.contract_data.calculateFeesCollectedFollowUp(
              visit.clinic.followup_fees,
            ),
          _ => visit.contract.contract_data.calculateFeesCollectedFollowUp(),
        };
      }
      //@Procedure
      if (visit.visit_type == _procedure_id) {
        //TODO: handle procedures for clinics like dentists & dermatology
        _bk_item_amount = visit.clinic.procedure_fees.toDouble();
      }
    }

    //TODO: should generate multiple items per visit in case of contracts
    final _collection_item = BookkeepingItem(
      id: '',
      item_name: BookkeepingName.visit_create.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: added_by,
      updated_by: '',
      amount: _bk_item_amount,
      type: BookkeepingDirection.fromString('in'),
      update_reason: '',
      auto_add: true,
      created: DateTime.now(),
      visit_id: visit.id,
      visit_date: visit.visit_date,
      visit_data_id: '$visit_data_id',
      patient_id: visit.patient_id,
      procedure_id: '',
      supply_movement_id: '',
      contract_id: visit.contract_id,
      due_date: switch (visit.contract.contract_type) {
        ContractType.not_specified => DateTime.now(),
        ContractType.booking_application => visit.visit_date.copyWith(
          month: visit.visit_date.month + 1,
          day:
              ((visit.contract.contract_data as ContractDataBookingApplication)
                  .due_date_day
                  ?.toInt()) ??
              REGULAR_DUE_DATE_FOR_BOOKING_APPS, // constant day 10 of the month on which the app receipt is due
        ),
        ContractType.insurance_company =>
          visit.visit_date.copyWith(
            month: visit.visit_date.month,
            day: 1,
          )..add(
            Duration(
              days:
                  ((visit.contract.contract_data
                          as ContractDataInsuranceCompany)
                      .due_duration_days
                      ?.toInt()) ??
                  REGULAR_DUE_DURATION_FOR_INSURANCE_COMPANIES, // constant 90 days for collection of contract fees
            ),
          ),
      },
      status: BookkeepingItemStatus.collected,
    );

    final _payment_item = BookkeepingItem(
      id: '',
      item_name: BookkeepingName.visit_create.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: added_by,
      updated_by: '',
      amount: amount,
      type: BookkeepingDirection.fromString('out'),
      update_reason: '',
      auto_add: true,
      created: DateTime.now(),
      visit_id: visit.id,
      visit_date: visit.visit_date,
      visit_data_id: '$visit_data_id',
      patient_id: visit.patient_id,
      procedure_id: '',
      supply_movement_id: '',
      contract_id: visit.contract_id,
      status: status,
      due_date: due_date,
    );

    return _collection_item;
  }

  BookkeepingItem fromVisitUpdate(
    VisitExpanded old_visit,
    VisitExpanded updated_visit,
  ) {
    //TODO: error prone logic - needs to improve by a long shot

    //TODO: implementation needs to be refactored to handle contracts
    BookkeepingName _item_name = BookkeepingName.visit_no_update;
    late final String _type;
    double _bk_item_amount = 0;

    if (old_visit.visit_status == _attended_id &&
        updated_visit.visit_status == _not_attended_id) {
      //old : attended - new : not-attended
      if (old_visit.visit_type == _consultation_id) {
        _bk_item_amount = (-old_visit.clinic.consultation_fees).toDouble();
      }
      if (old_visit.visit_type == _followup_id) {
        _bk_item_amount = (-old_visit.clinic.followup_fees).toDouble();
      }
      if (old_visit.visit_type == _procedure_id) {
        _bk_item_amount = (-old_visit.clinic.procedure_fees).toDouble();
      }
      _item_name = BookkeepingName.visit_attendance_update_not_attended;
    } else if (old_visit.visit_status == _not_attended_id &&
        updated_visit.visit_status == _attended_id) {
      //old : not-attended - new : attended
      if (old_visit.visit_type == _consultation_id) {
        _bk_item_amount = (old_visit.clinic.consultation_fees).toDouble();
      }
      if (old_visit.visit_type == _followup_id) {
        _bk_item_amount = (old_visit.clinic.followup_fees).toDouble();
      }
      if (old_visit.visit_type == _procedure_id) {
        _bk_item_amount = (old_visit.clinic.procedure_fees).toDouble();
      }
      _item_name = BookkeepingName.visit_attendance_update_attended;
    } else if (old_visit.visit_status == _not_attended_id &&
        updated_visit.visit_status == _not_attended_id) {
      //old : not-attended - new : not-attended
      _item_name = BookkeepingName.visit_type_update;
      _bk_item_amount = 0;
    } else if (old_visit.visit_status == _attended_id &&
        updated_visit.visit_status == _attended_id) {
      //old : attended - new : attended
      if (old_visit.visit_type == _consultation_id &&
          updated_visit.visit_type == _followup_id) {
        //consultation => followup
        _item_name = BookkeepingName.visit_type_update_followup;
        _bk_item_amount =
            (old_visit.clinic.followup_fees -
                    old_visit.clinic.consultation_fees)
                .toDouble();
      }
      if (old_visit.visit_type == _consultation_id &&
          updated_visit.visit_type == _procedure_id) {
        //consultation => procedure
        _item_name = BookkeepingName.visit_type_update_procedure;
        _bk_item_amount =
            (old_visit.clinic.procedure_fees -
                    old_visit.clinic.consultation_fees)
                .toDouble();
      }
      if (old_visit.visit_type == _followup_id &&
          updated_visit.visit_type == _consultation_id) {
        //followup => consultation
        _item_name = BookkeepingName.visit_type_update_consultation;
        _bk_item_amount =
            (old_visit.clinic.consultation_fees -
                    old_visit.clinic.followup_fees)
                .toDouble();
      }
      if (old_visit.visit_type == _followup_id &&
          updated_visit.visit_type == _procedure_id) {
        //followup => procedure
        _item_name = BookkeepingName.visit_type_update_procedure;
        _bk_item_amount =
            (old_visit.clinic.procedure_fees - old_visit.clinic.followup_fees)
                .toDouble();
      }
      if (old_visit.visit_type == _procedure_id &&
          updated_visit.visit_type == _consultation_id) {
        //procedure => consultation
        _item_name = BookkeepingName.visit_type_update_consultation;
        _bk_item_amount =
            (old_visit.clinic.consultation_fees -
                    old_visit.clinic.procedure_fees)
                .toDouble();
      }
      if (old_visit.visit_type == _procedure_id &&
          updated_visit.visit_type == _followup_id) {
        //procedure => followup
        _item_name = BookkeepingName.visit_type_update_followup;
        _bk_item_amount =
            (old_visit.clinic.followup_fees - old_visit.clinic.procedure_fees)
                .toDouble();
      }
    }

    _type = _bk_item_amount > 0
        ? 'in'
        : _bk_item_amount == 0
        ? 'none'
        : 'out';

    final _item = BookkeepingItem(
      id: '',
      item_name: _item_name.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: added_by,
      updated_by: updated_visit.added_by,
      amount: _bk_item_amount,
      type: BookkeepingDirection.fromString(_type),
      update_reason:
          '${old_visit.visit_type}/${old_visit.visit_status}/${old_visit.patient_progress_status}:${updated_visit.visit_type}/${updated_visit.visit_status}/${updated_visit.patient_progress_status}',
      auto_add: true,
      created: DateTime.now(),
      visit_id: updated_visit.id,
      visit_date: updated_visit.visit_date,
      visit_data_id: '',
      patient_id: updated_visit.patient_id,
      procedure_id: '',
      supply_movement_id: '',
      contract_id: updated_visit.contract_id,
    );

    return _item;
  }

  BookkeepingItem fromVisitDataAddProcedure(
    VisitData visit_data,
    PiProcedure procedure,
  ) {
    final BookkeepingName _item_name = BookkeepingName.visit_procedure_add;
    final String _type = 'in';
    final double _bk_item_amount =
        procedure.price -
        ((procedure.price * procedure.discount_percentage) / 100);

    final _item = BookkeepingItem(
      id: '',
      item_name: _item_name.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: added_by,
      updated_by: '',
      amount: _bk_item_amount,
      type: BookkeepingDirection.fromString(_type),
      update_reason: '+${procedure.name_en}',
      auto_add: true,
      created: DateTime.now(),
      visit_id: visit_data.visit_id,
      visit_date: visit_data.visit?.visit_date ?? DateTime.now().unTimed,
      visit_data_id: visit_data.id,
      patient_id: visit_data.patient.id,
      procedure_id: procedure.id,
      supply_movement_id: '',
      contract_id: '',
      due_date: null,
      status: BookkeepingItemStatus.collected,
    );

    return _item;
  }

  BookkeepingItem fromVisitDataRemoveProcedure(
    VisitData visit_data,
    PiProcedure procedure,
  ) {
    final BookkeepingName _item_name = BookkeepingName.visit_procedure_remove;
    final String _type = 'out';
    final double _bk_item_amount =
        -(procedure.price -
            ((procedure.price * procedure.discount_percentage) / 100));

    final _item = BookkeepingItem(
      id: '',
      item_name: _item_name.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: added_by,
      updated_by: '',
      amount: _bk_item_amount,
      type: BookkeepingDirection.fromString(_type),
      update_reason: '-${procedure.name_en}',
      auto_add: true,
      created: DateTime.now(),
      visit_id: visit_data.visit_id,
      visit_date: visit_data.visit?.visit_date ?? DateTime.now().unTimed,
      visit_data_id: visit_data.id,
      patient_id: visit_data.patient.id,
      procedure_id: procedure.id,
      supply_movement_id: '',
      contract_id: '',
      due_date: null,
      status: BookkeepingItemStatus.paid,
    );

    return _item;
  }

  BookkeepingItem fromManualSupplyMovement(SupplyMovement supplyMovement) {
    final BookkeepingName _item_name = switch (SupplyMovementType.fromString(
      supplyMovement.movement_type,
    )) {
      SupplyMovementType.OUT_IN => BookkeepingName.supplies_movement_add_manual,
      SupplyMovementType.IN_OUT =>
        BookkeepingName.supplies_movement_remove_manual,
      SupplyMovementType.IN_IN =>
        BookkeepingName.supplies_movement_no_update_manual,
    };

    final String _type = switch (SupplyMovementType.fromString(
      supplyMovement.movement_type,
    )) {
      SupplyMovementType.OUT_IN => 'in',
      SupplyMovementType.IN_OUT => 'out',
      SupplyMovementType.IN_IN => 'none',
    };

    final double _bk_item_amount = switch (SupplyMovementType.fromString(
      supplyMovement.movement_type,
    )) {
      SupplyMovementType.OUT_IN =>
        -supplyMovement.supply_item.buying_price *
            supplyMovement.movement_quantity,
      SupplyMovementType.IN_OUT =>
        supplyMovement.supply_item.selling_price *
            supplyMovement.movement_quantity,
      SupplyMovementType.IN_IN => 0,
    };

    final BookkeepingItemStatus status = switch (SupplyMovementType.fromString(
      supplyMovement.movement_type,
    )) {
      SupplyMovementType.OUT_IN => BookkeepingItemStatus.paid,

      SupplyMovementType.IN_OUT => BookkeepingItemStatus.collected,

      SupplyMovementType.IN_IN => BookkeepingItemStatus.not_specified,
    };

    final _item = BookkeepingItem(
      id: '',
      item_name: _item_name.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: supplyMovement.added_by,
      updated_by: '',
      amount: _bk_item_amount,
      type: BookkeepingDirection.fromString(_type),
      update_reason:
          '${supplyMovement.movement_type}:${supplyMovement.supply_item.name_en}',
      auto_add: true,
      created: DateTime.now(),
      visit_id: '',
      visit_date: null,
      visit_data_id: '',
      patient_id: '',
      procedure_id: '',
      supply_movement_id: supplyMovement.id,
      contract_id: '',
      due_date: null,
      status: status,
    );

    return _item;
  }

  BookkeepingItem fromVisitAddSupplyMovement(
    SupplyMovement supplyMovement,
  ) {
    final BookkeepingName _item_name = BookkeepingName.visit_supplies_add;

    final String _type = 'out';

    final double _bk_item_amount = supplyMovement.movement_amount;

    final _item = BookkeepingItem(
      id: '',
      item_name: _item_name.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: supplyMovement.added_by,
      updated_by: '',
      amount: _bk_item_amount,
      type: BookkeepingDirection.fromString(_type),
      update_reason:
          '${supplyMovement.movement_type}:${supplyMovement.supply_item.name_en}',
      auto_add: true,
      created: DateTime.now(),
      visit_id: supplyMovement.visit_id ?? '',
      visit_date: supplyMovement.visit?.visit_date,
      visit_data_id: '',
      patient_id: supplyMovement.visit?.patient_id ?? '',
      procedure_id: '',
      supply_movement_id: supplyMovement.id,
      contract_id: '',
      due_date: null,
      status: BookkeepingItemStatus.collected,
    );

    return _item;
  }

  BookkeepingItem fromVisitRemoveSupplyMovement(
    SupplyMovement supplyMovement,
  ) {
    final BookkeepingName _item_name = BookkeepingName.visit_supplies_remove;

    final String _type = 'in';

    final double _bk_item_amount = -supplyMovement.movement_amount;

    final _item = BookkeepingItem(
      id: '',
      item_name: _item_name.name,
      item_id: item_id,
      collection_id: collection_id,
      added_by: supplyMovement.added_by,
      updated_by: '',
      amount: -_bk_item_amount,
      type: BookkeepingDirection.fromString(_type),
      update_reason:
          '${supplyMovement.movement_type}:${supplyMovement.supply_item.name_en}',
      auto_add: true,
      created: DateTime.now(),
      visit_id: supplyMovement.visit_id ?? '',
      visit_date: supplyMovement.visit?.visit_date,
      visit_data_id: '',
      patient_id: supplyMovement.visit?.patient_id ?? '',
      procedure_id: '',
      supply_movement_id: supplyMovement.id,
      contract_id: '',
      due_date: null,
      status: BookkeepingItemStatus.paid,
    );

    return _item;
  }
}
