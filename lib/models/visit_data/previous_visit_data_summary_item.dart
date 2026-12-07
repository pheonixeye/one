import 'package:equatable/equatable.dart';
import 'package:one/models/doctor_items/pi_drug.dart';
import 'package:one/models/doctor_items/pi_lab.dart';
import 'package:one/models/doctor_items/pi_procedure.dart';
import 'package:one/models/doctor_items/pi_rads.dart';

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
