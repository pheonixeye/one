import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart' as intl;
import 'package:one/extensions/loc_ext.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/providers/px_visit_data.dart';
import 'package:provider/provider.dart';

// ignore: camel_case_types
class _btnSegData {
  final Icon icon;
  final String value;
  final Color color;
  const _btnSegData({
    required this.icon,
    required this.value,
    required this.color,
  });
  factory _btnSegData.drugs() {
    return _btnSegData(
      value: 'drugs',
      icon: Icon(
        FontAwesomeIcons.prescriptionBottle,
      ),
      color: Colors.blue,
    );
  }
  factory _btnSegData.labs() {
    return _btnSegData(
      value: 'labs',
      icon: Icon(
        FontAwesomeIcons.droplet,
      ),
      color: Colors.red,
    );
  }
  factory _btnSegData.rads() {
    return _btnSegData(
      value: 'rads',
      icon: Icon(
        FontAwesomeIcons.radiation,
      ),
      color: Colors.green,
    );
  }
  factory _btnSegData.procedures() {
    return _btnSegData(
      value: 'procedures',
      icon: Icon(
        FontAwesomeIcons.kitMedical,
      ),
      color: Colors.yellow,
    );
  }
  factory _btnSegData.diagnosis() {
    return _btnSegData(
      value: 'diagnosis',
      icon: Icon(
        FontAwesomeIcons.userDoctor,
      ),
      color: Colors.teal.shade200,
    );
  }

  static Widget _buildSectionHeader(_btnSegData data) {
    return Row(
      children: [
        Card.outlined(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(
              12,
            ),
          ),
          color: data.color,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              spacing: 8,
              children: [
                Icon(
                  data.icon.icon,
                  size: 16,
                ),
                Text(data.value),
              ],
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}

class PreviousVisitsSummary extends StatelessWidget {
  const PreviousVisitsSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer2<PxVisitData, PxLocale>(
          builder: (context, vd, l, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card.outlined(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        const Icon(Icons.calendar_month),
                        Text(
                          context.loc.previousPatientVisits,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Divider(
                  height: 2,
                  thickness: 2,
                ),
                Expanded(
                  child: ListView(
                    cacheExtent: 30000,
                    children: [
                      ...vd.previousVisitsSummaryList.map((prev) {
                        return Card.outlined(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              spacing: 4,
                              children: [
                                ListTile(
                                  title: Text(
                                    '(${prev.index + 1}) ${intl.DateFormat(
                                      'dd - MM - yyyy',
                                      l.lang,
                                    ).format(prev.visit_date)}',
                                  ),
                                ),
                                //#diagnosis
                                _btnSegData._buildSectionHeader(
                                  _btnSegData.diagnosis(),
                                ),

                                Text(
                                  prev.diagnosis.isEmpty
                                      ? context.loc.noDiagnosisRecorded
                                      : prev.diagnosis,
                                  textAlign: TextAlign.start,
                                ),
                                const Divider(),
                                //#drugs
                                _btnSegData._buildSectionHeader(
                                  _btnSegData.drugs(),
                                ),
                                if (prev.drug_data.isEmpty)
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      context.loc.noDrugsWerePrescribed,
                                    ),
                                  )
                                else
                                  ...prev.drug_data.entries.map((dd) {
                                    return Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text.rich(
                                        TextSpan(
                                          text:
                                              "(R\\) ${dd.key.prescriptionNameEn}",
                                          children: [
                                            TextSpan(text: '\n'),
                                            TextSpan(text: dd.value),
                                          ],
                                        ),
                                        textAlign: TextAlign.start,
                                      ),
                                    );
                                  }),
                                const Divider(),
                                //#labs
                                _btnSegData._buildSectionHeader(
                                  _btnSegData.labs(),
                                ),

                                if (prev.lab_data.isEmpty)
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      context.loc.noLabsWereRequested,
                                    ),
                                  )
                                else
                                  ...prev.lab_data.map((ld) {
                                    return Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text.rich(
                                        TextSpan(
                                          text:
                                              "(R\\) ${l.isEnglish ? ld.name_en : ld.name_ar}",
                                          children: [
                                            TextSpan(text: '\n'),
                                            TextSpan(
                                              text: ld.special_instructions,
                                            ),
                                          ],
                                        ),
                                        textAlign: TextAlign.start,
                                      ),
                                    );
                                  }),
                                const Divider(),
                                //#rads
                                _btnSegData._buildSectionHeader(
                                  _btnSegData.rads(),
                                ),
                                if (prev.rad_data.isEmpty)
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      context.loc.noRadsWereRequested,
                                    ),
                                  )
                                else
                                  ...prev.rad_data.map((rd) {
                                    return Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text.rich(
                                        TextSpan(
                                          text:
                                              "(R\\) ${l.isEnglish ? rd.name_en : rd.name_ar}",
                                          children: [
                                            TextSpan(text: '\n'),
                                            TextSpan(
                                              text: rd.special_instructions,
                                            ),
                                          ],
                                        ),
                                        textAlign: TextAlign.start,
                                      ),
                                    );
                                  }),
                                const Divider(),
                                //#procedures
                                _btnSegData._buildSectionHeader(
                                  _btnSegData.procedures(),
                                ),
                                if (prev.proc_data.isEmpty)
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      context.loc.noProceduresWerePerformed,
                                    ),
                                  )
                                else
                                  ...prev.proc_data.map((pd) {
                                    return Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: Text.rich(
                                        TextSpan(
                                          text:
                                              "(R\\) ${l.isEnglish ? pd.name_en : pd.name_ar}",
                                        ),
                                        textAlign: TextAlign.start,
                                      ),
                                    );
                                  }),
                                const Divider(),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
