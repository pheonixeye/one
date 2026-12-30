import 'package:flutter/material.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/functions/first_where_or_null.dart';
import 'package:one/functions/shell_function.dart';
import 'package:one/models/app_constants/app_permission.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/contracts_page/widgets/contract_view_edit_card.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/contracts_page/widgets/create_edit_contract_dialog.dart';
import 'package:one/providers/px_app_constants.dart';
import 'package:one/providers/px_auth.dart';
import 'package:one/providers/px_doctor.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/providers/px_patient_contracts.dart';
import 'package:one/widgets/central_error.dart';
import 'package:one/widgets/central_loading.dart';
import 'package:one/widgets/not_permitted_dialog.dart';
import 'package:one/widgets/not_permitted_template_page.dart';
import 'package:one/widgets/sm_btn.dart';
import 'package:provider/provider.dart';

class ContractsPage extends StatelessWidget {
  const ContractsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer5<
      PxAppConstants,
      PxDoctor,
      PxPatientContracts,
      PxLocale,
      PxAuth
    >(
      builder: (context, a, d, c, l, auth, _) {
        if (a.constants == null ||
            d.allDoctors == null ||
            c.result == null) {
          return const CentralLoading();
        }

        //@permission
        final _perm = auth.isActionPermitted(
          PermissionEnum.User_Contracts_Read,
        );
        if (!_perm.isAllowed) {
          return NotPermittedTemplatePage(title: context.loc.contracts);
        }

        final isSuperAdmin = auth.isLoggedInUserSuperAdmin();
        final result = c.result;

        Widget bodyContent;
        if (result is ApiErrorResult<List<PatientContract>>) {
          bodyContent = CentralError(
            code: result.errorCode,
            toExecute: c.retry,
          );
        } else {
          final contracts = c.visibleContracts(
            isSuperAdmin: isSuperAdmin,
            userDocId: auth.doc_id,
            selectedDoctorId: c.selectedDoctorId,
          );

          if (contracts.isEmpty) {
            bodyContent = Center(
              child: Card.outlined(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(context.loc.noContractsFound),
                ),
              ),
            );
          } else {
            bodyContent = ListView.builder(
              itemCount: contracts.length,
              itemBuilder: (context, index) {
                final item = contracts[index];
                final _doctor = d.allDoctors?.firstWhereOrNull(
                  (e) => e.id == item.doc_id,
                );
                return ContractViewEditCard(
                  doctor: _doctor,
                  contract: item,
                  index: index,
                );
              },
            );
          }
        }

        return Scaffold(
          floatingActionButton: SmBtn(
            onPressed: () async {
              //@permission
              final _perm = auth.isActionPermitted(
                PermissionEnum.User_Contracts_Add,
              );
              if (!_perm.isAllowed) {
                await showDialog(
                  context: context,
                  builder: (context) {
                    return NotPermittedDialog(permission: _perm.permission);
                  },
                );
                return;
              }
              final _contract = await showDialog<PatientContract?>(
                context: context,
                builder: (context) {
                  return const CreateEditContractDialog();
                },
              );
              if (_contract == null) {
                return;
              }
              if (context.mounted) {
                await shellFunction(
                  context,
                  toExecute: () async {
                    await c.addNewContract(_contract);
                  },
                );
              }
            },
            child: const Icon(Icons.add),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  title: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 8,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(context.loc.contracts),
                        if (isSuperAdmin) ...[
                          const Spacer(),
                          const IconButton(
                            onPressed: null,
                            icon: Icon(Icons.filter_alt),
                          ),
                          Expanded(
                            child: DropdownButtonFormField<String?>(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(),
                              ),
                              initialValue: c.selectedDoctorId,
                              isExpanded: true,
                              alignment: Alignment.center,
                              items: [
                                DropdownMenuItem(
                                  value: null,
                                  alignment: Alignment.center,
                                  child: Text(
                                    context.loc.allContracts,
                                  ),
                                ),
                                if (d.allDoctors != null)
                                  ...d.allDoctors!.map((e) {
                                    return DropdownMenuItem(
                                      value: e.id,
                                      alignment: Alignment.center,
                                      child: Text(
                                        l.isEnglish ? e.name_en : e.name_ar,
                                      ),
                                    );
                                  }),
                              ],
                              onChanged: (val) {
                                c.filterContracts(doc_id: val);
                              },
                            ),
                          ),
                          const Spacer(),
                        ],
                      ],
                    ),
                  ),
                  subtitle: const Divider(),
                ),
              ),
              Expanded(child: bodyContent),
            ],
          ),
        );
      },
    );
  }
}
