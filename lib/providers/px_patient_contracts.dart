import 'package:flutter/material.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/core/api/patient_contracts_api.dart';
import 'package:one/models/contracts/patient_contract.dart';

class PxPatientContracts extends ChangeNotifier {
  final PatientContractsApi api;

  PxPatientContracts({
    required this.api,
  }) {
    _init();
  }

  ApiResult<List<PatientContract>>? _result;
  ApiResult<List<PatientContract>>? get result => _result;

  /// All contracts loaded from the API (unfiltered by role or doctor).
  /// Intended for consumers such as the add-visit contract picker that apply
  /// their own doctor/clinic filtering.
  List<PatientContract>? get allContracts {
    final result = _result;
    if (result is ApiDataResult<List<PatientContract>>) {
      return List<PatientContract>.unmodifiable(result.data);
    }
    return null;
  }

  String? _selectedDoctorId;
  String? get selectedDoctorId => _selectedDoctorId;

  Future<void> _init() async {
    _result = await api.fetchAllContracts();
    notifyListeners();
  }

  Future<void> retry() async => await _init();

  Future<void> addNewContract(PatientContract contract) async {
    await api.addNewContract(contract);
    await _init();
  }

  Future<void> updateContract(
    String contract_id,
    PatientContract updated,
  ) async {
    await api.updateContract(contract_id, updated);
    await _init();
  }

  void filterContracts({String? doc_id}) {
    final normalized =
        (doc_id == null || doc_id.isEmpty) ? null : doc_id;
    if (_selectedDoctorId == normalized) return;
    _selectedDoctorId = normalized;
    notifyListeners();
  }

  /// Derives the contracts visible to the current user.
  ///
  /// Must be called once auth (and its constants/permissions) are ready:
  /// - non-superadmins only see contracts belonging to their own doctor id;
  /// - superadmins see all contracts, optionally filtered to one doctor.
  List<PatientContract> visibleContracts({
    required bool isSuperAdmin,
    required String userDocId,
    String? selectedDoctorId,
  }) {
    final data = _result;
    if (data is! ApiDataResult<List<PatientContract>>) {
      return const <PatientContract>[];
    }

    final contracts = data.data;
    if (!isSuperAdmin) {
      return contracts
          .where((e) => e.doc_id == userDocId)
          .toList(growable: false);
    }

    final filterId = selectedDoctorId;
    if (filterId == null || filterId.isEmpty) {
      return List<PatientContract>.unmodifiable(contracts);
    }
    return contracts
        .where((e) => e.doc_id == filterId)
        .toList(growable: false);
  }
}
