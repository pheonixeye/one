import 'package:equatable/equatable.dart';

class DoctorReclaimables extends Equatable {
  //TODO: calculate doctor visits and expected salary / fees per duration
  final String id;
  const DoctorReclaimables({
    required this.id,
  });

  DoctorReclaimables copyWith({
    String? id,
  }) {
    return DoctorReclaimables(
      id: id ?? this.id,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
    };
  }

  factory DoctorReclaimables.fromJson(Map<String, dynamic> map) {
    return DoctorReclaimables(
      id: map['id'] as String,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [id];
}
