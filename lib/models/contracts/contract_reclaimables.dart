import 'package:equatable/equatable.dart';

///TODO: genrate a monthly report to a specific contract holder listing
///visits and amount to be collected or paid
class ContractReclaimables extends Equatable {
  final String id;

  const ContractReclaimables({
    required this.id,
  });

  ContractReclaimables copyWith({
    String? id,
  }) {
    return ContractReclaimables(
      id: id ?? this.id,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
    };
  }

  factory ContractReclaimables.fromJson(Map<String, dynamic> map) {
    return ContractReclaimables(
      id: map['id'] as String,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [id];
}
