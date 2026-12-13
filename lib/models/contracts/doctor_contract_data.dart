abstract class DoctorContractData {
  Map<String, dynamic> toJson();

  factory DoctorContractData.fromJson({
    required DoctorContractType type,
    required Map<String, dynamic> data,
  }) {
    return switch (type) {
      DoctorContractType.total_for_doctor => DCTTotalForDoctor(),

      DoctorContractType.fixed_fees_all_visits => DCTFixedAllVisits(
        fixed_fees_all_visits: data['fixed_fees_all_visits'],
      ),

      DoctorContractType.percentage_fees_all_visits => DCTPercentageAllVisits(
        percentage_fees_all_visits: data['percentage_fees_all_visits'],
      ),

      DoctorContractType
          .fixed_fees_per_clinic_plus_percentage_fees_per_visit_with_breakeven_percentage =>
        DCTFixedFeesPerClinicPlusPercentaceFeesPerVisitWithBreakevenPercentage(
          break_even_percentage: data['break_even_percentage'],
          fixed_fees_per_clinic: data['fixed_fees_per_clinic'],
          percentage_fees_per_visit: data['percentage_fees_per_visit'],
        ),

      DoctorContractType
          .fixed_fees_per_non_contact_visit_plus_percentage_per_contract_visit =>
        DCTFixedFeesPerNonContractVisitPlusPercentagePerContractVisit(
          fixed_fees_per_non_contract_visit:
              data['fixed_fees_per_non_contract_visit'],
          percentage_per_contract_visit: data['percentage_per_contract_visit'],
        ),

      DoctorContractType
          .percentage_per_non_contract_visit_plus_percentage_per_contract_visit =>
        DCTPercentagePerNonContractVisitPlusPercentagePerContractVisit(
          percentage_per_non_contract_visit:
              data['percentage_per_non_contract_visit'],
          percentage_per_contract_visit: data['percentage_per_contract_visit'],
        ),
    };
  }
}

final class DCTTotalForDoctor implements DoctorContractData {
  DCTTotalForDoctor();

  @override
  Map<String, dynamic> toJson() {
    return {};
  }
}

final class DCTFixedAllVisits implements DoctorContractData {
  final num fixed_fees_all_visits;

  DCTFixedAllVisits({
    required this.fixed_fees_all_visits,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "fixed_fees_all_visits": fixed_fees_all_visits,
    };
  }
}

final class DCTPercentageAllVisits implements DoctorContractData {
  final num percentage_fees_all_visits;

  DCTPercentageAllVisits({
    required this.percentage_fees_all_visits,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "percentage_fees_all_visits": percentage_fees_all_visits,
    };
  }
}

final class DCTFixedFeesPerClinicPlusPercentaceFeesPerVisitWithBreakevenPercentage
    implements DoctorContractData {
  final num break_even_percentage;
  final num fixed_fees_per_clinic;
  final num percentage_fees_per_visit;

  DCTFixedFeesPerClinicPlusPercentaceFeesPerVisitWithBreakevenPercentage({
    required this.break_even_percentage,
    required this.fixed_fees_per_clinic,
    required this.percentage_fees_per_visit,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "break_even_percentage": break_even_percentage,
      "fixed_fees_per_clinic": fixed_fees_per_clinic,
      "percentage_fees_per_visit": percentage_fees_per_visit,
    };
  }
}

final class DCTFixedFeesPerNonContractVisitPlusPercentagePerContractVisit
    implements DoctorContractData {
  final num fixed_fees_per_non_contract_visit;
  final num percentage_per_contract_visit;

  DCTFixedFeesPerNonContractVisitPlusPercentagePerContractVisit({
    required this.fixed_fees_per_non_contract_visit,
    required this.percentage_per_contract_visit,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      "fixed_fees_per_non_contract_visit": fixed_fees_per_non_contract_visit,
      "percentage_per_contract_visit": percentage_per_contract_visit,
    };
  }
}

final class DCTPercentagePerNonContractVisitPlusPercentagePerContractVisit
    implements DoctorContractData {
  final num percentage_per_non_contract_visit;
  final num percentage_per_contract_visit;

  DCTPercentagePerNonContractVisitPlusPercentagePerContractVisit({
    required this.percentage_per_non_contract_visit,
    required this.percentage_per_contract_visit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      "percentage_per_non_contract_visit": percentage_per_non_contract_visit,
      "percentage_per_contract_visit": percentage_per_contract_visit,
    };
  }
}

enum DoctorContractType {
  total_for_doctor(
    i: 0,
    en: 'Total For Doctor',
    ar: 'الصافي للطبيب',
  ), //الصافي للطبيب
  fixed_fees_all_visits(
    i: 1,
    en: 'Fixed Fees Per Clinic',
    ar: 'فكسد في العيادة',
  ), //فكسد في العيادة
  percentage_fees_all_visits(
    i: 2,
    en: 'Percentage Fees Per Clinic',
    ar: 'نسبة من الكشوفات',
  ), //نسبة من الكشوفات
  fixed_fees_per_clinic_plus_percentage_fees_per_visit_with_breakeven_percentage(
    i: 3,
    en: 'Fixed Fees Per Clinic Plus Percentage After Break Even Percentage',
    ar: 'بعد نسبة من الفكسد -> فكسد و نسبة من الكشوفات',
  ), // بعد نسبة من الفكسد -> فكسد و نسبة من الكشوفات
  fixed_fees_per_non_contact_visit_plus_percentage_per_contract_visit(
    i: 4,
    en: 'Fixed Fees Per Non-Contract Visit Plus Percentage Per Contract Visit',
    ar: 'فكسد في الكشوفات العادية و نسبة من العقود',
  ), //فكسد في الكشوفات العادية و نسبة من العقود
  percentage_per_non_contract_visit_plus_percentage_per_contract_visit(
    i: 5,
    en: 'Percentage Per Non-Contract Visit Plus Percentage Per Contract Visit',
    ar: 'نسبة من الكشوفات العادية و نسبة مختلفة من الكشوفات العقود',
  ); //نسبة من الكشوفات العادية و نسبة مختلفة من الكشوفات العقود

  final num i;
  final String en;
  final String ar;

  const DoctorContractType({
    required this.i,
    required this.en,
    required this.ar,
  });

  factory DoctorContractType.fromI(num i) {
    return switch (i) {
      1 => fixed_fees_all_visits,
      2 => percentage_fees_all_visits,
      3 =>
        fixed_fees_per_clinic_plus_percentage_fees_per_visit_with_breakeven_percentage,
      4 => fixed_fees_per_non_contact_visit_plus_percentage_per_contract_visit,
      5 => percentage_per_non_contract_visit_plus_percentage_per_contract_visit,
      _ => total_for_doctor,
    };
  }
}
