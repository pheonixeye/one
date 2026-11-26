import 'package:flutter/material.dart';

enum VisitDetailsPageEnum {
  visit_overview(
    en: 'Visit Overview',
    ar: 'نظرة عامة',
  ),
  clinical_notes(
    en: 'Clinical Notes',
    ar: 'الملاحظات الاكلينيكية',
  ),
  visit_forms(
    en: 'Visit Forms',
    ar: 'نماذج الزيارة',
  ),
  visit_drugs(
    en: 'Visit Drugs',
    ar: 'ادوية الزيارة',
  ),
  visit_labs(
    en: 'Visit Labs',
    ar: 'تحاليل الزيارة',
  ),
  visit_rads(
    en: 'Visit Rads',
    ar: 'اشاعات الزيارة',
  ),
  visit_procedures(
    en: 'Visit Procedures',
    ar: 'اجرائات الزيارة',
  ),
  visit_supplies(
    en: 'Visit Supplies',
    ar: 'مستلزمات الزيارة',
  ),
  visit_prescription(
    en: 'Visit Prescription',
    ar: 'روشتة الزيارة',
  );

  final String en;
  final String ar;

  const VisitDetailsPageEnum({
    required this.en,
    required this.ar,
  });

  Color get cardColor => switch (this) {
    VisitDetailsPageEnum.visit_overview => Colors.white,

    VisitDetailsPageEnum.clinical_notes => Colors.green,

    VisitDetailsPageEnum.visit_forms => Colors.teal,

    VisitDetailsPageEnum.visit_drugs => Colors.lime,

    VisitDetailsPageEnum.visit_labs => Colors.orange,

    VisitDetailsPageEnum.visit_rads => Colors.purple,

    VisitDetailsPageEnum.visit_procedures => Colors.red,

    VisitDetailsPageEnum.visit_supplies => Colors.blue,

    VisitDetailsPageEnum.visit_prescription => Colors.yellow,
  };
}
