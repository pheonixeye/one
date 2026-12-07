// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:one/core/api/_api_result.dart';
import 'package:one/core/api/visit_data_api.dart';
import 'package:one/models/doctor_items/pi_drug.dart';
import 'package:one/models/doctor_items/pi_lab.dart';
import 'package:one/models/doctor_items/pi_procedure.dart';
import 'package:one/models/doctor_items/pi_rads.dart';
import 'package:one/models/doctor_items/pi_supply_item.dart';
import 'package:one/models/visit_data/visit_data.dart';
import 'package:one/models/visit_data/visit_form_item.dart';

class PxVisitData extends ChangeNotifier {
  final VisitDataApi api;

  PxVisitData({required this.api}) {
    _fetchVisitData();
    _fetchPreviousVisitDataByPatientId();
  }

  ApiResult<VisitData>? _result;
  ApiResult<VisitData>? get result => _result;

  VisitData? get visitData => (_result as ApiDataResult<VisitData>?)?.data;

  ApiResult<List<VisitData>>? _previousVisitData;

  Future<void> retry() async => await _fetchVisitData();

  Future<void> _fetchVisitData() async {
    _result = await api.fetchVisitData();
    notifyListeners();
    await _fetchPreviousVisitDataByPatientId();
  }

  Future<void> _fetchPreviousVisitDataByPatientId() async {
    _previousVisitData = await api.fetchPreviousVisitDataByPatientId();
    handleVisitDatafragmentation();
  }

  final List<PreviousVisitDataSummaryItem> _previousVisitsSummaryList = [];
  List<PreviousVisitDataSummaryItem> get previousVisitsSummaryList =>
      _previousVisitsSummaryList;

  void handleVisitDatafragmentation() {
    final _data = (_previousVisitData as ApiDataResult<List<VisitData>>).data;
    _previousVisitsSummaryList.clear();
    notifyListeners();

    for (var i = 0; i < _data.length; i++) {
      final _visitData = _data[i];
      late final DateTime _visitDate;
      if (_visitData.visit != null) {
        _visitDate = _visitData.visit!.visit_date;
      }

      final _drug_data = Map.fromEntries(
        _visitData.drugs.map(
          (d) => MapEntry(d, _visitData.drug_data[d.id].toString()),
        ),
      );

      final _item = PreviousVisitDataSummaryItem(
        index: i,
        visit_date: _visitDate,
        drug_data: _drug_data,
        diagnosis: _visitData.diagnosis,
        lab_data: _visitData.labs,
        rad_data: _visitData.rads,
        proc_data: _visitData.procedures,
      );
      _previousVisitsSummaryList.add(_item);
    }
    _previousVisitsSummaryList.sort(
      (a, b) => a.visit_date.isBefore(b.visit_date) ? 1 : 0,
    );
    notifyListeners();
  }

  ///[FORMS]
  Future<void> attachForm(VisitFormItem form_data) async {
    await api.attachForm((_result as ApiDataResult<VisitData>).data, form_data);
    await _fetchVisitData();
  }

  Future<void> detachForm(VisitFormItem form_data) async {
    await api.detachForm((_result as ApiDataResult<VisitData>).data, form_data);
    await _fetchVisitData();
  }

  Future<void> updateFormData(VisitFormItem form_data) async {
    await api.updateFormData(
      (_result as ApiDataResult<VisitData>).data,
      form_data,
    );
    await _fetchVisitData();
  }

  ///[DRUGS]
  Future<void> addDrugsToVisit(List<String> drugs_ids) async {
    await api.addDrugsToVisit(
      (_result as ApiDataResult<VisitData>).data,
      drugs_ids,
    );
    await _fetchVisitData();
  }

  Future<void> setDrugsForVisit({
    required List<String> drugs_ids,
    required Map<String, String> drug_data,
  }) async {
    await api.setDrugsForVisit(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      drugs_ids: drugs_ids,
      drug_data: drug_data,
    );
    await _fetchVisitData();
  }

  Future<void> removeDrugsFromVisit(List<String> drugs_ids) async {
    await api.removeDrugsFromVisit(
      (_result as ApiDataResult<VisitData>).data,
      drugs_ids,
    );
    await _fetchVisitData();
  }

  Future<void> updateDrugsListInVisit(List<String> drugs_ids) async {
    await api.updateDrugsListInVisit(
      (_result as ApiDataResult<VisitData>).data,
      drugs_ids,
    );
    await _fetchVisitData();
  }

  Future<void> setDrugDose(String drug_id, String drug_dose) async {
    await api.setDrugDose(
      (_result as ApiDataResult<VisitData>).data,
      drug_id,
      drug_dose,
    );
    await _fetchVisitData();
  }

  ///[LABS]
  Future<void> addLabToVisitData(String lab_id) async {
    await api.addLabToVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      lab_id: lab_id,
    );
    await _fetchVisitData();
  }

  Future<void> setLabsOfVisitData({
    required String visit_data_id,
    required List<String> labs_ids,
  }) async {
    await api.setLabsOfVisitData(
      visit_data_id: visit_data_id,
      labs_ids: labs_ids,
    );
    await _fetchVisitData();
  }

  Future<void> removeLabFromVisitData(String lab_id) async {
    await api.removeLabFromVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      lab_id: lab_id,
    );
    await _fetchVisitData();
  }

  ///[RADS]
  Future<void> addRadToVisitData(String rad_id) async {
    await api.addRadToVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      rad_id: rad_id,
    );
    await _fetchVisitData();
  }

  Future<void> setRadsOfVisitData({
    required String visit_data_id,
    required List<String> rads_ids,
  }) async {
    await api.setRadsOfVisitData(
      visit_data_id: visit_data_id,
      rads_ids: rads_ids,
    );
    await _fetchVisitData();
  }

  Future<void> removeRadFromVisitData(String rad_id) async {
    await api.removeRadFromVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      rad_id: rad_id,
    );
    await _fetchVisitData();
  }

  ///[PROCEDURES]
  Future<void> addProcedureToVisitData(String proc_id) async {
    await api.addProcedureToVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      proc_id: proc_id,
    );
    await _fetchVisitData();
  }

  Future<void> removeProcedureFromVisitData(String proc_id) async {
    await api.removeProcedureFromVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      proc_id: proc_id,
    );
    await _fetchVisitData();
  }

  // Future<void> addToItemList(String item_id, ProfileSetupItem setupItem) async {
  //   await api.addToItemList(
  //     (_result as ApiDataResult<VisitData>).data,
  //     item_id,
  //     setupItem,
  //   );
  //   await _fetchVisitData();
  // }

  // Future<void> removeFromItemList(
  //   String item_id,
  //   ProfileSetupItem setupItem,
  // ) async {
  //   await api.removeFromItemList(
  //     (_result as ApiDataResult<VisitData>).data,
  //     item_id,
  //     setupItem,
  //   );
  //   await _fetchVisitData();
  // }

  ///[SUPPLIES]
  Future<void> addSupplyItemToVisitData(String supply_id) async {
    await api.addSupplyItemToVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      supply_id: supply_id,
    );
    await _fetchVisitData();
  }

  Future<void> removeSupplyItemFromVisitData(String supply_id) async {
    await api.removeSupplyItemFromVisitData(
      visit_data_id: (_result as ApiDataResult<VisitData>).data.id,
      supply_id: supply_id,
    );
    await _fetchVisitData();
  }

  Future<void> updateSupplyItemQuantity(
    PiSupplyItem item,
    num new_quantity,
    num quantity_change,
  ) async {
    await api.updateSupplyItemQuantity(
      (_result as ApiDataResult<VisitData>).data,
      item,
      new_quantity,
      quantity_change,
    );
    await _fetchVisitData();
  }

  Future<void> updateVisitDiagnosis(String diagnosis) async {
    await api.updateVisitDiagnosis(
      (_result as ApiDataResult<VisitData>).data.id,
      diagnosis,
    );
    await _fetchVisitData();
  }
}

class PreviousVisitDataSummaryItem extends Equatable {
  final int index;
  final DateTime visit_date;
  final String diagnosis;
  final Map<PiDrug, String> drug_data;
  final List<PiLab> lab_data;
  final List<PiRad> rad_data;
  final List<PiProcedure> proc_data;

  const PreviousVisitDataSummaryItem({
    required this.index,
    required this.visit_date,
    required this.drug_data,
    required this.diagnosis,
    required this.lab_data,
    required this.rad_data,
    required this.proc_data,
  });

  @override
  List<Object> get props {
    return [
      index,
      visit_date,
      drug_data,
      diagnosis,
      lab_data,
      rad_data,
      proc_data,
    ];
  }
}
