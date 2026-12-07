import 'package:one/extensions/deep_map_equality.dart';
import 'package:one/extensions/is_mobile_context.dart';
import 'package:one/functions/contains_arabic.dart';
import 'package:one/models/doctor_items/pi_drug.dart';
import 'package:one/models/preset.dart';
import 'package:one/models/visit_details_page_enum.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/app_profile_setup/pages/pi_drugs_page/pi_drug_create_edit_dialog.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/today_visits_page/pages/visit_data_page/pages/3_drugs_page/widgets/drug_preset_create_edit_dialog.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/today_visits_page/pages/visit_data_page/pages/3_drugs_page/widgets/morphing_btn.dart';
import 'package:one/providers/px_auth.dart';
import 'package:one/providers/px_presets.dart';
import 'package:one/providers/px_profile_items/px_pi_drugs.dart';
import 'package:one/widgets/prompt_dialog.dart';
import 'package:one/widgets/sm_btn.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/functions/shell_function.dart';
import 'package:one/models/visit_data/visit_data.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/today_visits_page/pages/visit_data_page/widgets/visit_details_page_info_header.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/providers/px_visit_data.dart';
import 'package:one/widgets/central_error.dart';
import 'package:one/widgets/central_loading.dart';
import 'package:provider/provider.dart';

class VisitDrugsPage extends StatefulWidget {
  //TODO: Visit Drugs Page Needs To Be Split To Smaller Widgets
  //TODO: 1000+ lines is too much
  const VisitDrugsPage({super.key});

  @override
  State<VisitDrugsPage> createState() => _VisitDrugsPageState();
}

class _VisitDrugsPageState extends State<VisitDrugsPage>
    with TickerProviderStateMixin {
  late final TextEditingController searchController;

  final ValueNotifier<Map<String, String>> _visitDrugsState = ValueNotifier({});

  final ValueNotifier<bool> _isPresetsVisible = ValueNotifier<bool>(true);

  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 600),
    vsync: this,
  )..repeat(reverse: true); // Repeats back and forth indefinitely

  late final AnimationController _bottomSheetController = AnimationController(
    duration: const Duration(milliseconds: 600),
    vsync: this,
  );

  late final _colorAnimation = ColorTween(
    begin: Colors.white,
    end: Colors.red,
  ).animate(_controller);

  void _toogleIsPresetsVisible() {
    _isPresetsVisible.value = !_isPresetsVisible.value;
  }

  void _addPiDrug(String id) {
    _visitDrugsState.value = {
      ..._visitDrugsState.value,
      id: '',
    };
  }

  void _removePiDrug(String id) {
    final _current = _visitDrugsState.value;
    _current.removeWhere((k, v) => k == id);
    _visitDrugsState.value = {..._current};
  }

  void _setOrTogglePiDrugDose(String id, String dose) {
    if (_visitDrugsState.value[id] == dose) {
      _visitDrugsState.value = {
        ..._visitDrugsState.value,
        id: '',
      };
    } else {
      _visitDrugsState.value = {
        ..._visitDrugsState.value,
        id: dose,
      };
    }
  }

  void _setPiDrugsFromPreset(Map<String, String> doses) {
    _visitDrugsState.value = {...doses};
  }

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    _controller.dispose();
    _bottomSheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer4<PxPiDrugs, PxVisitData, PxPresets, PxLocale>(
      builder: (context, d, v, p, l, _) {
        return Scaffold(
          body: Builder(
            builder: (context) {
              while (v.result == null || d.drugs == null || p.result == null) {
                return const CentralLoading();
              }

              while (v.result is ApiErrorResult ||
                  d.drugs is ApiErrorResult ||
                  p.result is ApiErrorResult) {
                return CentralError(
                  code: (v.result as ApiErrorResult).errorCode,
                  toExecute: () async {
                    await d.retry();
                    await v.retry();
                    await p.retry();
                  },
                );
              }
              final _doctor_drugs =
                  (d.filteredDrugs as ApiDataResult<List<PiDrug>>).data;

              final _visit_doses = (v.result as ApiDataResult<VisitData>)
                  .data
                  .drug_data
                  .map((k, v) => MapEntry(k.toString(), v.toString()));

              // final _visit_drugs =
              //     (v.result as ApiDataResult<VisitData>).data.drugs;

              final _drugPresets = (p.result as ApiDataResult<List<Preset>>)
                  .data
                  .where((e) => e.type == PresetType.drug)
                  .toList();

              _visitDrugsState.value = {
                ..._visit_doses,
              };

              return Column(
                children: [
                  VisitDetailsPageInfoHeader(
                    patient:
                        (v.result as ApiDataResult<VisitData>).data.patient,
                    pageData: VisitDetailsPageEnum.visit_drugs,
                    iconData: FontAwesomeIcons.prescription,
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card.outlined(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        //# Search And Filter Row
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: searchController,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  hintText: context
                                      .loc
                                      .searchByEnglishOrArabicItemName,
                                  suffix: InkWell(
                                    onTap: () async {
                                      if (searchController.text
                                          .trim()
                                          .isEmpty) {
                                        return;
                                      }
                                      final _piDrug = await showDialog<PiDrug?>(
                                        context: context,
                                        builder: (context) {
                                          return PiDrugCreateEditDialog(
                                            piDrug: PiDrug(
                                              id: '',
                                              doc_id: context
                                                  .read<PxAuth>()
                                                  .doc_id,
                                              name_en:
                                                  containsArabic(
                                                    searchController.text,
                                                  )
                                                  ? ''
                                                  : searchController.text,
                                              name_ar:
                                                  containsArabic(
                                                    searchController.text,
                                                  )
                                                  ? searchController.text
                                                  : '',
                                              default_doses: [],
                                            ),
                                          );
                                        },
                                      );
                                      if (_piDrug == null) {
                                        return;
                                      }
                                      if (context.mounted) {
                                        await shellFunction(
                                          context,
                                          toExecute: () async {
                                            await d.createItem(_piDrug);
                                          },
                                        );
                                      }
                                    },
                                    child: const Icon(
                                      Icons.add,
                                      size: 16,
                                    ),
                                  ),
                                ),
                                onChanged: (value) {
                                  d.searchForItems(value);
                                },
                              ),
                            ),
                            //# Clear, Presets & Save Buttons
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: MorphingBtn(
                                bgColor: Colors.red.shade200,
                                onPressed: () {
                                  d.clearSearch();
                                },
                                text: context.loc.clearSearch,
                                icon: const Icon(Icons.clear_all),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: MorphingBtn(
                                bgColor: Colors.teal.shade200,

                                onPressed: () {
                                  if (context.isMobile) {
                                    showModalBottomSheet(
                                      transitionAnimationController:
                                          _bottomSheetController,
                                      context: context,
                                      showDragHandle: true,
                                      enableDrag: true,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.directional(
                                              topEnd: Radius.circular(12),
                                              topStart: Radius.circular(12),
                                            ),
                                      ),
                                      builder: (context) {
                                        return Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadiusDirectional.only(
                                                  topEnd: Radius.circular(12),
                                                  topStart: Radius.circular(12),
                                                ),
                                            color: Colors.blue.shade50,
                                          ),
                                          constraints:
                                              BoxConstraints.tightForFinite(
                                                height:
                                                    MediaQuery.heightOf(
                                                      context,
                                                    ) /
                                                    2,
                                              ),
                                          child: ValueListenableBuilder(
                                            valueListenable: _visitDrugsState,
                                            builder: (context, _, _) {
                                              return Column(
                                                children: [
                                                  // presets header
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          8.0,
                                                        ),
                                                    child: ListTile(
                                                      leading: SmBtn(),
                                                      trailing: IconButton(
                                                        onPressed: () {
                                                          _setPiDrugsFromPreset(
                                                            {},
                                                          );
                                                          _setPiDrugsFromPreset(
                                                            _visit_doses,
                                                          );
                                                        },
                                                        icon: const Icon(
                                                          Icons.recycling,
                                                        ),
                                                      ),
                                                      title: Text(
                                                        context.loc.presets,
                                                        textAlign:
                                                            TextAlign.start,
                                                      ),
                                                      subtitle: const Divider(),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: ListView(
                                                      children: [
                                                        //rest of presets
                                                        ..._drugPresets.map((
                                                          preset,
                                                        ) {
                                                          final _index =
                                                              _drugPresets
                                                                  .indexOf(
                                                                    preset,
                                                                  );
                                                          final _isPresetSelected =
                                                              _visitDrugsState
                                                                  .value
                                                                  .isMapDeeplyEqualTo(
                                                                    preset
                                                                        .getDrugPreset,
                                                                  );

                                                          return Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  4.0,
                                                                ),
                                                            child: Card.outlined(
                                                              color:
                                                                  _isPresetSelected
                                                                  ? Colors
                                                                        .blue
                                                                        .shade200
                                                                  : null,
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          4.0,
                                                                      horizontal:
                                                                          8.0,
                                                                    ),
                                                                child: ListTile(
                                                                  onTap: () {
                                                                    if (_isPresetSelected) {
                                                                      _setPiDrugsFromPreset(
                                                                        {},
                                                                      );
                                                                    } else {
                                                                      _setPiDrugsFromPreset(
                                                                        preset
                                                                            .getDrugPreset,
                                                                      );
                                                                    }
                                                                  },
                                                                  leading: SmBtn(
                                                                    width: 30,
                                                                    height: 30,
                                                                    child: Text(
                                                                      '${_index + 1}',
                                                                    ),
                                                                  ),
                                                                  trailing: IconButton(
                                                                    onPressed: () async {
                                                                      final _toDeletePreset = await showDialog<bool?>(
                                                                        context:
                                                                            context,
                                                                        builder:
                                                                            (
                                                                              context,
                                                                            ) {
                                                                              return PromptDialog(
                                                                                message: context.loc.deletePresetPrompt,
                                                                              );
                                                                            },
                                                                      );
                                                                      if (_toDeletePreset ==
                                                                              null ||
                                                                          _toDeletePreset ==
                                                                              false) {
                                                                        return;
                                                                      }
                                                                      if (context
                                                                          .mounted) {
                                                                        await shellFunction(
                                                                          context,
                                                                          toExecute: () async {
                                                                            await p.deletePreset(
                                                                              preset.id,
                                                                            );
                                                                          },
                                                                        );
                                                                      }
                                                                    },
                                                                    icon: const Icon(
                                                                      Icons
                                                                          .delete,
                                                                      color: Colors
                                                                          .red,
                                                                    ),
                                                                  ),
                                                                  title: Padding(
                                                                    padding:
                                                                        const EdgeInsets.all(
                                                                          8.0,
                                                                        ),
                                                                    child: Text(
                                                                      preset
                                                                          .title,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                      ],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          8.0,
                                                        ),
                                                    child: ElevatedButton.icon(
                                                      onPressed: () async {
                                                        final _preset =
                                                            await showDialog<
                                                              Preset?
                                                            >(
                                                              context: context,
                                                              builder: (context) {
                                                                return DrugPresetCreateEditDialog(
                                                                  type:
                                                                      PresetType
                                                                          .drug,
                                                                  selectedDrugs:
                                                                      _visitDrugsState
                                                                          .value,
                                                                );
                                                              },
                                                            );

                                                        if (_preset == null) {
                                                          return;
                                                        }

                                                        if (context.mounted) {
                                                          await shellFunction(
                                                            context,
                                                            toExecute: () async {
                                                              await p
                                                                  .createNewPreset(
                                                                    _preset,
                                                                  );
                                                            },
                                                          );
                                                        }
                                                      },
                                                      label: Text(
                                                        context.loc.newPreset,
                                                      ),
                                                      icon: const Icon(
                                                        Icons.save,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        );
                                      },
                                    );
                                  } else {
                                    _toogleIsPresetsVisible();
                                  }
                                },
                                text: context.loc.presets,
                                icon: const Icon(Icons.list_alt_rounded),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: ValueListenableBuilder(
                                valueListenable: _visitDrugsState,
                                builder: (context, _, child) {
                                  final _isStateSaved = _visitDrugsState.value
                                      .isMapDeeplyEqualTo(_visit_doses);
                                  return MorphingBtn(
                                    bgColor: Colors.green.shade200,

                                    onPressed: () async {
                                      await shellFunction(
                                        context,
                                        toExecute: () async {
                                          await v.setDrugsForVisit(
                                            drugs_ids: _visitDrugsState
                                                .value
                                                .keys
                                                .toList(),
                                            drug_data: _visitDrugsState.value,
                                          );
                                        },
                                      );
                                    },
                                    text: context.loc.save,
                                    icon: _isStateSaved
                                        ? const Icon(Icons.save)
                                        : AnimatedBuilder(
                                            animation: _colorAnimation,
                                            builder: (context, child) {
                                              return Icon(
                                                Icons.save,
                                                color: _colorAnimation.value,
                                              );
                                            },
                                          ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Divider(),
                  ValueListenableBuilder(
                    valueListenable: _isPresetsVisible,
                    builder: (context, _, _) {
                      return ValueListenableBuilder(
                        valueListenable: _visitDrugsState,
                        builder: (context, _, _) {
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                spacing: 8,
                                children: [
                                  //# drug Controls
                                  Expanded(
                                    flex: 3,
                                    child: ListView.builder(
                                      itemCount: _doctor_drugs.length,
                                      itemBuilder: (context, index) {
                                        final _piDrug = _doctor_drugs[index];
                                        final _isSelectedDrug = _visitDrugsState
                                            .value
                                            .keys
                                            .contains(_piDrug.id);
                                        return Card.outlined(
                                          elevation: _isSelectedDrug ? 0 : 6,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: CheckboxListTile(
                                              title: Padding(
                                                padding: const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: Row(
                                                  spacing: 8,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    SmBtn(
                                                      child: Text(
                                                        '${index + 1}',
                                                      ),
                                                    ),
                                                    Text(
                                                      l.isEnglish
                                                          ? _piDrug.name_en
                                                          : _piDrug.name_ar,
                                                    ),
                                                    IconButton(
                                                      tooltip: context
                                                          .loc
                                                          .editDrugInfo,
                                                      onPressed: () async {
                                                        final _update =
                                                            await showDialog<
                                                              PiDrug?
                                                            >(
                                                              context: context,
                                                              builder: (context) {
                                                                return PiDrugCreateEditDialog(
                                                                  piDrug:
                                                                      _piDrug,
                                                                );
                                                              },
                                                            );
                                                        if (_update == null) {
                                                          return;
                                                        }
                                                        if (context.mounted) {
                                                          await shellFunction(
                                                            context,
                                                            toExecute: () async {
                                                              await d
                                                                  .updateItem(
                                                                    _piDrug.id,
                                                                    _update,
                                                                  );
                                                            },
                                                          );
                                                        }
                                                      },
                                                      icon: const Icon(
                                                        Icons.edit,
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              subtitle: Wrap(
                                                spacing: 4,
                                                runSpacing: 4,
                                                children: [
                                                  if (!context.isMobile)
                                                    const SizedBox(width: 50),
                                                  ..._piDrug.default_doses.map((
                                                    dose,
                                                  ) {
                                                    final _isSelectedDose =
                                                        _visitDrugsState
                                                            .value[_piDrug
                                                            .id] ==
                                                        dose;

                                                    return FilterChip.elevated(
                                                      label: Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              4.0,
                                                            ),
                                                        child: Text(dose),
                                                      ),
                                                      selected: _isSelectedDose,
                                                      selectedColor:
                                                          Colors.blue.shade50,
                                                      onSelected: (val) {
                                                        _setOrTogglePiDrugDose(
                                                          _piDrug.id,
                                                          dose,
                                                        );
                                                      },
                                                    );
                                                  }),
                                                ],
                                              ),
                                              selected: _isSelectedDrug,
                                              selectedTileColor:
                                                  Colors.amber.shade50,
                                              value: _isSelectedDrug,
                                              onChanged: (val) {
                                                if (!_isSelectedDrug) {
                                                  _addPiDrug(_piDrug.id);
                                                } else {
                                                  _removePiDrug(_piDrug.id);
                                                }
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  if (_isPresetsVisible.value == true) ...[
                                    if (context.isMobile)
                                      ...[]
                                    else ...[
                                      const VerticalDivider(),
                                      //# preset Controls
                                      Expanded(
                                        flex: 1,
                                        child: Card.outlined(
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: ListTile(
                                                  leading: SmBtn(),
                                                  trailing: IconButton(
                                                    onPressed: () {
                                                      _setPiDrugsFromPreset({});
                                                      _setPiDrugsFromPreset(
                                                        _visit_doses,
                                                      );
                                                    },
                                                    icon: const Icon(
                                                      Icons.recycling,
                                                    ),
                                                  ),
                                                  title: Text(
                                                    context.loc.presets,
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  subtitle: const Divider(),
                                                ),
                                              ),
                                              Expanded(
                                                child: ValueListenableBuilder(
                                                  valueListenable:
                                                      _visitDrugsState,
                                                  builder: (context, _, _) {
                                                    return ListView(
                                                      children: [
                                                        ..._drugPresets.map((
                                                          preset,
                                                        ) {
                                                          final index =
                                                              _drugPresets
                                                                  .indexOf(
                                                                    preset,
                                                                  );

                                                          final _isPresetSelected =
                                                              _visitDrugsState
                                                                  .value
                                                                  .isMapDeeplyEqualTo(
                                                                    preset
                                                                        .getDrugPreset,
                                                                  );

                                                          return Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  4.0,
                                                                ),
                                                            child: Card.outlined(
                                                              color:
                                                                  _isPresetSelected
                                                                  ? Colors
                                                                        .blue
                                                                        .shade200
                                                                  : null,
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          4.0,
                                                                      horizontal:
                                                                          8.0,
                                                                    ),
                                                                child: ListTile(
                                                                  onTap: () {
                                                                    if (_isPresetSelected) {
                                                                      _setPiDrugsFromPreset(
                                                                        {},
                                                                      );
                                                                      _setPiDrugsFromPreset(
                                                                        _visit_doses,
                                                                      );
                                                                    } else {
                                                                      _setPiDrugsFromPreset(
                                                                        preset.preset
                                                                            as Map<
                                                                              String,
                                                                              String
                                                                            >,
                                                                      );
                                                                    }
                                                                  },
                                                                  leading: SmBtn(
                                                                    width: 30,
                                                                    height: 30,
                                                                    child: Text(
                                                                      '${index + 1}',
                                                                    ),
                                                                  ),
                                                                  trailing: IconButton(
                                                                    onPressed: () async {
                                                                      final _toDeletePreset = await showDialog<bool?>(
                                                                        context:
                                                                            context,
                                                                        builder:
                                                                            (
                                                                              context,
                                                                            ) {
                                                                              return PromptDialog(
                                                                                message: context.loc.deletePresetPrompt,
                                                                              );
                                                                            },
                                                                      );
                                                                      if (_toDeletePreset ==
                                                                              null ||
                                                                          _toDeletePreset ==
                                                                              false) {
                                                                        return;
                                                                      }
                                                                      if (context
                                                                          .mounted) {
                                                                        await shellFunction(
                                                                          context,
                                                                          toExecute: () async {
                                                                            await p.deletePreset(
                                                                              preset.id,
                                                                            );
                                                                          },
                                                                        );
                                                                      }
                                                                    },
                                                                    icon: const Icon(
                                                                      Icons
                                                                          .delete,
                                                                      color: Colors
                                                                          .red,
                                                                    ),
                                                                  ),
                                                                  title: Padding(
                                                                    padding:
                                                                        const EdgeInsets.all(
                                                                          8.0,
                                                                        ),
                                                                    child: Text(
                                                                      preset
                                                                          .title,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                      ],
                                                    );
                                                  },
                                                ),
                                              ),
                                              const Divider(),
                                              Padding(
                                                padding: const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: ElevatedButton.icon(
                                                  onPressed: () async {
                                                    final _preset =
                                                        await showDialog<
                                                          Preset?
                                                        >(
                                                          context: context,
                                                          builder: (context) {
                                                            return DrugPresetCreateEditDialog(
                                                              type: PresetType
                                                                  .drug,
                                                              selectedDrugs: {
                                                                ..._visitDrugsState
                                                                    .value,
                                                              },
                                                            );
                                                          },
                                                        );

                                                    if (_preset == null) {
                                                      return;
                                                    }

                                                    if (context.mounted) {
                                                      await shellFunction(
                                                        context,
                                                        toExecute: () async {
                                                          await p
                                                              .createNewPreset(
                                                                _preset,
                                                              );
                                                        },
                                                      );
                                                    }
                                                  },
                                                  label: Text(
                                                    context.loc.newPreset,
                                                  ),
                                                  icon: const Icon(Icons.save),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
