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
  ApiResult<List<PatientContract>>? get data => _data;

  //TODO: fix later
  /// this function depends on auth which depends on constants
  /// when the user logs in directly to the contracts the constants
  /// are delayed hence the app permissions are not fetched yet
  /// so the auth provider does not know that the logged in user is
  /// a super admin and gets his contracts only => fix later ??
  Future<void> _init() async {
    final _auth = context.read<PxAuth>();
    final _loggedInDocId = _auth.doc_id;
    final _isLoggedInUserSuperAdmin = _auth.isLoggedInUserSuperAdmin();
    if (_isLoggedInUserSuperAdmin) {
      _data = await api.fetchAllContracts();
      // print('PxContracts.fetchAllContracts()');
    } else {
      _data = await api.fetchOneDoctorContracts(_loggedInDocId);
      // print('PxContracts.fetchOneDoctorContracts($_loggedInDocId)');
    }
    notifyListeners();
    filterContracts();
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
      final _contracts = (_data as ApiDataResult<List<PatientContract>>).data;
      if (doc_id == null) {
        _filteredContracts = _contracts;
      } else {
        _filteredContracts = _contracts
            .where((e) => e.doc_id == doc_id)
            .toList();
      }
      // print(_contracts);
      // print(_filteredContracts);
      notifyListeners();
    }
  }
}
