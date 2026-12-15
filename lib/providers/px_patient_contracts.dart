import 'package:flutter/material.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/core/api/patient_contracts_api.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/providers/px_auth.dart';
import 'package:provider/provider.dart';

class PxPatientContracts extends ChangeNotifier {
  final PatientContractsApi api;
  final BuildContext context;

  PxPatientContracts({
    required this.api,
    required this.context,
  }) {
    _init();
  }

  ApiResult<List<PatientContract>>? _data;
  // ApiResult<List<PatientContract>>? get data => _data;

  List<PatientContract>? _patientContracts;
  List<PatientContract>? get patientContracts => _patientContracts;

  //TODO: fix later
  /// this function depends on auth which depends on constants
  /// when the user logs in directly to the contracts the constants
  /// are delayed hence the app permissions are not fetched yet
  /// so the auth provider does not know that the logged in user is
  /// a super admin and gets his contracts only => fix later ??
  Future<void> _init() async {
    final _auth = context.read<PxAuth>();

    _data = await api.fetchAllContracts();
    if (_auth.isLoggedInUserSuperAdmin()) {
      _patientContracts = (_data as ApiDataResult<List<PatientContract>>).data;
      notifyListeners();
    } else {
      _patientContracts = (_data as ApiDataResult<List<PatientContract>>).data
          .where((e) => e.doc_id == _auth.doc_id)
          .toList();
      notifyListeners();
    }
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

  List<PatientContract>? _filteredContracts;
  List<PatientContract>? get filteredContracts => _filteredContracts;

  void filterContracts({String? doc_id}) {
    if (_data != null) {
      final _contracts = _patientContracts;
      if (doc_id == null) {
        _filteredContracts = _contracts;
      } else {
        _filteredContracts = _contracts
            ?.where((e) => e.doc_id == doc_id)
            .toList();
      }
      // print(_contracts);
      // print(_filteredContracts);
      notifyListeners();
    }
  }
}
