import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:one/extensions/number_translator.dart';
import 'package:one/extensions/true_false_null_string_handler.dart';
import 'package:one/models/translatable.dart';

class PatientContract extends Equatable {
  final String id;
  final String doc_id;
  final String name_en;
  final String name_ar;
  final bool is_active;
  final ContractType contract_type;
  final ContractData contract_data;

  const PatientContract({
    required this.id,
    required this.doc_id,
    required this.name_en,
    required this.name_ar,
    required this.is_active,
    required this.contract_type,
    required this.contract_data,
  });

  PatientContract copyWith({
    String? id,
    String? doc_id,
    String? name_en,
    String? name_ar,
    bool? is_active,
    ContractType? contract_type,
    ContractData? contract_data,
  }) {
    return PatientContract(
      id: id ?? this.id,
      doc_id: doc_id ?? this.doc_id,
      name_en: name_en ?? this.name_en,
      name_ar: name_ar ?? this.name_ar,
      is_active: is_active ?? this.is_active,
      contract_type: contract_type ?? this.contract_type,
      contract_data: contract_data ?? this.contract_data,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'doc_id': doc_id,
      'name_en': name_en,
      'name_ar': name_ar,
      'is_active': is_active,
      'contract_type': contract_type.type,
      'contract_data': contract_data.toJson(),
    };
  }

  factory PatientContract.fromJson(Map<String, dynamic> map) {
    final _contract_type = ContractType.fromDbType(
      map['contract_type'] as String,
    );
    return PatientContract(
      id: map['id'] as String,
      doc_id: map['doc_id'] as String,
      name_en: map['name_en'] as String,
      name_ar: map['name_ar'] as String,
      is_active: map['is_active'] as bool,
      contract_type: _contract_type,
      contract_data: ContractData.fromContractType(
        type: _contract_type,
        map: map['contract_data'] as Map<String, dynamic>,
      ),
    );
  }

  factory PatientContract.notSpecified(String doc_id) {
    final _ContractType = ContractType.not_specified;
    return PatientContract(
      id: '',
      doc_id: doc_id,
      name_en: 'No Contract',
      name_ar: 'بدون تعاقد',
      is_active: true,
      contract_type: _ContractType,
      contract_data: ContractData.fromContractType(
        type: _ContractType,
        map: {},
      ),
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props {
    return [
      id,
      // doc_id,
      name_en,
      name_ar,
      is_active,
      contract_type,
      contract_data,
    ];
  }

  String summary(bool isEnglish, BuildContext context) {
    if (isEnglish) {
      return """
$name_en
${is_active ? 'Activated' : 'InActive'}
${contract_data.forWidgets().entries.map((e) => '${e.value.en} : ${contract_data.toJson()[e.key]}\n')}
      """
          .handleBoolAndNull
          .replaceAll(',', '');
    } else {
      return """
$name_ar
${is_active ? 'مفعل' : 'غير مفعل'}
${contract_data.forWidgets().entries.map((e) => '${e.value.ar} : ${contract_data.toJson()[e.key]}\n')}
       """
          .toArabicNumber(context)
          .handleBoolAndNull
          .replaceAll(',', '');
    }
  }
}

enum ContractType {
  not_specified(
    type: 'not_specified',
    name_en: 'Not Specified',
    name_ar: 'غير محدد',
  ),
  booking_application(
    type: 'booking_application',
    name_en: 'Booking Application',
    name_ar: 'منصة حجز مرضي',
  ),
  insurance_company(
    type: 'insurance_company',
    name_en: 'Insurance Company',
    name_ar: 'تعاقد / شركة تامين / جهة تامين',
  );

  final String type;
  final String name_en;
  final String name_ar;

  const ContractType({
    required this.type,
    required this.name_en,
    required this.name_ar,
  });

  factory ContractType.fromDbType(String? type) {
    return switch (type) {
      'booking_application' => ContractType.booking_application,
      'insurance_company' => ContractType.insurance_company,
      _ => ContractType.not_specified,
    };
  }

  Color get getCardColor {
    return switch (this) {
      ContractType.not_specified => Colors.blue.shade50,

      ContractType.booking_application => Colors.brown.shade50,

      ContractType.insurance_company => Colors.indigo.shade50,
    };
  }

  Color get getCardBorderColor {
    return switch (this) {
      ContractType.not_specified => Colors.blue,

      ContractType.booking_application => Colors.brown,

      ContractType.insurance_company => Colors.indigo,
    };
  }
}

abstract class ContractData with EquatableMixin {
  const ContractData();

  factory ContractData.fromContractType({
    required ContractType type,
    required Map<String, dynamic> map,
  }) {
    return switch (type) {
      ContractType.not_specified => ContractDataNotSpecified(),
      ContractType.booking_application => ContractDataBookingApplication(
        consultation_fees: map['consultation_fees'],
        followup_fees: map['followup_fees'],
        is_fixed_fees: map['is_fixed_fees'],
        application_fees: map['application_fees'],
        application_percentage: map['application_percentage'],
        app_collects_fees_on_followups: map['app_collects_fees_on_followups'],
        due_date_day: map['due_date_day'],
      ),
      ContractType.insurance_company => ContractDataInsuranceCompany(
        consultation_fees: map['consultation_fees'],
        followup_fees: map['followup_fees'],
        patient_pays_percentage: map['patient_pays_percentage'],
        requires_approval_for_each_visit:
            map['requires_approval_for_each_visit'],
        patient_percent: map['patient_percent'],
      ),
    };
  }

  Map<String, dynamic> toJson();

  Map<String, TypedTranslatable> forWidgets();

  ContractData copyWith();

  ContractData copyWithOneParameter({
    required String key,
    required dynamic value,
  });

  num calculateConsultationFees([num? fees]);

  num calculateFollowUpFees([num? fees]);

  num calculateFeesToBePaidConsultation([num? fees]);

  num calculateFeesToBePaidFollowUp([num? fees]);

  num calculateFeesToBeCollectedConsultation([num? fees]);

  num calculateFeesToBeCollectedFollowUp([num? fees]);

  num calculateFeesCollectedConsultation([num? fees]);

  num calculateFeesCollectedFollowUp([num? fees]);

  num calculateFeesPaidConsultation([num? fees]);

  num calculateFeesPaidFollowUp([num? fees]);
}

class ContractDataNotSpecified extends ContractData {
  @override
  List<Object?> get props => [];
  @override
  Map<String, dynamic> toJson() => {};

  @override
  Map<String, TypedTranslatable> forWidgets() => {};

  @override
  ContractDataNotSpecified copyWith() {
    return ContractDataNotSpecified();
  }

  @override
  ContractDataNotSpecified copyWithOneParameter({
    required String key,
    required dynamic value,
  }) {
    return ContractDataNotSpecified();
  }

  @override
  num calculateConsultationFees([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesCollectedConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesCollectedFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesPaidConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesPaidFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBeCollectedConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBeCollectedFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBePaidConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBePaidFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFollowUpFees([num? fees]) {
    return fees ?? 0;
  }
}

class ContractDataBookingApplication extends ContractData {
  final num? consultation_fees;
  final num? followup_fees;
  final bool? is_fixed_fees;
  final bool? app_collects_fees_on_followups;
  final num? application_fees;
  final num? application_percentage;
  final num? due_date_day;

  ContractDataBookingApplication({
    required this.consultation_fees,
    required this.followup_fees,
    required this.is_fixed_fees,
    required this.app_collects_fees_on_followups,
    required this.due_date_day,
    this.application_fees,
    this.application_percentage,
  });

  @override
  List<Object?> get props => [
    consultation_fees,
    followup_fees,
    app_collects_fees_on_followups,
    due_date_day,
    is_fixed_fees,
    application_fees,
    application_percentage,
  ];

  @override
  ContractDataBookingApplication copyWith({
    num? consultation_fees,
    num? followup_fees,
    bool? is_fixed_fees,
    bool? app_collects_fees_on_followups,
    num? due_date_day,
    num? application_fees,
    num? application_percentage,
  }) {
    return ContractDataBookingApplication(
      consultation_fees: consultation_fees ?? this.consultation_fees,
      followup_fees: followup_fees ?? this.followup_fees,
      is_fixed_fees: is_fixed_fees ?? this.is_fixed_fees,
      app_collects_fees_on_followups:
          app_collects_fees_on_followups ?? this.app_collects_fees_on_followups,
      application_fees: application_fees ?? this.application_fees,
      due_date_day: due_date_day ?? this.due_date_day,
      application_percentage:
          application_percentage ?? this.application_percentage,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'consultation_fees': consultation_fees,
      'followup_fees': followup_fees,
      'is_fixed_fees': is_fixed_fees,
      'application_fees': application_fees,
      'application_percentage': application_percentage,
      'app_collects_fees_on_followups': app_collects_fees_on_followups,
      'due_date_day': due_date_day,
    };
  }

  factory ContractDataBookingApplication.fromJson(Map<String, dynamic> map) {
    return ContractDataBookingApplication(
      //TODO: need to handle consultations and fu with both fixed and %
      consultation_fees: map['consultation_fees'] as num?,
      followup_fees: map['followup_fees'] as num?,
      is_fixed_fees: map['is_fixed_fees'] as bool?,
      app_collects_fees_on_followups:
          map['app_collects_fees_on_followups'] as bool?,
      application_fees: map['application_fees'] != null
          ? map['application_fees'] as num?
          : null,
      application_percentage: map['application_percentage'] != null
          ? map['application_percentage'] as num?
          : null,
      due_date_day: map['due_date_day'] != null
          ? map['due_date_day'] as num?
          : null,
    );
  }

  // num? get calculatedClinicConsultationFees {
  //   if (is_fixed_fees && application_fees != null) {
  //     return consultation_fees - application_fees!;
  //   } else if (!is_fixed_fees && application_percentage != null) {
  //     return consultation_fees * application_percentage! / 100;
  //   } else {
  //     return null;
  //   }
  // }

  @override
  Map<String, TypedTranslatable> forWidgets() => {
    'consultation_fees': TypedTranslatable(
      en: 'Consultation Fees',
      ar: 'رسوم الكشف',
      type: num,
    ),
    'followup_fees': TypedTranslatable(
      en: 'Follow Up Fees',
      ar: 'رسوم الاستشارة',
      type: num,
    ),
    'is_fixed_fees': TypedTranslatable(
      en: 'Application Fees Are Fixed Not Percentage',
      ar: 'منصة الحجز تتعامل بسعر ثابت و ليس نسبة',
      type: bool,
    ),
    'app_collects_fees_on_followups': TypedTranslatable(
      en: 'Application Collects Fees For Follou Ups',
      ar: 'منصة الحجز تحصل اتعاب علي الاستشارات',
      type: bool,
    ),
    'application_fees': TypedTranslatable(
      en: 'Application Fees In Pounds',
      ar: 'رسوم منصة الحجز بالجنيه',
      type: num,
    ),
    'application_percentage': TypedTranslatable(
      en: 'Application Percentage %',
      ar: 'نسبة رسوم منصة الحجز',
      type: num,
    ),
    'due_date_day': TypedTranslatable(
      en: 'Due Date Day (Day On Month On Which The App Gets Its Payment)',
      ar: 'تاريخ التخصيل الشهري - تاريخ اصدار الفاتورة الشهرية لمنصة الحجز',
      type: num,
    ),
  };

  @override
  ContractDataBookingApplication copyWithOneParameter({
    required String key,
    required dynamic value,
  }) {
    final _newJson = toJson();
    _newJson[key] = value;
    return ContractDataBookingApplication.fromJson(_newJson);
  }

  @override
  num calculateConsultationFees([num? fees]) {
    if (is_fixed_fees == true) {
      return consultation_fees! - application_fees!;
    } else if (is_fixed_fees == false) {
      final _app_fees_from_percentage =
          (application_percentage! * consultation_fees!) / 100;
      return ((consultation_fees!) - _app_fees_from_percentage).round();
    } else {
      //HACK: to exhaust the cases
      return fees ?? 0;
    }
  }

  @override
  num calculateFeesCollectedConsultation([num? fees]) {
    if (is_fixed_fees == true) {
      return consultation_fees! - application_fees!;
    } else if (is_fixed_fees == false) {
      final _app_fees_from_percentage =
          (application_percentage! * consultation_fees!) / 100;
      return ((consultation_fees!) - _app_fees_from_percentage).round();
    } else {
      //HACK: to exhaust the cases
      return fees ?? 0;
    }
  }

  @override
  num calculateFeesCollectedFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesPaidConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesPaidFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBeCollectedConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBeCollectedFollowUp([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBePaidConsultation([num? fees]) {
    return fees ?? 0;
  }

  @override
  num calculateFeesToBePaidFollowUp([num? fees]) {
    if (app_collects_fees_on_followups == false ||
        app_collects_fees_on_followups == null) {
      return 0;
    } else {
      if (is_fixed_fees == true) {
        return followup_fees! - application_fees!;
      } else if (is_fixed_fees == false) {
        final _app_fees_from_percentage =
            (application_percentage! * followup_fees!) / 100;
        return ((followup_fees!) - _app_fees_from_percentage).round();
      } else {
        //HACK: to exhaust the cases
        return fees ?? 0;
      }
    }
  }

  @override
  num calculateFollowUpFees([num? fees]) {
    if (app_collects_fees_on_followups == false ||
        app_collects_fees_on_followups == null) {
      return fees ?? 0;
    } else {
      if (is_fixed_fees == true) {
        return followup_fees! - application_fees!;
      } else if (is_fixed_fees == false) {
        final _app_fees_from_percentage =
            (application_percentage! * followup_fees!) / 100;
        return ((followup_fees!) - _app_fees_from_percentage).round();
      } else {
        //HACK: to exhaust the cases
        return fees ?? 0;
      }
    }
  }
}

class ContractDataInsuranceCompany extends ContractData {
  final num? consultation_fees;
  final num? followup_fees;
  final bool? patient_pays_percentage;
  final num? patient_percent;
  final bool? requires_approval_for_each_visit;
  ContractDataInsuranceCompany({
    required this.consultation_fees,
    required this.followup_fees,
    required this.patient_pays_percentage,
    this.patient_percent,
    required this.requires_approval_for_each_visit,
  });

  @override
  ContractDataInsuranceCompany copyWith({
    num? consultation_fees,
    num? followup_fees,
    bool? patient_pays_percentage,
    num? patient_percent,
    bool? requires_approval_for_each_visit,
  }) {
    return ContractDataInsuranceCompany(
      consultation_fees: consultation_fees ?? this.consultation_fees,
      followup_fees: followup_fees ?? this.followup_fees,
      patient_pays_percentage:
          patient_pays_percentage ?? this.patient_pays_percentage,
      patient_percent: patient_percent ?? this.patient_percent,
      requires_approval_for_each_visit:
          requires_approval_for_each_visit ??
          this.requires_approval_for_each_visit,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'consultation_fees': consultation_fees,
      'followup_fees': followup_fees,
      'patient_pays_percentage': patient_pays_percentage,
      'patient_percent': patient_percent,
      'requires_approval_for_each_visit': requires_approval_for_each_visit,
    };
  }

  factory ContractDataInsuranceCompany.fromJson(Map<String, dynamic> map) {
    return ContractDataInsuranceCompany(
      consultation_fees: map['consultation_fees'] as num?,
      followup_fees: map['followup_fees'] as num?,
      patient_pays_percentage: map['patient_pays_percentage'] as bool?,
      patient_percent: map['patient_percent'] != null
          ? map['patient_percent'] as num?
          : null,
      requires_approval_for_each_visit:
          map['requires_approval_for_each_visit'] as bool?,
    );
  }

  @override
  List<Object?> get props => [
    consultation_fees,
    followup_fees,
    patient_pays_percentage,
    patient_percent,
    requires_approval_for_each_visit,
  ];

  @override
  Map<String, TypedTranslatable> forWidgets() => {
    'consultation_fees': TypedTranslatable(
      en: 'Consultation Fees',
      ar: 'رسوم الكشف',
      type: num,
    ),
    'followup_fees': TypedTranslatable(
      en: 'Follow Up Fees',
      ar: 'رسوم الاستشارة',
      type: num,
    ),
    'patient_pays_percentage': TypedTranslatable(
      en: 'Patient Pays A Percentage Per Visit %',
      ar: 'يتحمل المريض نسبة من رسوم الزيارة %',
      type: bool,
    ),
    'patient_percent': TypedTranslatable(
      en: 'Patient Percentage Per Visit %',
      ar: 'نسبة تحمل المريض من رسوم الزيارة %',
      type: num,
    ),
    'requires_approval_for_each_visit': TypedTranslatable(
      en: 'Requires Approval For Each Visit',
      ar: 'يحتاج موافقة من الجهة علي كل زيارة',
      type: bool,
    ),
  };

  @override
  ContractDataInsuranceCompany copyWithOneParameter({
    required String key,
    required dynamic value,
  }) {
    final _newJson = toJson();
    _newJson[key] = value;
    return ContractDataInsuranceCompany.fromJson(_newJson);
  }

  @override
  num calculateConsultationFees([num? fees]) {
    // TODO: implement calculateConsultationFees
    throw UnimplementedError();
  }

  @override
  num calculateFeesCollected([num? fees]) {
    // TODO: implement calculateFeesCollected
    throw UnimplementedError();
  }

  @override
  num calculateFeesPaid([num? fees]) {
    // TODO: implement calculateFeesPaid
    throw UnimplementedError();
  }

  @override
  num calculateFeesToBeCollected([num? fees]) {
    // TODO: implement calculateFeesToBeCollected
    throw UnimplementedError();
  }

  @override
  num calculateFeesToBePaid([num? fees]) {
    // TODO: implement calculateFeesToBePaid
    throw UnimplementedError();
  }

  @override
  num calculateFollowUpFees([num? fees]) {
    // TODO: implement calculateFollowUpFees
    throw UnimplementedError();
  }
}
