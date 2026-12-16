import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/models/bookkeeping/bookkeeping_direction.dart';
import 'package:one/models/bookkeeping/bookkeeping_item.dart';
import 'package:one/providers/px_auth.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/widgets/sm_btn.dart';
import 'package:provider/provider.dart';

class AddBookkeepingEntryDialog extends StatefulWidget {
  const AddBookkeepingEntryDialog({super.key});

  @override
  State<AddBookkeepingEntryDialog> createState() =>
      _AddBookkeepingEntryDialogState();
}

class _AddBookkeepingEntryDialogState extends State<AddBookkeepingEntryDialog> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController _operationController;

  late final TextEditingController _amountController;

  late final TextEditingController _dueDateController;

  BookkeepingDirection? _type;

  BookkeepingItemStatus? _status;

  DateTime? _dueDate;

  @override
  void initState() {
    super.initState();
    _operationController = TextEditingController();
    _amountController = TextEditingController();
    _dueDateController = TextEditingController();
  }

  @override
  void dispose() {
    _operationController.dispose();
    _amountController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.blue.shade50,
      title: Row(
        children: [
          Expanded(
            child: Text.rich(
              TextSpan(
                text: context.loc.addBookkeepingEntry,
                style: TextStyle(fontWeight: FontWeight.bold),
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
      content: Form(
        key: formKey,
        child: Consumer<PxLocale>(
          builder: (context, l, _) {
            return Column(
              spacing: 8,
              children: [
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(context.loc.operation),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              hintText: context.loc.operationName,
                            ),
                            controller: _operationController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return '${context.loc.enter} ${context.loc.operationName}';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(context.loc.amount),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              hintText: context.loc.amountInPounds,
                            ),
                            controller: _amountController,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return '${context.loc.enter} ${context.loc.amountInPounds}';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(context.loc.bkType),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButtonFormField<BookkeepingDirection>(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                hintText: context.loc.bkType,
                              ),
                              isExpanded: true,
                              initialValue: _type,
                              alignment: Alignment.center,
                              items: [
                                ...BookkeepingDirection.values.map((e) {
                                  return DropdownMenuItem(
                                    alignment: Alignment.center,
                                    value: e,
                                    enabled: e != BookkeepingDirection.NONE,
                                    child: Text(l.isEnglish ? e.en : e.ar),
                                  );
                                }),
                              ],
                              validator: (value) {
                                if (value == null) {
                                  return '${context.loc.enter} ${context.loc.bkType}';
                                }
                                return null;
                              },
                              onChanged: (value) {
                                setState(() {
                                  _type = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(context.loc.bkStatus),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: DropdownButtonHideUnderline(
                            child: DropdownButtonFormField<BookkeepingItemStatus>(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                hintText: context.loc.bkStatus,
                              ),
                              isExpanded: true,
                              initialValue: _status,
                              alignment: Alignment.center,
                              items: [
                                ...BookkeepingItemStatus.values.map((e) {
                                  return DropdownMenuItem(
                                    alignment: Alignment.center,
                                    value: e,
                                    enabled:
                                        e !=
                                        BookkeepingItemStatus.not_specified,
                                    child: Text(l.isEnglish ? e.en : e.ar),
                                  );
                                }),
                              ],
                              validator: (value) {
                                if (value == null) {
                                  return '${context.loc.enter} ${context.loc.bkStatus}';
                                }
                                return null;
                              },
                              onChanged: (value) {
                                setState(() {
                                  _status = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(context.loc.dueDate),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabled: false,
                              hintText: context.loc.dueDate,
                            ),
                            controller: _dueDateController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return '${context.loc.enter} ${context.loc.dueDate}';
                              }
                              return null;
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: SmBtn(
                            onPressed: () async {
                              final _value = await showDatePicker(
                                context: context,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().copyWith(
                                  year: DateTime.now().year + 1,
                                ),
                              );
                              if (_value == null) {
                                return;
                              }
                              setState(() {
                                _dueDate = _value;
                                _dueDateController.text = DateFormat(
                                  'dd-MM-yyyy',
                                  l.lang,
                                ).format(_dueDate!);
                              });
                            },
                            child: const Icon(Icons.calendar_month),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: const EdgeInsets.all(8),
      actions: [
        ElevatedButton.icon(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              final _amount = switch (_type) {
                null => 0,
                BookkeepingDirection.IN => double.parse(
                  _amountController.text.isEmpty ? '0' : _amountController.text,
                ),
                BookkeepingDirection.OUT => -double.parse(
                  _amountController.text.isEmpty ? '0' : _amountController.text,
                ),
                BookkeepingDirection.NONE => 0,
              };
              final _bkDto = BookkeepingItem(
                id: '',
                item_name: _operationController.text,
                item_id: '',
                collection_id: '',
                added_by: '${context.read<PxAuth>().user?.name}',
                updated_by: '',
                amount: _amount.toDouble(),
                type: _type ?? BookkeepingDirection.NONE,
                update_reason: _operationController.text,
                auto_add: false,
                created: DateTime.now(),
                visit_id: '',
                contract_id: '',
                visit_date: null,
                visit_data_id: '',
                patient_id: '',
                procedure_id: '',
                supply_movement_id: '',
                status: _status ?? BookkeepingItemStatus.not_specified,
                due_date: _dueDate,
              );
              Navigator.pop(context, _bkDto);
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
