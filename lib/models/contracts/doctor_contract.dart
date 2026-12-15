import 'package:equatable/equatable.dart';

import 'package:one/models/contracts/doctor_contract_data.dart';

class DoctorContract extends Equatable {
  final String id;
  final String doc_id;
  final DateTime contract_date;
  final DoctorContractType type;
  final DoctorContractData contract_data;
  final bool is_active;

  const DoctorContract({
    required this.id,
    required this.doc_id,
    required this.contract_date,
    required this.type,
    required this.contract_data,
    required this.is_active,
  });

  DoctorContract copyWith({
    String? id,
    String? doc_id,
    DateTime? contract_date,
    DoctorContractType? type,
    DoctorContractData? contract_data,
    bool? is_active,
  }) {
    return DoctorContract(
      id: id ?? this.id,
      doc_id: doc_id ?? this.doc_id,
      contract_date: contract_date ?? this.contract_date,
      type: type ?? this.type,
      contract_data: contract_data ?? this.contract_data,
      is_active: is_active ?? this.is_active,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'doc_id': doc_id,
      'contract_date': contract_date.toIso8601String(),
      'type': type.i,
      'contract_data': contract_data.toJson(),
      'is_active': is_active,
    };
  }

  factory DoctorContract.fromJson(Map<String, dynamic> map) {
    final type = DoctorContractType.fromI(map['type'] as num);
    return DoctorContract(
      id: map['id'] as String,
      doc_id: map['doc_id'] as String,
      contract_date: DateTime.parse(map['contract_date'] as String),
      type: type,
      contract_data: DoctorContractData.fromJson(
        type: type,
        data: map['contract_data'] as Map<String, dynamic>,
      ),
      is_active: map['is_active'] as bool,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props {
    return [
      id,
      doc_id,
      contract_date,
      type,
      contract_data,
      is_active,
    ];
  }
}
