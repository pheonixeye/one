import 'package:flutter/material.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/providers/px_add_new_visit_dialog.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/providers/px_patient_contracts.dart';
import 'package:provider/provider.dart';

class PatientContractPicker extends StatelessWidget {
  const PatientContractPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer3<PxAddNewVisitDialog, PxPatientContracts, PxLocale>(
      builder: (context, s, c, l, _) {
        return ListTile(
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(context.loc.pickPatientContract),
          ),
          subtitle: FormField<PatientContract>(
            builder: (field) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: RadioGroup<PatientContract>(
                  groupValue: s.contract,
                  onChanged: (value) {
                    s.selectPatientContract(value);
                  },
                  child: Column(
                    spacing: 0,
                    children: [
                      if (s.doctor != null)
                        ...[PatientContract.notSpecified(s.doctor!.id)].map((
                          e,
                        ) {
                          bool _isSelected = e == s.contract;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: RadioListTile<PatientContract>(
                              shape: s.tileBorder(_isSelected),
                              selected: _isSelected,
                              enabled: e.is_active,
                              tileColor: s.unSelectedColor,
                              selectedTileColor: s.selectedColor,
                              title: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    l.isEnglish ? e.name_en : e.name_ar,
                                  ),
                                  const SizedBox(width: 4),
                                  Card.outlined(
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(
                                            12,
                                          ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Text(
                                        l.isEnglish
                                            ? e.contract_type.name_en
                                            : e.contract_type.name_ar,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              controlAffinity: ListTileControlAffinity.leading,
                              value: e,
                            ),
                          );
                        }),
                      if (s.clinic != null && c.patientContracts != null)
                        ...c.patientContracts!.map((e) {
                          bool _isSelected = e == s.contract;
                          if (!s.clinic!.doc_id.contains(e.doc_id)) {
                            return const SizedBox();
                          }
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: RadioListTile<PatientContract>(
                              shape: s.tileBorder(_isSelected),
                              selected: _isSelected,
                              enabled: e.is_active,
                              tileColor: s.unSelectedColor,
                              selectedTileColor: s.selectedColor,
                              title: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    l.isEnglish ? e.name_en : e.name_ar,
                                  ),
                                  const SizedBox(width: 4),
                                  Card.outlined(
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(12),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Text(
                                        l.isEnglish
                                            ? e.contract_type.name_en
                                            : e.contract_type.name_ar,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              controlAffinity: ListTileControlAffinity.leading,
                              value: e,
                            ),
                          );
                        }),
                      s.validationErrorWidget(field),
                    ],
                  ),
                ),
              );
            },
            validator: (value) {
              if (s.patientProgressStatus == null) {
                return context.loc.pickPatientContract;
              }
              return null;
            },
          ),
        );
      },
    );
  }
}
