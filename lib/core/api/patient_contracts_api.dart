import 'package:one/annotations/pb_annotations.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/core/api/constants/pocketbase_helper.dart';
import 'package:one/errors/code_to_error.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:pocketbase/pocketbase.dart';

@PbData()
class PatientContractsApi {
  const PatientContractsApi();
  static const String collection = 'contracts';

  Future<void> addNewContract(PatientContract contract) async {
    await PocketbaseHelper().pbData
        .collection(collection)
        .create(
          body: contract.toJson(),
        );
  }

  Future<ApiResult<List<PatientContract>>> fetchAllContracts() async {
    try {
      final _result = await PocketbaseHelper().pbData
          .collection(collection)
          .getFullList();

      final _contracts = _result
          .map((e) => PatientContract.fromJson(e.toJson()))
          .toList();

      return ApiDataResult<List<PatientContract>>(data: _contracts);
    } on ClientException catch (e) {
      return ApiErrorResult<List<PatientContract>>(
        errorCode: AppErrorCode.clientException.code,
        originalErrorMessage: e.toString(),
      );
    }
  }

  Future<ApiResult<List<PatientContract>>> fetchOneDoctorContracts(
    String doc_id,
  ) async {
    try {
      final _result = await PocketbaseHelper().pbData
          .collection(collection)
          .getFullList(filter: "doc_id = '$doc_id'");

      final _contracts = _result
          .map((e) => PatientContract.fromJson(e.toJson()))
          .toList();

      return ApiDataResult<List<PatientContract>>(data: _contracts);
    } on ClientException catch (e) {
      return ApiErrorResult<List<PatientContract>>(
        errorCode: AppErrorCode.clientException.code,
        originalErrorMessage: e.toString(),
      );
    }
  }

  Future<void> updateContract(
    String contract_id,
    PatientContract updated,
  ) async {
    await PocketbaseHelper().pbData
        .collection(collection)
        .update(
          contract_id,
          body: {
            ...updated.toJson(),
          },
        );
  }
}
