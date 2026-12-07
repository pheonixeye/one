import 'package:flutter/material.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/extensions/profile_setup_item_ext.dart';
import 'package:one/models/doctor_items/pi_drug.dart';
import 'package:one/models/doctor_items/profile_setup_item.dart';
import 'package:one/providers/px_auth.dart';
import 'package:provider/provider.dart';

class PiDrugCreateEditDialog extends StatefulWidget {
  const PiDrugCreateEditDialog({
    super.key,
    required this.piDrug,
  });
  final PiDrug? piDrug;
  @override
  State<PiDrugCreateEditDialog> createState() => _PiDrugCreateEditDialogState();
}

class _PiDrugCreateEditDialogState extends State<PiDrugCreateEditDialog> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController _nameEnController;
  late final TextEditingController _nameArController;

  ///[DRUG]
  // late final TextEditingController _drugDefaultDosesController;
  late final Map<int, TextEditingController> _doseControllers;

  @override
  void initState() {
    super.initState();
    _nameEnController = TextEditingController(
      text: widget.piDrug?.name_en ?? '',
    );
    _nameArController = TextEditingController(
      text: widget.piDrug?.name_ar ?? '',
    );
    if (widget.piDrug != null) {
      if (widget.piDrug!.default_doses.isEmpty) {
        _doseControllers = {};
      } else {
        _doseControllers = {};
        for (var i = 0; i < widget.piDrug!.default_doses.length; i++) {
          _doseControllers[i] = TextEditingController(
            text: widget.piDrug!.default_doses[i],
          );
        }
      }
    }

    ///[DRUGS]
    ///
    // final List<String>? _defaultDoses = widget.piDrug?.default_doses;
    // _drugDefaultDosesController = TextEditingController(
    //   text: _defaultDoses == null ? '' : _defaultDoses.join('-'),
    // );
  }

  @override
  void dispose() {
    _nameEnController.dispose();
    _nameArController.dispose();
    _doseControllers.entries.map((e) => e.value.dispose()).toList();
    // _drugDefaultDosesController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          Expanded(
            child: widget.piDrug == null
                ? Text.rich(
                    TextSpan(
                      text: context.loc.addNewItem,
                      children: [
                        TextSpan(text: '\n'),
                        TextSpan(
                          text:
                              '(${ProfileSetupItem.drugs.pageTitleName(context)})',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  )
                : Text.rich(
                    TextSpan(
                      text: context.loc.updateItem,
                      children: [
                        TextSpan(text: '\n'),
                        TextSpan(
                          text:
                              '(${ProfileSetupItem.drugs.pageTitleName(context)})',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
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
      content: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(context.loc.englishItemName),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'eg: Hibiotic 1 gm Tab, Rowatinex Caps, etc...',
                  ),
                  controller: _nameEnController,
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '${context.loc.enter} ${context.loc.englishItemName}';
                    }
                    return null;
                  },
                ),
              ),
            ),
            ListTile(
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(context.loc.arabicItemName),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'مثال: هايبيوتيك 1 جم اقراص / رواتنكس كبسول',
                  ),
                  controller: _nameArController,
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '${context.loc.enter} ${context.loc.arabicItemName}';
                    }
                    return null;
                  },
                ),
              ),
            ),

            ListTile(
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(context.loc.drugDefaultDoses),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          final _length = _doseControllers.keys.length;
                          _doseControllers[_length] = TextEditingController();
                        });
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  spacing: 4,
                  children: [
                    ..._doseControllers.entries.map((dc) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 4,
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: dc.value,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                hintText:
                                    context.loc.enterDrugDoseAsPerPrescription,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _doseControllers.remove(dc.key);
                              });
                            },
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: const EdgeInsets.all(8),
      actions: [
        ElevatedButton.icon(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              final _itemJson = {
                'id': widget.piDrug?.id ?? '',
                'doc_id': context.read<PxAuth>().doc_id,
                'name_en': _nameEnController.text,
                'name_ar': _nameArController.text,
                'default_doses': [
                  ..._doseControllers.entries.map(
                    (e) => e.value.text.trim(),
                  ),
                ],
              };

              final _piDrug = PiDrug.fromJson(_itemJson);

              Navigator.pop(context, _piDrug);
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
  }
}
