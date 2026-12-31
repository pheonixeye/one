import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:one/core/api/_api_result.dart';
import 'package:one/extensions/clinic_schedule_shift_ext.dart';
import 'package:one/extensions/is_mobile_context.dart';
import 'package:one/extensions/loc_ext.dart';
import 'package:one/extensions/number_translator.dart';
import 'package:one/extensions/visit_ext.dart';
import 'package:one/functions/download_image.dart';
import 'package:one/functions/shell_function.dart';
import 'package:one/models/clinic/clinic.dart';
import 'package:one/models/clinic/schedule_shift.dart';
import 'package:one/models/contracts/patient_contract.dart';
import 'package:one/models/patient.dart';
import 'package:one/models/weekdays.dart';
import 'package:one/pages/loading_page/pages/lang_page/pages/shell_page/pages/app_page/pages/today_visits_page/widgets/scan_patient_qr_dialog.dart';
import 'package:one/providers/px_locale.dart';
import 'package:one/providers/px_patient_portal.dart';
import 'package:one/widgets/sm_btn.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

const Map<int, Icon> _stepIcons = {
  0: Icon(
    Icons.person_add,
    size: 12,
  ),
  1: Icon(
    Icons.info,
    size: 12,
  ),
  2: Icon(
    Icons.calendar_month,
    size: 12,
  ),
  3: Icon(
    Icons.check,
    size: 12,
  ),
  4: Icon(
    Icons.done_all,
    size: 12,
  ),
};

class PortalBookView extends StatefulWidget {
  const PortalBookView({super.key});

  @override
  State<PortalBookView> createState() => _PortalBookViewState();
}

class _PortalBookViewState extends State<PortalBookView> {
  late final _patientInfoFormKey = GlobalKey<FormState>();
  late final ScrollController _controller;

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  late final ScreenshotController _screenshotController;

  int _step = 0;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _screenshotController = ScreenshotController();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<PxPatientPortal, PxLocale>(
      builder: (context, p, l, _) {
        return Column(
          children: [
            Expanded(
              child: Stepper(
                elevation: 6,
                controlsBuilder: (context, details) {
                  return const SizedBox();
                },
                controller: _controller,
                type: context.isMobile
                    ? StepperType.vertical
                    : StepperType.horizontal,
                currentStep: _step,
                onStepTapped: (value) {
                  setState(() {
                    _step = value;
                  });
                },
                stepIconBuilder: (stepIndex, stepState) {
                  return _stepIcons[stepIndex];
                },
                steps: [
                  Step(
                    isActive: _step == 0,
                    title: Text.rich(
                      TextSpan(
                        text: context.loc.enterPatientDetails,
                        children: [
                          if (p.patient != null) ...[
                            TextSpan(text: ' - '),
                            WidgetSpan(
                              child: const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    content: Form(
                      key: _patientInfoFormKey,
                      child: Card.outlined(
                        elevation: 6,
                        child: Column(
                          spacing: 4,
                          children: [
                            ListTile(
                              title: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(context.loc.name),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: 'رباعي بالعربي',
                                  ),
                                  controller: _nameController,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return context.loc.enterPatientName;
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ),
                            ListTile(
                              title: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(context.loc.mobileNumber),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextFormField(
                                  controller: _phoneController,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: '01##-####-###',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return context.loc.enterPatientPhone;
                                    }
                                    if (value.length != 11) {
                                      return context.loc.enterValidPatientPhone;
                                    }
                                    return null;
                                  },
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  keyboardType: TextInputType.phone,
                                  maxLength: 11,
                                ),
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 4,
                              children: [
                                SmBtn(
                                  onPressed: () async {
                                    final _patient_id =
                                        await showDialog<String?>(
                                          context: context,
                                          builder: (context) {
                                            return ScanPatientQrDialog();
                                          },
                                        );
                                    if (_patient_id == null) {
                                      return;
                                    }
                                    //todo: get patient data
                                    if (context.mounted) {
                                      await shellFunction(
                                        context,
                                        toExecute: () async {
                                          await p.fetchPatientById(_patient_id);
                                          if (context.mounted) {
                                            final _patient =
                                                (p.patient
                                                        as ApiDataResult<
                                                          Patient
                                                        >)
                                                    .data;
                                            setState(() {
                                              _nameController.text =
                                                  _patient.name;
                                              _phoneController.text =
                                                  _patient.phone;
                                              _step = 1;
                                            });
                                          }
                                        },
                                        duration: const Duration(
                                          milliseconds: 260,
                                        ),
                                      );
                                    }
                                  },
                                  child: const Icon(Icons.qr_code_2),
                                ),
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    if (_patientInfoFormKey.currentState!
                                        .validate()) {
                                      if (context.mounted) {
                                        await shellFunction(
                                          context,
                                          toExecute: () async {
                                            final _patient = Patient(
                                              id: '',
                                              name: _nameController.text,
                                              phone: _phoneController.text,
                                              dob: '',
                                              email: '',
                                            );
                                            await p.addNewPatient(_patient);
                                            setState(() {
                                              _step = 1;
                                            });
                                          },
                                          duration: const Duration(
                                            milliseconds: 260,
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  label: Text(context.loc.next),
                                  icon: const Icon(Icons.arrow_forward),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Step(
                    isActive: _step == 1,
                    title: Text.rich(
                      TextSpan(
                        text: context.loc.pickClinic,
                        children: [
                          if (p.selectedClinic != null) ...[
                            TextSpan(text: ' - '),
                            TextSpan(
                              text:
                                  '(${l.isEnglish ? p.selectedClinic?.name_en : p.selectedClinic?.name_ar})',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    content: Card.outlined(
                      elevation: 6,
                      child: Builder(
                        builder: (context) {
                          while (p.oneDoctorClinics == null) {
                            return const SizedBox(
                              height: 8,
                              child: LinearProgressIndicator(),
                            );
                          }
                          final _clinics =
                              (p.oneDoctorClinics
                                      as ApiDataResult<List<Clinic>>)
                                  .data;
                          return RadioGroup<Clinic>(
                            groupValue: p.selectedClinic,
                            onChanged: (value) async {
                              p.selectClinic(value);
                              if (p.selectedClinic != null) {
                                setState(() {
                                  _step = 2;
                                });
                              }
                            },
                            child: Column(
                              spacing: 4,
                              children: [
                                ..._clinics.map((clinic) {
                                  return RadioListTile(
                                    selected: p.selectedClinic == clinic,
                                    titleAlignment: ListTileTitleAlignment.top,
                                    selectedTileColor: Colors.amber.shade400,
                                    title: Text.rich(
                                      TextSpan(
                                        text: l.isEnglish
                                            ? clinic.name_en
                                            : clinic.name_ar,
                                      ),
                                    ),
                                    subtitle: const Divider(),
                                    value: clinic,
                                  );
                                }),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Step(
                    isActive: _step == 2 && p.selectedClinic != null,
                    title: Text.rich(
                      TextSpan(
                        text: context.loc.pickVisitDate,
                        children: [
                          if (p.splitMarker != null) ...[
                            TextSpan(text: ' '),
                            TextSpan(
                              text: '(',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '${p.splitMarker?.$1} / ${p.splitMarker?.$2} / ${p.splitMarker?.$4}'
                                      .toArabicNumber(context),
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: ' - ',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: l.isEnglish
                                  ? Weekdays.getWeekday(
                                      p.splitMarker?.$3 ?? 0,
                                    ).en
                                  : Weekdays.getWeekday(
                                      p.splitMarker?.$3 ?? 0,
                                    ).ar,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: ')',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    content: Card.outlined(
                      elevation: 6,
                      child: Column(
                        spacing: 4,
                        children: [
                          if (p.selectedClinic != null)
                            SizedBox(
                              height:
                                  (p.clinicAvailableDates != null &&
                                      p.clinicAvailableDates!.isEmpty)
                                  ? 0
                                  : 80,
                              child: ListView.builder(
                                itemCount: p.clinicAvailableDates?.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  final _date = p.clinicAvailableDates![index];
                                  final _weekday = Weekdays.getWeekday(
                                    _date!.weekday,
                                  );
                                  final _itemValue =
                                      '${_date.day}-${_date.month}-${_weekday.id}-${_date.year}';
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: FilterChip.elevated(
                                      selectedColor: Colors.amber.shade400,
                                      showCheckmark: false,
                                      label: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 4,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            '${_date.day} / ${_date.month}'
                                                .toArabicNumber(context),
                                            textAlign: TextAlign.center,
                                          ),
                                          Text(
                                            l.isEnglish
                                                ? _weekday.en
                                                : _weekday.ar,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                      selected:
                                          p.selectedScheduleUiMarker ==
                                          _itemValue,
                                      onSelected: (value) async {
                                        p.setSelectedScheduleUiMarker(
                                          _itemValue,
                                        );
                                        final _sch = p
                                            .selectedClinic
                                            ?.clinic_schedule
                                            .firstWhere(
                                              (e) => e.intday == _date.weekday,
                                            );
                                        p.selectClinicSchedule(_sch);
                                        await p.fetchOneMonthOneClinicVisits(
                                          month: _date.month,
                                          year: _date.year,
                                          clinic_id: '${p.selectedClinic?.id}',
                                        );
                                        p.selectScheduleShift(null);
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          if (p.clinicAvailableDates != null &&
                              p.clinicAvailableDates!.isEmpty)
                            SizedBox(
                              height: 50,
                              child: Center(
                                child: Text(context.loc.noAvailableDates),
                              ),
                            ),
                          if (p.selectedSchedule != null) ...[
                            ListTile(
                              title: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  context.loc.pickClinicScheduleShift,
                                ),
                              ),
                              subtitle: RadioGroup<ScheduleShift>(
                                groupValue: p.selectedShift,
                                onChanged: (value) async {
                                  p.selectScheduleShift(value);
                                  //find patient entry number
                                  await p.calculatePatientEntryNumber();
                                },
                                child: Column(
                                  children: [
                                    ...p.selectedSchedule!.shifts.map((shift) {
                                      return RadioListTile(
                                        titleAlignment:
                                            ListTileTitleAlignment.top,
                                        selected: p.selectedShift == shift,
                                        selectedTileColor:
                                            Colors.amber.shade400,
                                        title: Text.rich(
                                          TextSpan(
                                            text: shift.formattedFromTo(
                                              context,
                                            ),
                                            children: [
                                              TextSpan(text: '\n'),
                                              TextSpan(
                                                text: context.loc.entryNumber,
                                              ),
                                              TextSpan(text: ' : '),
                                              if (p.patientEntryNumber == null)
                                                WidgetSpan(
                                                  child:
                                                      CupertinoActivityIndicator(
                                                        radius: 8,
                                                      ),
                                                )
                                              else
                                                TextSpan(
                                                  text:
                                                      '(${p.patientEntryNumber})'
                                                          .toArabicNumber(
                                                            context,
                                                          ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        value: shift,
                                      );
                                    }),
                                    if (p.selectedShift != null)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          context.loc.entryNumberMessage,
                                          style: TextStyle(fontSize: 12),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            if (p.selectedShift != null)
                              const _PortalContractPicker(),
                            if (p.bookingDataIsComplete)
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    await shellFunction(
                                      context,
                                      toExecute: () async {
                                        await p.formulateVisit();
                                      },
                                      duration: const Duration(
                                        milliseconds: 260,
                                      ),
                                    );
                                    if (p.formulatedVisit != null) {
                                      if (context.mounted) {
                                        await shellFunction(
                                          context,
                                          toExecute: () async {
                                            await p.bookNewVisit(
                                              p.formulatedVisit!,
                                              l.isEnglish,
                                            );
                                          },
                                          duration: const Duration(
                                            milliseconds: 260,
                                          ),
                                        );
                                        setState(() {
                                          _step = 3;
                                        });
                                      }
                                    }
                                  },
                                  label: Text(context.loc.confirm),
                                  icon: const Icon(Icons.check),
                                ),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  Step(
                    isActive: _step == 3,
                    title: Text(context.loc.bookingDetails),
                    content: Card.outlined(
                      elevation: 6,
                      child: p.bookedVisit == null
                          ? Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(context.loc.noBookingYet),
                                ],
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                //outer most column with save button
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 4,
                                children: [
                                  //inner column with details and screenshot
                                  Screenshot(
                                    controller: _screenshotController,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        spacing: 4,
                                        children: [
                                          Row(
                                            spacing: 8,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  children: [
                                                    ListTile(
                                                      titleAlignment:
                                                          ListTileTitleAlignment
                                                              .top,
                                                      leading: const SmBtn(),
                                                      title: Text.rich(
                                                        TextSpan(
                                                          text:
                                                              '${context.loc.clinic} : ',
                                                        ),
                                                      ),
                                                      subtitle: Row(
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              l.isEnglish
                                                                  ? p
                                                                        .bookedVisitData
                                                                        .clinic
                                                                        .name_en
                                                                  : p
                                                                        .bookedVisitData
                                                                        .clinic
                                                                        .name_ar,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    ListTile(
                                                      titleAlignment:
                                                          ListTileTitleAlignment
                                                              .top,
                                                      leading: const SmBtn(),
                                                      title: Text.rich(
                                                        TextSpan(
                                                          text:
                                                              '${context.loc.doctor} : ',
                                                        ),
                                                      ),
                                                      subtitle: Row(
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              l.isEnglish
                                                                  ? p
                                                                        .bookedVisitData
                                                                        .doctor
                                                                        .name_en
                                                                  : p
                                                                        .bookedVisitData
                                                                        .doctor
                                                                        .name_ar,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    ListTile(
                                                      titleAlignment:
                                                          ListTileTitleAlignment
                                                              .top,
                                                      leading: const SmBtn(),
                                                      title: Text.rich(
                                                        TextSpan(
                                                          text:
                                                              '${context.loc.date} : ',
                                                        ),
                                                      ),
                                                      subtitle: Row(
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              DateFormat(
                                                                'dd-MM-yyyy',
                                                                l.lang,
                                                              ).format(
                                                                p
                                                                    .bookedVisitData
                                                                    .visit_date,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                child: QrImageView(
                                                  data: p.bookedVisitData.id,
                                                ),
                                              ),
                                            ],
                                          ),

                                          ListTile(
                                            titleAlignment:
                                                ListTileTitleAlignment.top,
                                            leading: const SmBtn(),
                                            title: Text.rich(
                                              TextSpan(
                                                text:
                                                    '${context.loc.clinicShift} : ',
                                              ),
                                            ),
                                            subtitle: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    p.bookedVisitData
                                                        .formattedShift(
                                                          context,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          ListTile(
                                            titleAlignment:
                                                ListTileTitleAlignment.top,
                                            leading: const SmBtn(),
                                            title: Text.rich(
                                              TextSpan(
                                                text:
                                                    '${context.loc.entryNumber} : ',
                                              ),
                                            ),
                                            subtitle: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    '(${p.bookedVisitData.patient_entry_number})'
                                                        .toArabicNumber(
                                                          context,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          ListTile(
                                            titleAlignment:
                                                ListTileTitleAlignment.top,
                                            leading: const SmBtn(),
                                            title: Text.rich(
                                              TextSpan(
                                                text:
                                                    '${context.loc.contract} : ',
                                              ),
                                            ),
                                            subtitle: Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    l.isEnglish
                                                        ? p
                                                              .bookedVisitData
                                                              .contract
                                                              .name_en
                                                        : p
                                                              .bookedVisitData
                                                              .contract
                                                              .name_ar,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Divider(),
                                  Row(
                                    spacing: 8,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () async {
                                          Uint8List? _png;
                                          await shellFunction(
                                            context,
                                            toExecute: () async {
                                              _png = await _screenshotController
                                                  .capture();
                                            },
                                          );
                                          if (_png == null) {
                                            return;
                                          }
                                          downloadUint8ListAsFile(
                                            _png!,
                                            p.bookedVisitData.id,
                                          );
                                        },
                                        label: Text(context.loc.save),
                                        icon: const Icon(Icons.save),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PortalContractPicker extends StatelessWidget {
  const _PortalContractPicker();

  @override
  Widget build(BuildContext context) {
    return Consumer2<PxPatientPortal, PxLocale>(
      builder: (context, p, l, _) {
        final noContract = PatientContract.notSpecified('');
        final contracts = p.contractsForSelectedClinic;
        return ListTile(
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(context.loc.pickPatientContract),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (p.contracts == null)
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: LinearProgressIndicator(),
                )
              else if (p.contracts is ApiErrorResult)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(child: Text(context.loc.error)),
                      TextButton.icon(
                        onPressed: p.retryFetchContracts,
                        icon: const Icon(Icons.refresh),
                        label: Text(context.loc.retry),
                      ),
                    ],
                  ),
                ),
              RadioGroup<PatientContract>(
                groupValue: p.contract,
                onChanged: (value) {
                  if (value != null) {
                    p.selectContract(value);
                  }
                },
                child: Column(
                  spacing: 0,
                  children: [
                    _portalContractRadioTile(l, p, noContract),
                    ...contracts.map(
                      (e) => _portalContractRadioTile(l, p, e),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _portalContractRadioTile(
    PxLocale l,
    PxPatientPortal p,
    PatientContract contract,
  ) {
    return RadioListTile<PatientContract>(
      value: contract,
      selected: contract == p.contract,
      selectedTileColor: Colors.amber.shade400,
      titleAlignment: ListTileTitleAlignment.top,
      title: Text(l.isEnglish ? contract.name_en : contract.name_ar),
      subtitle: contract.contract_type == ContractType.not_specified
          ? null
          : Text(
              l.isEnglish
                  ? contract.contract_type.name_en
                  : contract.contract_type.name_ar,
            ),
    );
  }
}
