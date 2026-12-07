import 'package:flutter/material.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/extensions/is_mobile_context.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/models/doctor_items/pi_drug.dart';
import 'package:one/models/preset.dart';
import 'package:one/providers/px_auth.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/providers/px_presets.dart';
import 'package:one/providers/px_profile_items/px_pi_drugs.dart';
import 'package:one/widgets/central_error.dart';
import 'package:one/widgets/central_loading.dart';
import 'package:one/widgets/sm_btn.dart';
import 'package:provider/provider.dart';

class DrugPresetCreateEditDialog extends StatefulWidget {
  const DrugPresetCreateEditDialog({
    super.key,
    required this.selectedDrugs,
    required this.type,
  });
  final Map<String, String> selectedDrugs;
  final PresetType type;

  @override
  State<DrugPresetCreateEditDialog> createState() =>
      _DrugPresetCreateEditDialogState();
}

class _DrugPresetCreateEditDialogState
    extends State<DrugPresetCreateEditDialog> {
  late final formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;

  final ValueNotifier<Map<String, String>> _drugsNotifier = ValueNotifier({});

  void _addPiDrug(String id) {
    _drugsNotifier.value = {
      ..._drugsNotifier.value,
      id: '',
    };
  }

  void _removePiDrug(String id) {
    final _current = _drugsNotifier.value;
    _current.removeWhere((k, v) => k == id);
    _drugsNotifier.value = {..._current};
  }

  void _setOrTogglePiDrugDose(String id, String dose) {
    if (_drugsNotifier.value[id] == dose) {
      _drugsNotifier.value = {
        ..._drugsNotifier.value,
        id: '',
      };
    } else {
      _drugsNotifier.value = {
        ..._drugsNotifier.value,
        id: dose,
      };
    }
  }

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _drugsNotifier.value = {...widget.selectedDrugs};
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<PxPiDrugs, PxPresets, PxLocale>(
      builder: (context, ld, p, l, _) {
        while (ld.drugs == null || p.result == null) {
          return const CentralLoading();
        }

        while (ld.drugs is ApiErrorResult || p.result is ApiErrorResult) {
          return CentralError(
            code: (p.result as ApiErrorResult).errorCode,
            toExecute: () async {
              ld.retry();
              p.retry();
            },
          );
        }
        final _piDrugs = (ld.drugs as ApiDataResult<List<PiDrug>>).data;

        return AlertDialog(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.heightOf(context),
            minHeight: MediaQuery.heightOf(context) / 3,
          ),
          title: Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: context.loc.addNewDrugsPreset,
                  ),
                ),
              ),
              IconButton.outlined(
                onPressed: () {
                  Navigator.pop(context, null);
                },
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          scrollable: true,
          contentPadding: const EdgeInsets.all(8),
          content: ValueListenableBuilder(
            valueListenable: _drugsNotifier,
            builder: (context, _, _) {
              return Form(
                key: formKey,
                child: Column(
                  spacing: 4,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(context.loc.presetTitle),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: _titleController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return context.loc.enterTitleForPreset;
                          }
                          return null;
                        },
                      ),
                    ),
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(context.loc.drugs),
                    ),
                    ..._piDrugs.map((pl) {
                      final _isSelected = _drugsNotifier.value.keys.contains(
                        pl.id,
                      );
                      final _index = _piDrugs.indexOf(pl);
                      return Card.outlined(
                        child: CheckboxListTile(
                          title: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              spacing: 8,
                              children: [
                                SmBtn(
                                  child: Text('${_index + 1}'),
                                ),
                                Text(
                                  l.isEnglish ? pl.name_en : pl.name_ar,
                                ),
                              ],
                            ),
                          ),
                          selected: _isSelected,
                          selectedTileColor: Colors.amber.shade50,
                          subtitle: Padding(
                            padding: const EdgeInsetsDirectional.only(
                              start: 8.0,
                            ),
                            child: Wrap(
                              spacing: 4,
                              runSpacing: 4,
                              children: [
                                if (!context.isMobile)
                                  const SizedBox(width: 50),
                                ...pl.default_doses.map((
                                  dose,
                                ) {
                                  final _isSelectedDose =
                                      _drugsNotifier.value[pl.id] == dose;

                                  return FilterChip.elevated(
                                    label: Padding(
                                      padding: const EdgeInsets.all(
                                        4.0,
                                      ),
                                      child: Text(dose),
                                    ),
                                    selected: _isSelectedDose,
                                    selectedColor: Colors.blue.shade50,
                                    onSelected: (val) {
                                      _setOrTogglePiDrugDose(
                                        pl.id,
                                        dose,
                                      );
                                    },
                                  );
                                }),
                              ],
                            ),
                          ),
                          value: _isSelected,
                          onChanged: (val) {
                            if (_isSelected) {
                              _removePiDrug(pl.id);
                            } else {
                              _addPiDrug(pl.id);
                            }
                          },
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
          ),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: const EdgeInsets.all(8),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final _preset = Preset(
                    id: '',
                    title: _titleController.text,
                    doc_id: context.read<PxAuth>().doc_id,
                    type: widget.type,
                    preset: {..._drugsNotifier.value},
                  );

                  Navigator.pop(context, _preset);
                }
              },
              label: Text(context.loc.confirm),
              icon: Icon(Icons.check, color: Colors.green.shade100),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context, null);
              },
              label: Text(context.loc.cancel),
              icon: const Icon(Icons.close, color: Colors.red),
            ),
          ],
        );
      },
    );
  }
}
