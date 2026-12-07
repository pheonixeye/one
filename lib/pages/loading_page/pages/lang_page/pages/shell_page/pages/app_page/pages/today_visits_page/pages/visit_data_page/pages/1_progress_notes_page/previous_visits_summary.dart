import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart' as intl;
import 'package:one/extensions/loc_ext.dart';
import 'package:one/functions/first_where_or_null.dart';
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
}

final List<_btnSegData> _btnSegments = const [
  _btnSegData(
    value: 'drugs',
    icon: Icon(
      FontAwesomeIcons.prescriptionBottle,
    ),
    color: Colors.blue,
  ),
  _btnSegData(
    value: 'labs',
    icon: Icon(
      FontAwesomeIcons.droplet,
    ),
    color: Colors.red,
  ),
  _btnSegData(
    value: 'rads',
    icon: Icon(
      FontAwesomeIcons.radiation,
    ),
    color: Colors.green,
  ),
  _btnSegData(
    value: 'procedures',
    icon: Icon(
      FontAwesomeIcons.kitMedical,
    ),
    color: Colors.yellow,
  ),
];

class PreviousVisitsSummary extends StatefulWidget {
  const PreviousVisitsSummary({super.key});

  @override
  State<PreviousVisitsSummary> createState() => _PreviousVisitsSummaryState();
}

class _PreviousVisitsSummaryState extends State<PreviousVisitsSummary> {
  final ValueNotifier<Set<String>> _selectedBtnSegment = ValueNotifier({
    'drugs',
  });

  late final l = context.read<PxLocale>();

  late final vd = context.read<PxVisitData>();

  List<Widget> _buildPreviousAccordingToValue(String value) {
    return vd.previousVisitsSummaryList.map((prev) {
      return Card.outlined(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            title: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '(${prev.index + 1}) ${intl.DateFormat(
                    'dd - MM - yyyy',
                    l.lang,
                  ).format(prev.visit_date)}',
                ),
                const Divider(
                  color: Colors.blue,
                ),
              ],
            ),
            subtitle: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    prev.diagnosis.isEmpty
                        ? context.loc.noDiagnosisRecorded
                        : prev.diagnosis,
                  ),
                ),
                const Divider(
                  color: Colors.blue,
                ),
                if (value == 'drugs') ...[
                  if (prev.drug_data.isEmpty)
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        context.loc.noDrugsWerePrescribed,
                      ),
                    )
                  else
                    ...prev.drug_data.entries.map((dd) {
                      return Text.rich(
                        TextSpan(
                          text: "(R\\) ${dd.key.prescriptionNameEn}",
                          children: [
                            TextSpan(text: '\n'),
                            TextSpan(text: dd.value),
                          ],
                        ),
                      );
                    }),
                ],
                if (value == 'labs') ...[
                  if (prev.lab_data.isEmpty)
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        context.loc.noLabsWereRequested,
                      ),
                    )
                  else
                    ...prev.lab_data.map((ld) {
                      return Text.rich(
                        TextSpan(
                          text:
                              "(R\\) ${l.isEnglish ? ld.name_en : ld.name_ar}",
                          children: [
                            TextSpan(text: '\n'),
                            TextSpan(text: ld.special_instructions),
                          ],
                        ),
                      );
                    }),
                ],
                if (value == 'rads') ...[
                  if (prev.rad_data.isEmpty)
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        context.loc.noRadsWereRequested,
                      ),
                    )
                  else
                    ...prev.rad_data.map((rd) {
                      return Text.rich(
                        TextSpan(
                          text:
                              "(R\\) ${l.isEnglish ? rd.name_en : rd.name_ar}",
                          children: [
                            TextSpan(text: '\n'),
                            TextSpan(text: rd.special_instructions),
                          ],
                        ),
                      );
                    }),
                ],
                if (value == 'procedures') ...[
                  if (prev.proc_data.isEmpty)
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        context.loc.noProceduresWerePerformed,
                      ),
                    )
                  else
                    ...prev.proc_data.map((pd) {
                      return Text.rich(
                        TextSpan(
                          text:
                              "(R\\) ${l.isEnglish ? pd.name_en : pd.name_ar}",
                        ),
                      );
                    }),
                ],
              ],
            ),
          ),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ValueListenableBuilder(
          valueListenable: _selectedBtnSegment,
          builder: (context, value, child) {
            return Column(
              children: [
                SegmentedButton<String>(
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: Colors.amber,
                  ),
                  showSelectedIcon: false,
                  segments: [
                    ..._btnSegments.map(
                      (e) => ButtonSegment(
                        value: e.value,
                        icon: e.icon,
                      ),
                    ),
                  ],
                  onSelectionChanged: (val) {
                    _selectedBtnSegment.value = val;
                  },
                  selected: value,
                ),
                const SizedBox(height: 4),
                const Divider(
                  height: 2,
                  thickness: 2,
                ),
                Expanded(
                  child: ListView(
                    children: [
                      Row(
                        children: [
                          Card.outlined(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(12),
                            ),
                            color: _btnSegments
                                .firstWhereOrNull((e) => e.value == value.first)
                                ?.color,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                switch (value.first) {
                                  'drugs' =>
                                    '${context.loc.previous}  ${context.loc.visitDrugs}',
                                  'labs' =>
                                    '${context.loc.previous}  ${context.loc.visitLabs}',
                                  'rads' =>
                                    '${context.loc.previous}  ${context.loc.visitRads}',
                                  'procedures' =>
                                    '${context.loc.previous}  ${context.loc.visitProcedures}',
                                  _ => '',
                                },
                                style: TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                      ..._buildPreviousAccordingToValue(
                        value.first,
                      ),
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
