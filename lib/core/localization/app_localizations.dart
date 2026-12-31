import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @homepage.
  ///
  /// In en, this message translates to:
  /// **'HomePage'**
  String get homepage;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong'**
  String get somethingWentWrong;

  /// No description provided for @errorText.
  ///
  /// In en, this message translates to:
  /// **'This Page Seems To Be Moved Or Not Available At The Moment, Kindly Try Again Later.'**
  String get errorText;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @todayVisits.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Visits'**
  String get todayVisits;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get register;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'A Doctor\'s Second Brain and Companion.'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK HealthCare CRM is a Powerful Tool to Manage Your Workday and Keep in Touch With Your Patients.'**
  String get heroSubtitle;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @loginTag.
  ///
  /// In en, this message translates to:
  /// **'Connect with Your Patients, Simplify Your Schedule, and Grow Your Practice.'**
  String get loginTag;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password ?'**
  String get forgotPassword;

  /// No description provided for @notRegisteredYet.
  ///
  /// In en, this message translates to:
  /// **'Not Registered Yet ?'**
  String get notRegisteredYet;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create An Account'**
  String get createAccount;

  /// No description provided for @enterEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter Email Address'**
  String get enterEmailAddress;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get enterPassword;

  /// No description provided for @invalidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Invalid Email Address'**
  String get invalidEmailAddress;

  /// No description provided for @registerTag.
  ///
  /// In en, this message translates to:
  /// **'Join ProKliniK Today and Empower Your Practice with Better Patient Care and Meaningful Growth.'**
  String get registerTag;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get enterConfirmPassword;

  /// No description provided for @speciality.
  ///
  /// In en, this message translates to:
  /// **'Speciality'**
  String get speciality;

  /// No description provided for @selectSpeciality.
  ///
  /// In en, this message translates to:
  /// **'Select Speciality'**
  String get selectSpeciality;

  /// No description provided for @alreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Already Registered ?'**
  String get alreadyRegistered;

  /// No description provided for @passwordsNotMatching.
  ///
  /// In en, this message translates to:
  /// **'Password Not Matching.'**
  String get passwordsNotMatching;

  /// No description provided for @passwordEightLetters.
  ///
  /// In en, this message translates to:
  /// **'Password Length Should Be Longer Than 8 Characters.'**
  String get passwordEightLetters;

  /// No description provided for @allRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'All Rights Reserved @Proklinik Medical Software'**
  String get allRightsReserved;

  /// No description provided for @professionalMessage.
  ///
  /// In en, this message translates to:
  /// **'We look forward to helping you easily manage your healthcare appointments. If you have any feedback on how we can improve, feel free to share it with us. We value your input as we continuously work to enhance our platform.'**
  String get professionalMessage;

  /// No description provided for @verificationEmailSent.
  ///
  /// In en, this message translates to:
  /// **'A Verification Message Was Sent To Your Email Address.'**
  String get verificationEmailSent;

  /// No description provided for @thankyouForRegistering.
  ///
  /// In en, this message translates to:
  /// **'Welcome to ProKliniK! We’re excited to have you on board.'**
  String get thankyouForRegistering;

  /// No description provided for @passwordResetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'A Password Reset Message Was Sent To Your Email Address.'**
  String get passwordResetEmailSent;

  /// No description provided for @englishName.
  ///
  /// In en, this message translates to:
  /// **'English Name'**
  String get englishName;

  /// No description provided for @arabicName.
  ///
  /// In en, this message translates to:
  /// **'Arabic Name'**
  String get arabicName;

  /// No description provided for @enterEnglishName.
  ///
  /// In en, this message translates to:
  /// **'Enter English Name'**
  String get enterEnglishName;

  /// No description provided for @enterValidEnglishNameOfTwoUnits.
  ///
  /// In en, this message translates to:
  /// **'Enter Your First, Middle & Last Names in English'**
  String get enterValidEnglishNameOfTwoUnits;

  /// No description provided for @enterArabicName.
  ///
  /// In en, this message translates to:
  /// **'Enter Arabic Name'**
  String get enterArabicName;

  /// No description provided for @enterValidArabicNameOfTwoUnits.
  ///
  /// In en, this message translates to:
  /// **'Enter Your First, Middle & Last Names in Arabic'**
  String get enterValidArabicNameOfTwoUnits;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Mobile Number'**
  String get enterPhoneNumber;

  /// No description provided for @enterValidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Mobile Number - 11 Digits.'**
  String get enterValidPhoneNumber;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @myPatients.
  ///
  /// In en, this message translates to:
  /// **'My Patients'**
  String get myPatients;

  /// No description provided for @noPatientsFound.
  ///
  /// In en, this message translates to:
  /// **'No Patients Found.'**
  String get noPatientsFound;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @addNewPatient.
  ///
  /// In en, this message translates to:
  /// **'Add New Patient'**
  String get addNewPatient;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @enterPatientName.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient Name'**
  String get enterPatientName;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @enterPatientPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient Mobile Number'**
  String get enterPatientPhone;

  /// No description provided for @enterValidPatientPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Patient Mobile Number - 11 digits'**
  String get enterValidPatientPhone;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date Of Birth'**
  String get dateOfBirth;

  /// No description provided for @selectPatientDateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Select Patient Date Of Birth'**
  String get selectPatientDateOfBirth;

  /// No description provided for @searchByPatientNameorMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Search By Patient Name or Mobile Number'**
  String get searchByPatientNameorMobileNumber;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @findPatient.
  ///
  /// In en, this message translates to:
  /// **'Find Patient'**
  String get findPatient;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear Search'**
  String get clearSearch;

  /// No description provided for @editPatientData.
  ///
  /// In en, this message translates to:
  /// **'Edit Patient Data'**
  String get editPatientData;

  /// No description provided for @previousPatientVisits.
  ///
  /// In en, this message translates to:
  /// **'Previous Patient Visits'**
  String get previousPatientVisits;

  /// No description provided for @patientActions.
  ///
  /// In en, this message translates to:
  /// **'Patient Actions'**
  String get patientActions;

  /// No description provided for @quickVisit.
  ///
  /// In en, this message translates to:
  /// **'Quick Visit'**
  String get quickVisit;

  /// No description provided for @addNewVisit.
  ///
  /// In en, this message translates to:
  /// **'Add New Visit'**
  String get addNewVisit;

  /// No description provided for @scheduleAppointment.
  ///
  /// In en, this message translates to:
  /// **'Schedule Appointment'**
  String get scheduleAppointment;

  /// No description provided for @attachForm.
  ///
  /// In en, this message translates to:
  /// **'Attach Form'**
  String get attachForm;

  /// No description provided for @editFormData.
  ///
  /// In en, this message translates to:
  /// **'Edit Form Data'**
  String get editFormData;

  /// No description provided for @detachForm.
  ///
  /// In en, this message translates to:
  /// **'Detach Form'**
  String get detachForm;

  /// No description provided for @patientForms.
  ///
  /// In en, this message translates to:
  /// **'Patient Forms'**
  String get patientForms;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @patients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get patients;

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visits;

  /// No description provided for @organizer.
  ///
  /// In en, this message translates to:
  /// **'Organizer'**
  String get organizer;

  /// No description provided for @myClinics.
  ///
  /// In en, this message translates to:
  /// **'My Clinics'**
  String get myClinics;

  /// No description provided for @mySubscription.
  ///
  /// In en, this message translates to:
  /// **'My Subscriptions'**
  String get mySubscription;

  /// No description provided for @forms.
  ///
  /// In en, this message translates to:
  /// **'Forms'**
  String get forms;

  /// No description provided for @bookkeeping.
  ///
  /// In en, this message translates to:
  /// **'Bookkeeping'**
  String get bookkeeping;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @addNewForm.
  ///
  /// In en, this message translates to:
  /// **'Add New Form'**
  String get addNewForm;

  /// No description provided for @editForm.
  ///
  /// In en, this message translates to:
  /// **'Edit Form'**
  String get editForm;

  /// No description provided for @englishFormName.
  ///
  /// In en, this message translates to:
  /// **'English Form Name'**
  String get englishFormName;

  /// No description provided for @arabicFormName.
  ///
  /// In en, this message translates to:
  /// **'Arabic Form Name'**
  String get arabicFormName;

  /// No description provided for @enterEnglishFormName.
  ///
  /// In en, this message translates to:
  /// **'Enter English Form Name'**
  String get enterEnglishFormName;

  /// No description provided for @enterArabicFormName.
  ///
  /// In en, this message translates to:
  /// **'Enter Arabic Form Name'**
  String get enterArabicFormName;

  /// No description provided for @noFormsFound.
  ///
  /// In en, this message translates to:
  /// **'No Forms Found'**
  String get noFormsFound;

  /// No description provided for @addNewField.
  ///
  /// In en, this message translates to:
  /// **'Add New Field'**
  String get addNewField;

  /// No description provided for @deleteForm.
  ///
  /// In en, this message translates to:
  /// **'Delete Form'**
  String get deleteForm;

  /// No description provided for @formFields.
  ///
  /// In en, this message translates to:
  /// **'Form Fields'**
  String get formFields;

  /// No description provided for @fieldValues.
  ///
  /// In en, this message translates to:
  /// **'Field Values'**
  String get fieldValues;

  /// No description provided for @commaSeparatedValues.
  ///
  /// In en, this message translates to:
  /// **'Separate Values by a (-) sign'**
  String get commaSeparatedValues;

  /// No description provided for @editFieldName.
  ///
  /// In en, this message translates to:
  /// **'Edit Field Name'**
  String get editFieldName;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Field Name'**
  String get fieldName;

  /// No description provided for @fieldType.
  ///
  /// In en, this message translates to:
  /// **'Field Type'**
  String get fieldType;

  /// No description provided for @fieldNameHint.
  ///
  /// In en, this message translates to:
  /// **'Try Making The Field Name Remarkable'**
  String get fieldNameHint;

  /// No description provided for @enterFieldName.
  ///
  /// In en, this message translates to:
  /// **'Enter Field Name'**
  String get enterFieldName;

  /// No description provided for @promptDialog.
  ///
  /// In en, this message translates to:
  /// **'Prompt Dialog'**
  String get promptDialog;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @deleteFormField.
  ///
  /// In en, this message translates to:
  /// **'Delete Form Field'**
  String get deleteFormField;

  /// No description provided for @editFormFieldName.
  ///
  /// In en, this message translates to:
  /// **'Edit Form Field Name'**
  String get editFormFieldName;

  /// No description provided for @confirmDeleteForm.
  ///
  /// In en, this message translates to:
  /// **'This Action Will Delete This Form And All Data Related To It\'s Entries, Are You Sure ?'**
  String get confirmDeleteForm;

  /// No description provided for @confirmDeleteFormField.
  ///
  /// In en, this message translates to:
  /// **'This Action Will Delete This Field From This Form And All Data Related To It\'s Entries, This Action Is Irreversible, Are You Sure ?'**
  String get confirmDeleteFormField;

  /// No description provided for @fillForm.
  ///
  /// In en, this message translates to:
  /// **'Fill Form'**
  String get fillForm;

  /// No description provided for @noFormIsSelected.
  ///
  /// In en, this message translates to:
  /// **'No Form Is Selected.'**
  String get noFormIsSelected;

  /// No description provided for @errorDialog.
  ///
  /// In en, this message translates to:
  /// **'Error Dialog'**
  String get errorDialog;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'Application Language'**
  String get appLanguage;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutPrompt.
  ///
  /// In en, this message translates to:
  /// **'Leaving So Soon ? Are You Sure ?'**
  String get logoutPrompt;

  /// No description provided for @addNewClinic.
  ///
  /// In en, this message translates to:
  /// **'Add New Clinic'**
  String get addNewClinic;

  /// No description provided for @editClinic.
  ///
  /// In en, this message translates to:
  /// **'Update Clinic Info'**
  String get editClinic;

  /// No description provided for @englishClinicName.
  ///
  /// In en, this message translates to:
  /// **'English Clinic Name'**
  String get englishClinicName;

  /// No description provided for @enterEnglishClinicName.
  ///
  /// In en, this message translates to:
  /// **'Enter English Clinic Name'**
  String get enterEnglishClinicName;

  /// No description provided for @arabicClinicName.
  ///
  /// In en, this message translates to:
  /// **'Arabic Clinic Name'**
  String get arabicClinicName;

  /// No description provided for @enterArabicClinicName.
  ///
  /// In en, this message translates to:
  /// **'Enter Arabic Clinic Name'**
  String get enterArabicClinicName;

  /// No description provided for @consultationFees.
  ///
  /// In en, this message translates to:
  /// **'Consultation Fees'**
  String get consultationFees;

  /// No description provided for @enterConsultationFees.
  ///
  /// In en, this message translates to:
  /// **'Enter Consultation Fees'**
  String get enterConsultationFees;

  /// No description provided for @followupFees.
  ///
  /// In en, this message translates to:
  /// **'Followup Fees'**
  String get followupFees;

  /// No description provided for @procedureFees.
  ///
  /// In en, this message translates to:
  /// **'Procedure Fees'**
  String get procedureFees;

  /// No description provided for @enterProcedureFees.
  ///
  /// In en, this message translates to:
  /// **'Enter Procedure Fees'**
  String get enterProcedureFees;

  /// No description provided for @enterFollowupFees.
  ///
  /// In en, this message translates to:
  /// **'Enter Followup Fees'**
  String get enterFollowupFees;

  /// No description provided for @followupDuration.
  ///
  /// In en, this message translates to:
  /// **'Followup Duration (Days)'**
  String get followupDuration;

  /// No description provided for @enterFollowupDuration.
  ///
  /// In en, this message translates to:
  /// **'Enter Followup Duration In (Days)'**
  String get enterFollowupDuration;

  /// No description provided for @isMain.
  ///
  /// In en, this message translates to:
  /// **'Is Primary Clinic'**
  String get isMain;

  /// No description provided for @noClinicsFound.
  ///
  /// In en, this message translates to:
  /// **'No Clinics Found.'**
  String get noClinicsFound;

  /// No description provided for @toogleClinicActivity.
  ///
  /// In en, this message translates to:
  /// **'Toggle Clinic Activity'**
  String get toogleClinicActivity;

  /// No description provided for @clinicSchedule.
  ///
  /// In en, this message translates to:
  /// **'Clinic Schedule'**
  String get clinicSchedule;

  /// No description provided for @deleteClinic.
  ///
  /// In en, this message translates to:
  /// **'Delete Clinic'**
  String get deleteClinic;

  /// No description provided for @deleteClinicPrompt.
  ///
  /// In en, this message translates to:
  /// **'Deleting This Clinic Will Remove All The Clinic Information And All Visits/Schedules Related To This Clinic In Different Parts Of The Application, This Action Is Irreversible, Are You Sure?'**
  String get deleteClinicPrompt;

  /// No description provided for @deletePrimaryClinicPrompt.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete Primary Clinic ? Are You Sure ?'**
  String get deletePrimaryClinicPrompt;

  /// No description provided for @clinicDays.
  ///
  /// In en, this message translates to:
  /// **'Clinic Days'**
  String get clinicDays;

  /// No description provided for @dayShifts.
  ///
  /// In en, this message translates to:
  /// **'Day Shifts'**
  String get dayShifts;

  /// No description provided for @addClinicDay.
  ///
  /// In en, this message translates to:
  /// **'Add Clinic Day'**
  String get addClinicDay;

  /// No description provided for @addDayShift.
  ///
  /// In en, this message translates to:
  /// **'Add Day Shift'**
  String get addDayShift;

  /// No description provided for @noScheduleDaysFound.
  ///
  /// In en, this message translates to:
  /// **'No Working Days Were Added To This Clinic.'**
  String get noScheduleDaysFound;

  /// No description provided for @addWorkingWeekday.
  ///
  /// In en, this message translates to:
  /// **'Add Working Day'**
  String get addWorkingWeekday;

  /// No description provided for @shiftStartingTime.
  ///
  /// In en, this message translates to:
  /// **'Shift Starting Time'**
  String get shiftStartingTime;

  /// No description provided for @shiftEndingTime.
  ///
  /// In en, this message translates to:
  /// **'Shift Ending Time'**
  String get shiftEndingTime;

  /// No description provided for @noDayShiftsFound.
  ///
  /// In en, this message translates to:
  /// **'No Shifts Added Yet'**
  String get noDayShiftsFound;

  /// No description provided for @allowedNumberOfVisits.
  ///
  /// In en, this message translates to:
  /// **'Allowed Number Of Visits Per Shift'**
  String get allowedNumberOfVisits;

  /// No description provided for @visitsPerShift.
  ///
  /// In en, this message translates to:
  /// **'Visits Per Shift'**
  String get visitsPerShift;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @deleteShift.
  ///
  /// In en, this message translates to:
  /// **'Delete Shift'**
  String get deleteShift;

  /// No description provided for @deleteSchedule.
  ///
  /// In en, this message translates to:
  /// **'Delete Schedule'**
  String get deleteSchedule;

  /// No description provided for @deleteSchedulePrompt.
  ///
  /// In en, this message translates to:
  /// **'Deleting This Working Clinic Day Will Also Delete it\'s Shifts - This Action Is Irreversible - Are You Sure?'**
  String get deleteSchedulePrompt;

  /// No description provided for @clinicPrescription.
  ///
  /// In en, this message translates to:
  /// **'Clinic Prescription'**
  String get clinicPrescription;

  /// No description provided for @noPrescriptionFileFound.
  ///
  /// In en, this message translates to:
  /// **'No Prescription File Found'**
  String get noPrescriptionFileFound;

  /// No description provided for @addPrescriptionFile.
  ///
  /// In en, this message translates to:
  /// **'Add Prescription File'**
  String get addPrescriptionFile;

  /// No description provided for @deletePrescriptionFile.
  ///
  /// In en, this message translates to:
  /// **'Delete Prescription File'**
  String get deletePrescriptionFile;

  /// No description provided for @prescriptionMenu.
  ///
  /// In en, this message translates to:
  /// **'Prescription Menu'**
  String get prescriptionMenu;

  /// No description provided for @deletePrescriptionFilePrompt.
  ///
  /// In en, this message translates to:
  /// **'Are You Sure About Deleting This Image File - All Prescription Related Settings Will Be Affected - Are You Sure ?'**
  String get deletePrescriptionFilePrompt;

  /// No description provided for @viewPdfPrescription.
  ///
  /// In en, this message translates to:
  /// **'View Pdf Version'**
  String get viewPdfPrescription;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @egp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get egp;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @profileSetup.
  ///
  /// In en, this message translates to:
  /// **'Profile Setup'**
  String get profileSetup;

  /// No description provided for @doctorDrugs.
  ///
  /// In en, this message translates to:
  /// **'Prescription Drugs'**
  String get doctorDrugs;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @laboratoryRequests.
  ///
  /// In en, this message translates to:
  /// **'Laboratory Requests'**
  String get laboratoryRequests;

  /// No description provided for @radiology.
  ///
  /// In en, this message translates to:
  /// **'Radiology'**
  String get radiology;

  /// No description provided for @procedures.
  ///
  /// In en, this message translates to:
  /// **'Doctor Procedures'**
  String get procedures;

  /// No description provided for @supplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get supplies;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchByEnglishOrArabicItemName.
  ///
  /// In en, this message translates to:
  /// **'Search By English Or Arabic Item Name'**
  String get searchByEnglishOrArabicItemName;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No Items Found.'**
  String get noItemsFound;

  /// No description provided for @addNewItem.
  ///
  /// In en, this message translates to:
  /// **'Add New Item'**
  String get addNewItem;

  /// No description provided for @updateItem.
  ///
  /// In en, this message translates to:
  /// **'Update Item'**
  String get updateItem;

  /// No description provided for @englishItemName.
  ///
  /// In en, this message translates to:
  /// **'English Item Name'**
  String get englishItemName;

  /// No description provided for @arabicItemName.
  ///
  /// In en, this message translates to:
  /// **'Arabic Item Name'**
  String get arabicItemName;

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get enter;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteItemPrompt.
  ///
  /// In en, this message translates to:
  /// **'Delete This Item From Your Collection, Are You Sure ?'**
  String get deleteItemPrompt;

  /// No description provided for @drugFormAndConcentration.
  ///
  /// In en, this message translates to:
  /// **'Drug Form And Concentration'**
  String get drugFormAndConcentration;

  /// No description provided for @drugDefaultDoses.
  ///
  /// In en, this message translates to:
  /// **'Drug Default Doses'**
  String get drugDefaultDoses;

  /// No description provided for @labSpecialInstructions.
  ///
  /// In en, this message translates to:
  /// **'Lab Special Instructions'**
  String get labSpecialInstructions;

  /// No description provided for @radiologyType.
  ///
  /// In en, this message translates to:
  /// **'Radiology Type'**
  String get radiologyType;

  /// No description provided for @radSpecialInstructions.
  ///
  /// In en, this message translates to:
  /// **'Rad Special Instructions'**
  String get radSpecialInstructions;

  /// No description provided for @supplyItemUnit.
  ///
  /// In en, this message translates to:
  /// **'Supply Item Unit'**
  String get supplyItemUnit;

  /// No description provided for @reorderQuantity.
  ///
  /// In en, this message translates to:
  /// **'Reorder Quantity'**
  String get reorderQuantity;

  /// No description provided for @buyingPrice.
  ///
  /// In en, this message translates to:
  /// **'Buying Price'**
  String get buyingPrice;

  /// No description provided for @sellingPrice.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPrice;

  /// No description provided for @notifyOnReorder.
  ///
  /// In en, this message translates to:
  /// **'Notify On Reorder'**
  String get notifyOnReorder;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @discountPercentage.
  ///
  /// In en, this message translates to:
  /// **'Discount Percentage'**
  String get discountPercentage;

  /// No description provided for @drugConcentration.
  ///
  /// In en, this message translates to:
  /// **'Drug Concentration'**
  String get drugConcentration;

  /// No description provided for @drugForm.
  ///
  /// In en, this message translates to:
  /// **'Drug Form'**
  String get drugForm;

  /// No description provided for @drugUnit.
  ///
  /// In en, this message translates to:
  /// **'Drug Unit'**
  String get drugUnit;

  /// No description provided for @supplyItemUnitEn.
  ///
  /// In en, this message translates to:
  /// **'English Supply Storage Unit'**
  String get supplyItemUnitEn;

  /// No description provided for @supplyItemUnitAr.
  ///
  /// In en, this message translates to:
  /// **'Arabic Supply Storage Unit'**
  String get supplyItemUnitAr;

  /// No description provided for @noSubscriptionsFound.
  ///
  /// In en, this message translates to:
  /// **'No Subscriptions Found'**
  String get noSubscriptionsFound;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current Active Plan'**
  String get currentPlan;

  /// No description provided for @activationDate.
  ///
  /// In en, this message translates to:
  /// **'Activation Date'**
  String get activationDate;

  /// No description provided for @expiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get expiryDate;

  /// No description provided for @subscriptionStatus.
  ///
  /// In en, this message translates to:
  /// **'Subscription Status'**
  String get subscriptionStatus;

  /// No description provided for @noActiveSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'No Active Subscription'**
  String get noActiveSubscriptions;

  /// No description provided for @purchaseSubscription.
  ///
  /// In en, this message translates to:
  /// **'Purchase Subscription'**
  String get purchaseSubscription;

  /// No description provided for @inGracePeriod.
  ///
  /// In en, this message translates to:
  /// **'In Grace Period'**
  String get inGracePeriod;

  /// No description provided for @errorOneSubscriptionIsActive.
  ///
  /// In en, this message translates to:
  /// **'Atleast One Subscription Is Active, Cannot Proceed.'**
  String get errorOneSubscriptionIsActive;

  /// No description provided for @billingAddress.
  ///
  /// In en, this message translates to:
  /// **'Billing Address'**
  String get billingAddress;

  /// No description provided for @enterBillingAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter Billing Address'**
  String get enterBillingAddress;

  /// No description provided for @enterBillingAddressInArabic.
  ///
  /// In en, this message translates to:
  /// **'Enter Billing Address In Arabic'**
  String get enterBillingAddressInArabic;

  /// No description provided for @selectSubscription.
  ///
  /// In en, this message translates to:
  /// **'Select Subscription'**
  String get selectSubscription;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// No description provided for @generatePaymentLink.
  ///
  /// In en, this message translates to:
  /// **'Generate Payment Link'**
  String get generatePaymentLink;

  /// No description provided for @orderDescription.
  ///
  /// In en, this message translates to:
  /// **'Order Description'**
  String get orderDescription;

  /// No description provided for @subscriptionPrice.
  ///
  /// In en, this message translates to:
  /// **'Subscription Price'**
  String get subscriptionPrice;

  /// No description provided for @taxPercentage.
  ///
  /// In en, this message translates to:
  /// **'Tax Percentage'**
  String get taxPercentage;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order Total'**
  String get orderTotal;

  /// No description provided for @taxTotal.
  ///
  /// In en, this message translates to:
  /// **'Tax Total'**
  String get taxTotal;

  /// No description provided for @youSave.
  ///
  /// In en, this message translates to:
  /// **'You Save'**
  String get youSave;

  /// No description provided for @vatExclusive.
  ///
  /// In en, this message translates to:
  /// **'All Prices Are VAT% Exclusive'**
  String get vatExclusive;

  /// No description provided for @paymentLink.
  ///
  /// In en, this message translates to:
  /// **'Payment Link'**
  String get paymentLink;

  /// No description provided for @paymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get paymentStatus;

  /// No description provided for @paymentLinkGenerated.
  ///
  /// In en, this message translates to:
  /// **'Payment Link Generated'**
  String get paymentLinkGenerated;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error!'**
  String get error;

  /// No description provided for @thankyouForYourPurchase.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has been successfully activated. You now have full access to all the features designed to help you manage appointments, patient records, billing, and more — all in one place.'**
  String get thankyouForYourPurchase;

  /// No description provided for @pickClinic.
  ///
  /// In en, this message translates to:
  /// **'Pick Clinic'**
  String get pickClinic;

  /// No description provided for @pickClinicSchedule.
  ///
  /// In en, this message translates to:
  /// **'Pick Visit Day'**
  String get pickClinicSchedule;

  /// No description provided for @pickClinicScheduleShift.
  ///
  /// In en, this message translates to:
  /// **'Pick Clinic Shift'**
  String get pickClinicScheduleShift;

  /// No description provided for @pickVisitDate.
  ///
  /// In en, this message translates to:
  /// **'Pick Visit Date'**
  String get pickVisitDate;

  /// No description provided for @pickVisitType.
  ///
  /// In en, this message translates to:
  /// **'Pick Visit Type'**
  String get pickVisitType;

  /// No description provided for @pickVisitStatus.
  ///
  /// In en, this message translates to:
  /// **'Pick Visit Status'**
  String get pickVisitStatus;

  /// No description provided for @pickPatientProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'Pick Patient Progress'**
  String get pickPatientProgressStatus;

  /// No description provided for @noVisitsFoundForToday.
  ///
  /// In en, this message translates to:
  /// **'No Visits Found For Today'**
  String get noVisitsFoundForToday;

  /// No description provided for @attendanceStatus.
  ///
  /// In en, this message translates to:
  /// **'Attendance Status'**
  String get attendanceStatus;

  /// No description provided for @progressStatus.
  ///
  /// In en, this message translates to:
  /// **'Progress Status'**
  String get progressStatus;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @dayVisitCount.
  ///
  /// In en, this message translates to:
  /// **'Visit Count'**
  String get dayVisitCount;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @visitForms.
  ///
  /// In en, this message translates to:
  /// **'Visit Forms'**
  String get visitForms;

  /// No description provided for @visitDrugs.
  ///
  /// In en, this message translates to:
  /// **'Visit Drugs'**
  String get visitDrugs;

  /// No description provided for @visitLabs.
  ///
  /// In en, this message translates to:
  /// **'Visit Labs'**
  String get visitLabs;

  /// No description provided for @visitRads.
  ///
  /// In en, this message translates to:
  /// **'Visit Rads'**
  String get visitRads;

  /// No description provided for @visitProcedures.
  ///
  /// In en, this message translates to:
  /// **'Visit Procedures'**
  String get visitProcedures;

  /// No description provided for @visitSupplies.
  ///
  /// In en, this message translates to:
  /// **'Visit Supplies'**
  String get visitSupplies;

  /// No description provided for @detachFormPrompt.
  ///
  /// In en, this message translates to:
  /// **'This Action Will Detach This Form And All Data Related To It\'s Entries Will Be Deleted, Are You Sure ?'**
  String get detachFormPrompt;

  /// No description provided for @drugDose.
  ///
  /// In en, this message translates to:
  /// **'Drug Dose'**
  String get drugDose;

  /// No description provided for @saveToDefaultDoses.
  ///
  /// In en, this message translates to:
  /// **'Save To Default Doses'**
  String get saveToDefaultDoses;

  /// No description provided for @noDoseSelected.
  ///
  /// In en, this message translates to:
  /// **'No Dose Selected'**
  String get noDoseSelected;

  /// No description provided for @doseSelected.
  ///
  /// In en, this message translates to:
  /// **'Dose Selected'**
  String get doseSelected;

  /// No description provided for @attachLabResult.
  ///
  /// In en, this message translates to:
  /// **'Attach Lab Result'**
  String get attachLabResult;

  /// No description provided for @attachRadResult.
  ///
  /// In en, this message translates to:
  /// **'Attach Radiology Result'**
  String get attachRadResult;

  /// No description provided for @visitPrescription.
  ///
  /// In en, this message translates to:
  /// **'Visit Prescription'**
  String get visitPrescription;

  /// No description provided for @print.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get print;

  /// No description provided for @printPrescription.
  ///
  /// In en, this message translates to:
  /// **'Print Prescription'**
  String get printPrescription;

  /// No description provided for @toggleFormsView.
  ///
  /// In en, this message translates to:
  /// **'Toggle Forms View'**
  String get toggleFormsView;

  /// No description provided for @visitNotAttended.
  ///
  /// In en, this message translates to:
  /// **'Visit Not Attended'**
  String get visitNotAttended;

  /// No description provided for @inventorySupplies.
  ///
  /// In en, this message translates to:
  /// **'Inventory Supplies'**
  String get inventorySupplies;

  /// No description provided for @newSupplyMovement.
  ///
  /// In en, this message translates to:
  /// **'New Supply Movement'**
  String get newSupplyMovement;

  /// No description provided for @editSupplyMovement.
  ///
  /// In en, this message translates to:
  /// **'Edit Supply Movement'**
  String get editSupplyMovement;

  /// No description provided for @pickSupplyItem.
  ///
  /// In en, this message translates to:
  /// **'Pick Supply Item'**
  String get pickSupplyItem;

  /// No description provided for @movementDirection.
  ///
  /// In en, this message translates to:
  /// **'Movement Direction'**
  String get movementDirection;

  /// No description provided for @movementReason.
  ///
  /// In en, this message translates to:
  /// **'Movement Reason'**
  String get movementReason;

  /// No description provided for @enterMovementReason.
  ///
  /// In en, this message translates to:
  /// **'Enter Movement Reason'**
  String get enterMovementReason;

  /// No description provided for @movementQuantity.
  ///
  /// In en, this message translates to:
  /// **'Movement Quantity (Number Of Items)'**
  String get movementQuantity;

  /// No description provided for @enterMovementQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter Movement Quantity'**
  String get enterMovementQuantity;

  /// No description provided for @movementAmount.
  ///
  /// In en, this message translates to:
  /// **'Movement Amount (Total Price Of Items)'**
  String get movementAmount;

  /// No description provided for @enterMovementAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Movement Amount'**
  String get enterMovementAmount;

  /// No description provided for @pickSourceClinic.
  ///
  /// In en, this message translates to:
  /// **'Pick Source Clinic'**
  String get pickSourceClinic;

  /// No description provided for @pickDestinationClinic.
  ///
  /// In en, this message translates to:
  /// **'Pick Destination Clinic'**
  String get pickDestinationClinic;

  /// No description provided for @noSupplyMovementsFound.
  ///
  /// In en, this message translates to:
  /// **'No Supply Movements Found In Given Duration'**
  String get noSupplyMovementsFound;

  /// No description provided for @addedBy.
  ///
  /// In en, this message translates to:
  /// **'Added By'**
  String get addedBy;

  /// No description provided for @supplyItemsMovement.
  ///
  /// In en, this message translates to:
  /// **'Supply Items Movements'**
  String get supplyItemsMovement;

  /// No description provided for @clinicInventory.
  ///
  /// In en, this message translates to:
  /// **'Clinic Inventory'**
  String get clinicInventory;

  /// No description provided for @addItemsWithCount.
  ///
  /// In en, this message translates to:
  /// **'Add Items With Count'**
  String get addItemsWithCount;

  /// No description provided for @enterInitialItemAvailableQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter Initial Item Available Quantity'**
  String get enterInitialItemAvailableQuantity;

  /// No description provided for @pickStartingDate.
  ///
  /// In en, this message translates to:
  /// **'Pick Starting Date'**
  String get pickStartingDate;

  /// No description provided for @pickEndingDate.
  ///
  /// In en, this message translates to:
  /// **'Pick Ending Date'**
  String get pickEndingDate;

  /// No description provided for @availableSupplyItemsQuantities.
  ///
  /// In en, this message translates to:
  /// **'Available Supply Items Quantities'**
  String get availableSupplyItemsQuantities;

  /// No description provided for @transferQuantity.
  ///
  /// In en, this message translates to:
  /// **'Transfer Quantity'**
  String get transferQuantity;

  /// No description provided for @removeSupplyItemAmountFirst.
  ///
  /// In en, this message translates to:
  /// **'Remove Supply Item Amount First'**
  String get removeSupplyItemAmountFirst;

  /// No description provided for @availableQuantity.
  ///
  /// In en, this message translates to:
  /// **'Available Quantity'**
  String get availableQuantity;

  /// No description provided for @noAvailableQuantity.
  ///
  /// In en, this message translates to:
  /// **'No Available Quantity'**
  String get noAvailableQuantity;

  /// No description provided for @supplyItem.
  ///
  /// In en, this message translates to:
  /// **'Supply Item'**
  String get supplyItem;

  /// No description provided for @clinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get clinic;

  /// No description provided for @relatedVisitId.
  ///
  /// In en, this message translates to:
  /// **'Related Visit Id'**
  String get relatedVisitId;

  /// No description provided for @autoAdd.
  ///
  /// In en, this message translates to:
  /// **'Auto Add'**
  String get autoAdd;

  /// No description provided for @movementDate.
  ///
  /// In en, this message translates to:
  /// **'Movement Date'**
  String get movementDate;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @printSupplyMovements.
  ///
  /// In en, this message translates to:
  /// **'Print Supply Movements'**
  String get printSupplyMovements;

  /// No description provided for @noBookkeepingEntriesFoundInSelectedDate.
  ///
  /// In en, this message translates to:
  /// **'No Bookkeeping Entries Found In Selected Date'**
  String get noBookkeepingEntriesFoundInSelectedDate;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @operation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get operation;

  /// No description provided for @bkType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get bkType;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @bookkeepingBalance.
  ///
  /// In en, this message translates to:
  /// **'Bookkeeping Balance'**
  String get bookkeepingBalance;

  /// No description provided for @durationBalance.
  ///
  /// In en, this message translates to:
  /// **'Duration Balance'**
  String get durationBalance;

  /// No description provided for @printBookkeepingReport.
  ///
  /// In en, this message translates to:
  /// **'Print Bookkeeping Report'**
  String get printBookkeepingReport;

  /// No description provided for @addBookkeepingEntry.
  ///
  /// In en, this message translates to:
  /// **'Add Bookkeeping Entry'**
  String get addBookkeepingEntry;

  /// No description provided for @operationName.
  ///
  /// In en, this message translates to:
  /// **'Operation Name'**
  String get operationName;

  /// No description provided for @amountInPounds.
  ///
  /// In en, this message translates to:
  /// **'Amount In EGP'**
  String get amountInPounds;

  /// No description provided for @totalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses'**
  String get totalExpenses;

  /// No description provided for @totalIncome.
  ///
  /// In en, this message translates to:
  /// **'Total Income'**
  String get totalIncome;

  /// No description provided for @netBalance.
  ///
  /// In en, this message translates to:
  /// **'Net Balance'**
  String get netBalance;

  /// No description provided for @patientMovementProgress.
  ///
  /// In en, this message translates to:
  /// **'Patient Movement Progress'**
  String get patientMovementProgress;

  /// No description provided for @noVisitsFoundForSelectedDateRange.
  ///
  /// In en, this message translates to:
  /// **'No Visits Found For Selected Date Range'**
  String get noVisitsFoundForSelectedDateRange;

  /// No description provided for @patientName.
  ///
  /// In en, this message translates to:
  /// **'Patient Name'**
  String get patientName;

  /// No description provided for @visitDate.
  ///
  /// In en, this message translates to:
  /// **'Visit Date'**
  String get visitDate;

  /// No description provided for @clinicShift.
  ///
  /// In en, this message translates to:
  /// **'Clinic Shift'**
  String get clinicShift;

  /// No description provided for @visitType.
  ///
  /// In en, this message translates to:
  /// **'Visit Type'**
  String get visitType;

  /// No description provided for @visitData.
  ///
  /// In en, this message translates to:
  /// **'Visit Data'**
  String get visitData;

  /// No description provided for @patientCard.
  ///
  /// In en, this message translates to:
  /// **'Patient Card'**
  String get patientCard;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QrCode'**
  String get scanQrCode;

  /// No description provided for @doctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get doctor;

  /// No description provided for @sendViaWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Send Via Whatsapp'**
  String get sendViaWhatsapp;

  /// No description provided for @assistantAccounts.
  ///
  /// In en, this message translates to:
  /// **'Assistant Accounts'**
  String get assistantAccounts;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @clinics.
  ///
  /// In en, this message translates to:
  /// **'Clinics'**
  String get clinics;

  /// No description provided for @addAssistantAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Assistant Account'**
  String get addAssistantAccount;

  /// No description provided for @cannotChangeAccountType.
  ///
  /// In en, this message translates to:
  /// **'Cannot Change Account Type'**
  String get cannotChangeAccountType;

  /// No description provided for @pickDoctor.
  ///
  /// In en, this message translates to:
  /// **'Select Attending Doctor'**
  String get pickDoctor;

  /// No description provided for @unAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Un Authorized'**
  String get unAuthorized;

  /// No description provided for @accountNotAuthorizedToPerformAction.
  ///
  /// In en, this message translates to:
  /// **'Your Account Is Not Authorized To Perform This Action.'**
  String get accountNotAuthorizedToPerformAction;

  /// No description provided for @notAnAdminAccount.
  ///
  /// In en, this message translates to:
  /// **'Not An Admin Account'**
  String get notAnAdminAccount;

  /// No description provided for @noVisitsFoundForThisPatient.
  ///
  /// In en, this message translates to:
  /// **'No Visits Found For This Patient'**
  String get noVisitsFoundForThisPatient;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @patientDocuments.
  ///
  /// In en, this message translates to:
  /// **'Patient Documents'**
  String get patientDocuments;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @attachDocument.
  ///
  /// In en, this message translates to:
  /// **'Attach Document'**
  String get attachDocument;

  /// No description provided for @pickImageSourceAndDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Pick Image Source And Document Type'**
  String get pickImageSourceAndDocumentType;

  /// No description provided for @pickImageSource.
  ///
  /// In en, this message translates to:
  /// **'Pick Image Source'**
  String get pickImageSource;

  /// No description provided for @pickDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Pick Document Type'**
  String get pickDocumentType;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @visitsCalender.
  ///
  /// In en, this message translates to:
  /// **'Visits Calender'**
  String get visitsCalender;

  /// No description provided for @selectMonth.
  ///
  /// In en, this message translates to:
  /// **'Select Month'**
  String get selectMonth;

  /// No description provided for @printReciept.
  ///
  /// In en, this message translates to:
  /// **'Print Reciept'**
  String get printReciept;

  /// No description provided for @changeLog.
  ///
  /// In en, this message translates to:
  /// **'Change Log'**
  String get changeLog;

  /// No description provided for @addDrawingSheet.
  ///
  /// In en, this message translates to:
  /// **'Add Drawing Sheet'**
  String get addDrawingSheet;

  /// No description provided for @drawingSheet.
  ///
  /// In en, this message translates to:
  /// **'Drawing Sheet'**
  String get drawingSheet;

  /// No description provided for @pickDrawingColor.
  ///
  /// In en, this message translates to:
  /// **'Pick Drawing Color'**
  String get pickDrawingColor;

  /// No description provided for @exportToExcel.
  ///
  /// In en, this message translates to:
  /// **'Export To Excel'**
  String get exportToExcel;

  /// No description provided for @whatsappSettings.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp Settings'**
  String get whatsappSettings;

  /// No description provided for @connectWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Connect Whatsapp'**
  String get connectWhatsapp;

  /// No description provided for @whatsappDevices.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp Devices'**
  String get whatsappDevices;

  /// No description provided for @showConnectedwhatsappDevices.
  ///
  /// In en, this message translates to:
  /// **'Show Connected whatsapp Devices'**
  String get showConnectedwhatsappDevices;

  /// No description provided for @noConnectedDevices.
  ///
  /// In en, this message translates to:
  /// **'No Connected Devices'**
  String get noConnectedDevices;

  /// No description provided for @conntectedToWhatsappServer.
  ///
  /// In en, this message translates to:
  /// **'Conntected To Whatsapp Server'**
  String get conntectedToWhatsappServer;

  /// No description provided for @notConntectedToWhatsappServer.
  ///
  /// In en, this message translates to:
  /// **'Not Conntected To Whatsapp Server'**
  String get notConntectedToWhatsappServer;

  /// No description provided for @patientVisits.
  ///
  /// In en, this message translates to:
  /// **'Patient Visits'**
  String get patientVisits;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @addDiscount.
  ///
  /// In en, this message translates to:
  /// **'Add Discount'**
  String get addDiscount;

  /// No description provided for @removeDiscount.
  ///
  /// In en, this message translates to:
  /// **'Remove Discount'**
  String get removeDiscount;

  /// No description provided for @discountInPounds.
  ///
  /// In en, this message translates to:
  /// **'Discount In Pounds'**
  String get discountInPounds;

  /// No description provided for @noDiscountApplied.
  ///
  /// In en, this message translates to:
  /// **'No Discounts Applied'**
  String get noDiscountApplied;

  /// No description provided for @rescheduleVisitShift.
  ///
  /// In en, this message translates to:
  /// **'Reschedule Visit Shift'**
  String get rescheduleVisitShift;

  /// No description provided for @sameShiftSelected.
  ///
  /// In en, this message translates to:
  /// **'Same Shift Selected'**
  String get sameShiftSelected;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @addNewNotification.
  ///
  /// In en, this message translates to:
  /// **'Add New Notification'**
  String get addNewNotification;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Title'**
  String get notificationTitle;

  /// No description provided for @notificationMessage.
  ///
  /// In en, this message translates to:
  /// **'Notification Message'**
  String get notificationMessage;

  /// No description provided for @saveToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Save To Favorites'**
  String get saveToFavorites;

  /// No description provided for @doctorAccounts.
  ///
  /// In en, this message translates to:
  /// **'Doctor Accounts'**
  String get doctorAccounts;

  /// No description provided for @noDoctorsFound.
  ///
  /// In en, this message translates to:
  /// **'No Doctor Accounts Found'**
  String get noDoctorsFound;

  /// No description provided for @toogleAccountActivityPrompt.
  ///
  /// In en, this message translates to:
  /// **'Toggle Account Activity ? This May Disable This User\'s Ability To Log Into The System - Are You Sure ?'**
  String get toogleAccountActivityPrompt;

  /// No description provided for @editAccountName.
  ///
  /// In en, this message translates to:
  /// **'Edit Account Name'**
  String get editAccountName;

  /// No description provided for @openVisit.
  ///
  /// In en, this message translates to:
  /// **'Open Visit'**
  String get openVisit;

  /// No description provided for @needSuperAdminPermission.
  ///
  /// In en, this message translates to:
  /// **'Need \'SuperAdmin\' Permission'**
  String get needSuperAdminPermission;

  /// No description provided for @addNewDoctorAccount.
  ///
  /// In en, this message translates to:
  /// **'Add New Doctor Account'**
  String get addNewDoctorAccount;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'InActive'**
  String get inactive;

  /// No description provided for @clinicDoctors.
  ///
  /// In en, this message translates to:
  /// **'Clinic Doctors'**
  String get clinicDoctors;

  /// No description provided for @cannotRemoveSelfFromClinicWhileLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Cannot Remove Self From Clinic While LoggedIn'**
  String get cannotRemoveSelfFromClinicWhileLoggedIn;

  /// No description provided for @removeDoctorFromClinicPrompt.
  ///
  /// In en, this message translates to:
  /// **'Remove Doctor Access To This Clinic ? Are You Sure ?'**
  String get removeDoctorFromClinicPrompt;

  /// No description provided for @toogleAccountActivity.
  ///
  /// In en, this message translates to:
  /// **'Toggle Account Activity'**
  String get toogleAccountActivity;

  /// No description provided for @cannotDeactivateSuperAdminAccount.
  ///
  /// In en, this message translates to:
  /// **'Cannot Deactivate \'SuperAdmin\' Account'**
  String get cannotDeactivateSuperAdminAccount;

  /// No description provided for @viewDocument.
  ///
  /// In en, this message translates to:
  /// **'View Document'**
  String get viewDocument;

  /// No description provided for @filterVisits.
  ///
  /// In en, this message translates to:
  /// **'Filter Visits'**
  String get filterVisits;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get link;

  /// No description provided for @operationsDetails.
  ///
  /// In en, this message translates to:
  /// **'Operations Details'**
  String get operationsDetails;

  /// No description provided for @operationTime.
  ///
  /// In en, this message translates to:
  /// **'Operation Time'**
  String get operationTime;

  /// No description provided for @duplicateVisitPrompt.
  ///
  /// In en, this message translates to:
  /// **'This Patient Has A Visit In The Same Clinic On The Same Date - Do You Wish To Proceed ?'**
  String get duplicateVisitPrompt;

  /// No description provided for @addFormBeforeEditing.
  ///
  /// In en, this message translates to:
  /// **'Kindly Add The Form Before Editing'**
  String get addFormBeforeEditing;

  /// No description provided for @notificationSound.
  ///
  /// In en, this message translates to:
  /// **'Notification Sound'**
  String get notificationSound;

  /// No description provided for @pickNotificationSound.
  ///
  /// In en, this message translates to:
  /// **'Pick Notification Sound'**
  String get pickNotificationSound;

  /// No description provided for @appLogo.
  ///
  /// In en, this message translates to:
  /// **'App Logo'**
  String get appLogo;

  /// No description provided for @pickAppLogo.
  ///
  /// In en, this message translates to:
  /// **'Pick App Logo'**
  String get pickAppLogo;

  /// No description provided for @recieptSettings.
  ///
  /// In en, this message translates to:
  /// **'Reciept Settings'**
  String get recieptSettings;

  /// No description provided for @storedReciepts.
  ///
  /// In en, this message translates to:
  /// **'Stored Reciepts'**
  String get storedReciepts;

  /// No description provided for @addRecieptInfo.
  ///
  /// In en, this message translates to:
  /// **'Add Reciept Info'**
  String get addRecieptInfo;

  /// No description provided for @recieptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reciept Subtitle'**
  String get recieptSubtitle;

  /// No description provided for @recieptFooter.
  ///
  /// In en, this message translates to:
  /// **'Reciept Footer'**
  String get recieptFooter;

  /// No description provided for @recieptAddress.
  ///
  /// In en, this message translates to:
  /// **'Reciept Address'**
  String get recieptAddress;

  /// No description provided for @recieptPhone.
  ///
  /// In en, this message translates to:
  /// **'Reciept Phone'**
  String get recieptPhone;

  /// No description provided for @addNewRecieptInfo.
  ///
  /// In en, this message translates to:
  /// **'Add New Reciept Info'**
  String get addNewRecieptInfo;

  /// No description provided for @recieptTitle.
  ///
  /// In en, this message translates to:
  /// **'Reciept Title'**
  String get recieptTitle;

  /// No description provided for @enterRecieptTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Reciept Title'**
  String get enterRecieptTitle;

  /// No description provided for @enterValidTitleForReciept.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Title For The Reciept'**
  String get enterValidTitleForReciept;

  /// No description provided for @enterRecieptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Reciept Subtitle'**
  String get enterRecieptSubtitle;

  /// No description provided for @enterValidSubtitleForReciept.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Subtitle For The Reciept'**
  String get enterValidSubtitleForReciept;

  /// No description provided for @enterRecieptAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter Reciept Address'**
  String get enterRecieptAddress;

  /// No description provided for @enterValidAddressForReciept.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Address For The Reciept'**
  String get enterValidAddressForReciept;

  /// No description provided for @enterRecieptFooter.
  ///
  /// In en, this message translates to:
  /// **'Enter Reciept Footer'**
  String get enterRecieptFooter;

  /// No description provided for @enterValidFooterForReciept.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Footer Text For The Reciept'**
  String get enterValidFooterForReciept;

  /// No description provided for @enterRecieptPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter Reciept Phone Number'**
  String get enterRecieptPhone;

  /// No description provided for @enterValidPhoneForReciept.
  ///
  /// In en, this message translates to:
  /// **'Enter a Valid Phone Number For The Reciept'**
  String get enterValidPhoneForReciept;

  /// No description provided for @noRecieptInfoFound.
  ///
  /// In en, this message translates to:
  /// **'No Selected Reciept Info Found On This Device'**
  String get noRecieptInfoFound;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get accountType;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @noImageFound.
  ///
  /// In en, this message translates to:
  /// **'No Image Found'**
  String get noImageFound;

  /// No description provided for @idCard.
  ///
  /// In en, this message translates to:
  /// **'Id Card'**
  String get idCard;

  /// No description provided for @visitDocuments.
  ///
  /// In en, this message translates to:
  /// **'Visit Documents'**
  String get visitDocuments;

  /// No description provided for @selectRecieptInfo.
  ///
  /// In en, this message translates to:
  /// **'Select Reciept Info'**
  String get selectRecieptInfo;

  /// No description provided for @subscriptionExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription Expired'**
  String get subscriptionExpiredTitle;

  /// No description provided for @subscriptionExpiredSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Subscription Has Ended.'**
  String get subscriptionExpiredSubtitle;

  /// No description provided for @subscriptionExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please Renew Your Plan To Continue Accessing ProKliniK Management System.'**
  String get subscriptionExpiredMessage;

  /// No description provided for @subscriptionExpiredContact.
  ///
  /// In en, this message translates to:
  /// **'Contact Support If You Need Any Help'**
  String get subscriptionExpiredContact;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// No description provided for @activateAccount.
  ///
  /// In en, this message translates to:
  /// **'Activate Account'**
  String get activateAccount;

  /// No description provided for @deactivateAccount.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Account'**
  String get deactivateAccount;

  /// No description provided for @contracts.
  ///
  /// In en, this message translates to:
  /// **'Contracts'**
  String get contracts;

  /// No description provided for @noContractsFound.
  ///
  /// In en, this message translates to:
  /// **'No Contracts Found'**
  String get noContractsFound;

  /// No description provided for @addNewContract.
  ///
  /// In en, this message translates to:
  /// **'Add New Contract'**
  String get addNewContract;

  /// No description provided for @editContract.
  ///
  /// In en, this message translates to:
  /// **'Edit Contract'**
  String get editContract;

  /// No description provided for @englishContractName.
  ///
  /// In en, this message translates to:
  /// **'English Contract Name'**
  String get englishContractName;

  /// No description provided for @arabicContractName.
  ///
  /// In en, this message translates to:
  /// **'Arabic Contract Name'**
  String get arabicContractName;

  /// No description provided for @enterEnglishContractName.
  ///
  /// In en, this message translates to:
  /// **'Enter English Contract Name'**
  String get enterEnglishContractName;

  /// No description provided for @enterArabicContractName.
  ///
  /// In en, this message translates to:
  /// **'Enter Arabic Contract Name'**
  String get enterArabicContractName;

  /// No description provided for @patientPercent.
  ///
  /// In en, this message translates to:
  /// **'Patient Percent'**
  String get patientPercent;

  /// No description provided for @enterPatientPercent.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient Percent'**
  String get enterPatientPercent;

  /// No description provided for @patientPercentHint.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient Percentage, Percentage That The Patient Pays, eg: 30%, 50%,...'**
  String get patientPercentHint;

  /// No description provided for @consultationCost.
  ///
  /// In en, this message translates to:
  /// **'Consultation Cost'**
  String get consultationCost;

  /// No description provided for @enterConsultationCost.
  ///
  /// In en, this message translates to:
  /// **'Enter Consultation Cost'**
  String get enterConsultationCost;

  /// No description provided for @consultationCostHint.
  ///
  /// In en, this message translates to:
  /// **'Consultation Cost As Agreed By The Contracting Company'**
  String get consultationCostHint;

  /// No description provided for @followupCost.
  ///
  /// In en, this message translates to:
  /// **'Followup Cost'**
  String get followupCost;

  /// No description provided for @enterFollowupCost.
  ///
  /// In en, this message translates to:
  /// **'Enter Followup Cost'**
  String get enterFollowupCost;

  /// No description provided for @followupCostHint.
  ///
  /// In en, this message translates to:
  /// **'Followup Cost As Agreed By The Contracting Company'**
  String get followupCostHint;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @contractActivity.
  ///
  /// In en, this message translates to:
  /// **'Contract Activity'**
  String get contractActivity;

  /// No description provided for @activateDeactivateContractPrompt.
  ///
  /// In en, this message translates to:
  /// **'Change Contract Activity - Are You Sure ?'**
  String get activateDeactivateContractPrompt;

  /// No description provided for @editRecieptInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Reciept Info'**
  String get editRecieptInfo;

  /// No description provided for @isAllowedOnPortal.
  ///
  /// In en, this message translates to:
  /// **'Is Allowed On Portal'**
  String get isAllowedOnPortal;

  /// No description provided for @patientPortal.
  ///
  /// In en, this message translates to:
  /// **'Patient Portal'**
  String get patientPortal;

  /// No description provided for @bookNewVisit.
  ///
  /// In en, this message translates to:
  /// **'New Visit ?'**
  String get bookNewVisit;

  /// No description provided for @bookAppointmentPrompt.
  ///
  /// In en, this message translates to:
  /// **'If you wish to schedule a new consultation, please proceed by clicking the button and following the prompts.'**
  String get bookAppointmentPrompt;

  /// No description provided for @bookAppointment.
  ///
  /// In en, this message translates to:
  /// **'Book Appointment'**
  String get bookAppointment;

  /// No description provided for @rescanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Rescan QrCode'**
  String get rescanQrCode;

  /// No description provided for @showVisits.
  ///
  /// In en, this message translates to:
  /// **'Show Visits'**
  String get showVisits;

  /// No description provided for @noDocumentsFoundForThisVisit.
  ///
  /// In en, this message translates to:
  /// **'No Documents Found For This Visit.'**
  String get noDocumentsFoundForThisVisit;

  /// No description provided for @paidVia.
  ///
  /// In en, this message translates to:
  /// **'Paid Via'**
  String get paidVia;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @lang.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get lang;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How It Works?'**
  String get howItWorks;

  /// No description provided for @transparent.
  ///
  /// In en, this message translates to:
  /// **'Transparent Pricing For All.'**
  String get transparent;

  /// No description provided for @financing.
  ///
  /// In en, this message translates to:
  /// **'Online Business Financing With No Hidden Fees.'**
  String get financing;

  /// No description provided for @choosePlan.
  ///
  /// In en, this message translates to:
  /// **'Choose Subscription Plan'**
  String get choosePlan;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Package Name'**
  String get title;

  /// No description provided for @desc.
  ///
  /// In en, this message translates to:
  /// **'Package Description'**
  String get desc;

  /// No description provided for @fees.
  ///
  /// In en, this message translates to:
  /// **'Package Fees'**
  String get fees;

  /// No description provided for @try_.
  ///
  /// In en, this message translates to:
  /// **'Try'**
  String get try_;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions ?'**
  String get faq;

  /// No description provided for @better.
  ///
  /// In en, this message translates to:
  /// **'It\'s Better Than You Think.'**
  String get better;

  /// No description provided for @beyond.
  ///
  /// In en, this message translates to:
  /// **'It Goes Beyond Any Other Medical Software.'**
  String get beyond;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contact;

  /// No description provided for @letsTalk.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Talk.'**
  String get letsTalk;

  /// No description provided for @haveQuestions.
  ///
  /// In en, this message translates to:
  /// **'If You Have Any Questions About The Subscription Or Are Not Sure Which Plan is Right For You, Contact Our Team And Let\'s Schedule A Call.'**
  String get haveQuestions;

  /// No description provided for @callUs.
  ///
  /// In en, this message translates to:
  /// **'Call Us'**
  String get callUs;

  /// No description provided for @emailUs.
  ///
  /// In en, this message translates to:
  /// **'Email Us'**
  String get emailUs;

  /// No description provided for @visitHelpCenter.
  ///
  /// In en, this message translates to:
  /// **'Visit Help Center'**
  String get visitHelpCenter;

  /// No description provided for @visitUsPersonally.
  ///
  /// In en, this message translates to:
  /// **'Visit Us Personally'**
  String get visitUsPersonally;

  /// No description provided for @addressOne.
  ///
  /// In en, this message translates to:
  /// **'Zahraa El Maadi'**
  String get addressOne;

  /// No description provided for @addressTwo.
  ///
  /// In en, this message translates to:
  /// **'El Nada Tower'**
  String get addressTwo;

  /// No description provided for @addressThree.
  ///
  /// In en, this message translates to:
  /// **'First Floor'**
  String get addressThree;

  /// No description provided for @plansToPowerBus.
  ///
  /// In en, this message translates to:
  /// **'We Have Plans To Power Your Clinic Business. Tell Us Your Needs And We Will Contact You Shortly.'**
  String get plansToPowerBus;

  /// No description provided for @existingCustomer.
  ///
  /// In en, this message translates to:
  /// **'Are You An Existing Customer ?'**
  String get existingCustomer;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @onTrial.
  ///
  /// In en, this message translates to:
  /// **'On Trial'**
  String get onTrial;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @helpYouWith.
  ///
  /// In en, this message translates to:
  /// **'What Can We Help You With ?'**
  String get helpYouWith;

  /// No description provided for @pricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get pricing;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn More About Our Services.'**
  String get learnMore;

  /// No description provided for @legal.
  ///
  /// In en, this message translates to:
  /// **'Terms & Legal'**
  String get legal;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Kindly Enter Your Name.'**
  String get enterName;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Kindly Enter Your Valid Email Address.'**
  String get enterEmail;

  /// No description provided for @enterPhone.
  ///
  /// In en, this message translates to:
  /// **'Kindly Enter Your Mobile Phone Number.'**
  String get enterPhone;

  /// No description provided for @validatePhone.
  ///
  /// In en, this message translates to:
  /// **'Kindly Enter a Valid Mobile Number With 11 Digits.'**
  String get validatePhone;

  /// No description provided for @enterMessage.
  ///
  /// In en, this message translates to:
  /// **'Kindly Enter Your Message.'**
  String get enterMessage;

  /// No description provided for @messageSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your Message Got To Us Successfully.'**
  String get messageSuccess;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong. Please Try Again Later.'**
  String get failed;

  /// No description provided for @annual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get annual;

  /// No description provided for @halfAnnual.
  ///
  /// In en, this message translates to:
  /// **'Half Annual'**
  String get halfAnnual;

  /// No description provided for @bestValue.
  ///
  /// In en, this message translates to:
  /// **'Best Value'**
  String get bestValue;

  /// No description provided for @pricingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything You Need To Scale Efficiently'**
  String get pricingSubtitle;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// No description provided for @billedHalfAnually.
  ///
  /// In en, this message translates to:
  /// **'Billed Half Anually'**
  String get billedHalfAnually;

  /// No description provided for @billedAnually.
  ///
  /// In en, this message translates to:
  /// **'Billed Anually'**
  String get billedAnually;

  /// No description provided for @feat_one_title.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Patient Records'**
  String get feat_one_title;

  /// No description provided for @feat_one_sub.
  ///
  /// In en, this message translates to:
  /// **'Securely manage all patient information without data caps.'**
  String get feat_one_sub;

  /// No description provided for @feat_two_title.
  ///
  /// In en, this message translates to:
  /// **'Smart Appointment Scheduling'**
  String get feat_two_title;

  /// No description provided for @feat_two_sub.
  ///
  /// In en, this message translates to:
  /// **'Intelligent booking system with multi-doctor support.'**
  String get feat_two_sub;

  /// No description provided for @feat_three_title.
  ///
  /// In en, this message translates to:
  /// **'E-Prescriptions & Lab Orders'**
  String get feat_three_title;

  /// No description provided for @feat_three_sub.
  ///
  /// In en, this message translates to:
  /// **'Digital workflows for scripts and diagnostic requests.'**
  String get feat_three_sub;

  /// No description provided for @feat_four_title.
  ///
  /// In en, this message translates to:
  /// **'Automated Patient Reminders (SMS/Email)'**
  String get feat_four_title;

  /// No description provided for @feat_four_sub.
  ///
  /// In en, this message translates to:
  /// **'Reduce no-shows with automated follow-ups.'**
  String get feat_four_sub;

  /// No description provided for @feat_five_title.
  ///
  /// In en, this message translates to:
  /// **'Advanced Clinic Analytics'**
  String get feat_five_title;

  /// No description provided for @feat_five_sub.
  ///
  /// In en, this message translates to:
  /// **'Insights into patient volume, revenue, and clinic performance.'**
  String get feat_five_sub;

  /// No description provided for @subscribeNow.
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribeNow;

  /// No description provided for @clinicCalls.
  ///
  /// In en, this message translates to:
  /// **'Clinic Calls'**
  String get clinicCalls;

  /// No description provided for @policyTitle.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK Policies'**
  String get policyTitle;

  /// No description provided for @usagePolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage Policy (Terms of Use)'**
  String get usagePolicyTitle;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @usageAcceptanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Acceptance of Terms'**
  String get usageAcceptanceTitle;

  /// No description provided for @usageAcceptanceBody.
  ///
  /// In en, this message translates to:
  /// **'By accessing or using ProKliniK, a clinic management software, you agree to be bound by this Usage Policy. If you do not agree, you must not use the Service.'**
  String get usageAcceptanceBody;

  /// No description provided for @usageServiceDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Description of the Service'**
  String get usageServiceDescriptionTitle;

  /// No description provided for @usageServiceDescriptionBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK is a Software-as-a-Service (SaaS) platform designed to help clinics manage appointments, patients, medical visits, contracts, invoicing, bookkeeping, and administrative operations.'**
  String get usageServiceDescriptionBody;

  /// No description provided for @usageEligibleUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Eligible Use'**
  String get usageEligibleUseTitle;

  /// No description provided for @usageEligibleUseBody.
  ///
  /// In en, this message translates to:
  /// **'You may use ProKliniK only for lawful medical and administrative purposes, in compliance with the laws of the Arab Republic of Egypt, and on behalf of a licensed healthcare provider authorized to process patient data.'**
  String get usageEligibleUseBody;

  /// No description provided for @usageProhibitedUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Prohibited Use'**
  String get usageProhibitedUseTitle;

  /// No description provided for @usageProhibitedUseBody.
  ///
  /// In en, this message translates to:
  /// **'You must not use the service for illegal or fraudulent activities, access other clinics\' data, bypass subscription limits, reverse engineer the system, resell the service, or introduce malicious software.'**
  String get usageProhibitedUseBody;

  /// No description provided for @usageUserResponsibilitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'User Responsibilities'**
  String get usageUserResponsibilitiesTitle;

  /// No description provided for @usageUserResponsibilitiesBody.
  ///
  /// In en, this message translates to:
  /// **'Users are responsible for protecting their login credentials, ensuring the accuracy of medical and financial data entered into the system, obtaining patient consent when required, and ensuring staff operate within assigned roles.'**
  String get usageUserResponsibilitiesBody;

  /// No description provided for @usageContractsBillingTitle.
  ///
  /// In en, this message translates to:
  /// **'Contracts, Billing and Payments'**
  String get usageContractsBillingTitle;

  /// No description provided for @usageContractsBillingBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK allows clinics to record contract-based visits where pricing and payment timing may differ from standard visits. Clinics are responsible for defining contract terms, invoices, and partial payments. ProKliniK records financial operations but is not a financial authority or payment processor.'**
  String get usageContractsBillingBody;

  /// No description provided for @usageSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription and Access'**
  String get usageSubscriptionTitle;

  /// No description provided for @usageSubscriptionBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK operates on a subscription basis. If a subscription expires, system access may be restricted or suspended. Limited read-only access may be granted during a grace period.'**
  String get usageSubscriptionBody;

  /// No description provided for @usageTerminationTitle.
  ///
  /// In en, this message translates to:
  /// **'Termination'**
  String get usageTerminationTitle;

  /// No description provided for @usageTerminationBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK reserves the right to suspend or terminate accounts that violate this policy or pose legal or security risks.'**
  String get usageTerminationBody;

  /// No description provided for @usageDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical Disclaimer'**
  String get usageDisclaimerTitle;

  /// No description provided for @usageDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK is an administrative software tool and does not provide medical advice, diagnosis, or treatment. All medical responsibility remains with licensed healthcare professionals.'**
  String get usageDisclaimerBody;

  /// No description provided for @privacyRolesTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal Roles'**
  String get privacyRolesTitle;

  /// No description provided for @privacyRolesBody.
  ///
  /// In en, this message translates to:
  /// **'The clinic acts as the Data Controller while ProKliniK acts as the Data Processor. Data processing occurs according to clinic instructions and applicable laws.'**
  String get privacyRolesBody;

  /// No description provided for @privacyCollectedDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Information We Collect'**
  String get privacyCollectedDataTitle;

  /// No description provided for @privacyCollectedDataBody.
  ///
  /// In en, this message translates to:
  /// **'We may collect clinic information, user account details, patient administrative and medical records entered by the clinic, financial records, and system logs for security and auditing.'**
  String get privacyCollectedDataBody;

  /// No description provided for @privacyUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'How We Use Data'**
  String get privacyUsageTitle;

  /// No description provided for @privacyUsageBody.
  ///
  /// In en, this message translates to:
  /// **'Data is used to operate the system, manage access permissions, generate reports and invoices, maintain backups, and improve system reliability and security.'**
  String get privacyUsageBody;

  /// No description provided for @privacySharingTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Sharing'**
  String get privacySharingTitle;

  /// No description provided for @privacySharingBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK does not sell patient data. Information may only be disclosed if legally required or processed by infrastructure providers under strict confidentiality obligations.'**
  String get privacySharingBody;

  /// No description provided for @privacySecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Security and Storage'**
  String get privacySecurityTitle;

  /// No description provided for @privacySecurityBody.
  ///
  /// In en, this message translates to:
  /// **'ProKliniK uses encrypted connections, logical tenant isolation, role-based permissions, and periodic backups to protect stored data.'**
  String get privacySecurityBody;

  /// No description provided for @privacyRetentionTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Retention'**
  String get privacyRetentionTitle;

  /// No description provided for @privacyRetentionBody.
  ///
  /// In en, this message translates to:
  /// **'Data is retained during the active subscription period and for a limited grace period after expiration. Clinics may request data export or deletion where legally permitted.'**
  String get privacyRetentionBody;

  /// No description provided for @privacyRightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Rights'**
  String get privacyRightsTitle;

  /// No description provided for @privacyRightsBody.
  ///
  /// In en, this message translates to:
  /// **'Clinics may request access, correction, deletion, or export of their stored data depending on applicable legal requirements.'**
  String get privacyRightsBody;

  /// No description provided for @privacyLiabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Service Availability and Liability'**
  String get privacyLiabilityTitle;

  /// No description provided for @privacyLiabilityBody.
  ///
  /// In en, this message translates to:
  /// **'The service is provided on an as-is basis without guarantees of uninterrupted availability. Liability is limited to the maximum extent permitted by law.'**
  String get privacyLiabilityBody;

  /// No description provided for @policyContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get policyContactTitle;

  /// No description provided for @policyContactBody.
  ///
  /// In en, this message translates to:
  /// **'For questions regarding these policies, please contact ProKliniK support through official channels.'**
  String get policyContactBody;

  /// No description provided for @selectVisitAndAmount.
  ///
  /// In en, this message translates to:
  /// **'Select Visit And Amount'**
  String get selectVisitAndAmount;

  /// No description provided for @pickVisit.
  ///
  /// In en, this message translates to:
  /// **'Pick Visit'**
  String get pickVisit;

  /// No description provided for @enterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Amount'**
  String get enterAmount;

  /// No description provided for @enterAmountForReturnOrCollection.
  ///
  /// In en, this message translates to:
  /// **'Enter Amount For Return Or Collection'**
  String get enterAmountForReturnOrCollection;

  /// No description provided for @addNewDoctorPromptMessageOne.
  ///
  /// In en, this message translates to:
  /// **'Kindly note that adding a new doctor user account to the system requires an additional subscription charge, as each doctor account is billed separately under the current pricing structure.'**
  String get addNewDoctorPromptMessageOne;

  /// No description provided for @addNewDoctorPromptMessageTwo.
  ///
  /// In en, this message translates to:
  /// **'Should you wish to proceed with creating the additional doctor account, please confirm and we will arrange the necessary subscription update accordingly.'**
  String get addNewDoctorPromptMessageTwo;

  /// No description provided for @referrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get referrals;

  /// No description provided for @pickReferral.
  ///
  /// In en, this message translates to:
  /// **'Pick Referral'**
  String get pickReferral;

  /// No description provided for @referredFrom.
  ///
  /// In en, this message translates to:
  /// **'Referred From'**
  String get referredFrom;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @preferredDate.
  ///
  /// In en, this message translates to:
  /// **'Preferred Date'**
  String get preferredDate;

  /// No description provided for @selectPreferredDate.
  ///
  /// In en, this message translates to:
  /// **'Select Preferred Date'**
  String get selectPreferredDate;

  /// No description provided for @notificationsNotAllowedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications Not Permitted'**
  String get notificationsNotAllowedTitle;

  /// No description provided for @notificationsNotAllowedMessage.
  ///
  /// In en, this message translates to:
  /// **'You Can Toggle The Notification Permission In The Application Settings To Recieve Push Notifications.'**
  String get notificationsNotAllowedMessage;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @howToToggleNotifications.
  ///
  /// In en, this message translates to:
  /// **'How To Toggle Notifications'**
  String get howToToggleNotifications;

  /// No description provided for @enterBookingDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Booking Details'**
  String get enterBookingDetails;

  /// No description provided for @enterPatientDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Patient Details'**
  String get enterPatientDetails;

  /// No description provided for @noAvailableDates.
  ///
  /// In en, this message translates to:
  /// **'No Available Dates'**
  String get noAvailableDates;

  /// No description provided for @entryNumber.
  ///
  /// In en, this message translates to:
  /// **'Entry Number'**
  String get entryNumber;

  /// No description provided for @entryNumberMessage.
  ///
  /// In en, this message translates to:
  /// **'Your selected slot is reserved for 10 minutes while you complete the booking confirmation.'**
  String get entryNumberMessage;

  /// No description provided for @bookingDetails.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetails;

  /// No description provided for @noBookingYet.
  ///
  /// In en, this message translates to:
  /// **'No Booking Yet'**
  String get noBookingYet;

  /// No description provided for @shareBookingLink.
  ///
  /// In en, this message translates to:
  /// **'Share Booking Link'**
  String get shareBookingLink;

  /// No description provided for @clinicalNotes.
  ///
  /// In en, this message translates to:
  /// **'Clinical Notes'**
  String get clinicalNotes;

  /// No description provided for @prescriptionItemsVisibility.
  ///
  /// In en, this message translates to:
  /// **'Prescription Items Visibility'**
  String get prescriptionItemsVisibility;

  /// No description provided for @errorFetchingVisits.
  ///
  /// In en, this message translates to:
  /// **'Error Fetching Visits'**
  String get errorFetchingVisits;

  /// No description provided for @noLogoFoundRecieptWillUseDefaultImage.
  ///
  /// In en, this message translates to:
  /// **'No Logo Found, Reciept Will Use Default Image.'**
  String get noLogoFoundRecieptWillUseDefaultImage;

  /// No description provided for @formTitleAlignment.
  ///
  /// In en, this message translates to:
  /// **'Form Title Alignment'**
  String get formTitleAlignment;

  /// No description provided for @formTextAlignment.
  ///
  /// In en, this message translates to:
  /// **'Form Text Alignment'**
  String get formTextAlignment;

  /// No description provided for @cannotOpenAVisitByAnotherDoctor.
  ///
  /// In en, this message translates to:
  /// **'Cannot Open A Visit That Was Attended By Another Doctor'**
  String get cannotOpenAVisitByAnotherDoctor;

  /// No description provided for @selectValue.
  ///
  /// In en, this message translates to:
  /// **'Select Value ...'**
  String get selectValue;

  /// No description provided for @addClinicalProgressNote.
  ///
  /// In en, this message translates to:
  /// **'Add Clinical Progress Note'**
  String get addClinicalProgressNote;

  /// No description provided for @noProgressNotesFound.
  ///
  /// In en, this message translates to:
  /// **'No Progress Notes Found'**
  String get noProgressNotesFound;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get editNote;

  /// No description provided for @deleteNote.
  ///
  /// In en, this message translates to:
  /// **'Delete Note'**
  String get deleteNote;

  /// No description provided for @deleteProgressNotePrompt.
  ///
  /// In en, this message translates to:
  /// **'Delete This Progress Note ? Are You Sure ?'**
  String get deleteProgressNotePrompt;

  /// No description provided for @cannotDeleteAnOldProgressNote.
  ///
  /// In en, this message translates to:
  /// **'Can Delete A Progress Note On The Day Of The Visit Only'**
  String get cannotDeleteAnOldProgressNote;

  /// No description provided for @previousVisit.
  ///
  /// In en, this message translates to:
  /// **'Previous Visit'**
  String get previousVisit;

  /// No description provided for @completeVisit.
  ///
  /// In en, this message translates to:
  /// **'Complete Visit'**
  String get completeVisit;

  /// No description provided for @errorEndingVisit.
  ///
  /// In en, this message translates to:
  /// **'Error Ending Visit.'**
  String get errorEndingVisit;

  /// No description provided for @noDrugsWerePrescribed.
  ///
  /// In en, this message translates to:
  /// **'No Drugs Were Prescribed.'**
  String get noDrugsWerePrescribed;

  /// No description provided for @noLabsWereRequested.
  ///
  /// In en, this message translates to:
  /// **'No Labs Were Requested.'**
  String get noLabsWereRequested;

  /// No description provided for @noRadsWereRequested.
  ///
  /// In en, this message translates to:
  /// **'No Rads Were Requested.'**
  String get noRadsWereRequested;

  /// No description provided for @noProceduresWerePerformed.
  ///
  /// In en, this message translates to:
  /// **'No Procedures Were Performed.'**
  String get noProceduresWerePerformed;

  /// No description provided for @allContracts.
  ///
  /// In en, this message translates to:
  /// **'All Contracts'**
  String get allContracts;

  /// No description provided for @selectContractType.
  ///
  /// In en, this message translates to:
  /// **'Select Contract Type'**
  String get selectContractType;

  /// No description provided for @contractInformation.
  ///
  /// In en, this message translates to:
  /// **'Contract Information'**
  String get contractInformation;

  /// No description provided for @contract.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get contract;

  /// No description provided for @shift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shift;

  /// No description provided for @savePrescriptionConfigurationForDevice.
  ///
  /// In en, this message translates to:
  /// **'Save Prescription Configuration For Device'**
  String get savePrescriptionConfigurationForDevice;

  /// No description provided for @toggleRegularView.
  ///
  /// In en, this message translates to:
  /// **'Toggle Regular View'**
  String get toggleRegularView;

  /// No description provided for @diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis'**
  String get diagnosis;

  /// No description provided for @visitOverview.
  ///
  /// In en, this message translates to:
  /// **'Visit Overview'**
  String get visitOverview;

  /// No description provided for @availableOnlyOnLargeScreens.
  ///
  /// In en, this message translates to:
  /// **'This Page Is Available Only On Large Screens (Tablet / Desktop)'**
  String get availableOnlyOnLargeScreens;

  /// No description provided for @presets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get presets;

  /// No description provided for @saveSelection.
  ///
  /// In en, this message translates to:
  /// **'Save Selection'**
  String get saveSelection;

  /// No description provided for @newPreset.
  ///
  /// In en, this message translates to:
  /// **'New Preset'**
  String get newPreset;

  /// No description provided for @addNewLabsPreset.
  ///
  /// In en, this message translates to:
  /// **'Add New Labs Preset'**
  String get addNewLabsPreset;

  /// No description provided for @addNewRadsPreset.
  ///
  /// In en, this message translates to:
  /// **'Add New Rads Preset'**
  String get addNewRadsPreset;

  /// No description provided for @addNewDrugsPreset.
  ///
  /// In en, this message translates to:
  /// **'Add New Drugs Preset'**
  String get addNewDrugsPreset;

  /// No description provided for @enterTitleForPreset.
  ///
  /// In en, this message translates to:
  /// **'Enter Title For Preset'**
  String get enterTitleForPreset;

  /// No description provided for @labs.
  ///
  /// In en, this message translates to:
  /// **'Labs'**
  String get labs;

  /// No description provided for @rads.
  ///
  /// In en, this message translates to:
  /// **'Rads'**
  String get rads;

  /// No description provided for @drugs.
  ///
  /// In en, this message translates to:
  /// **'Drugs'**
  String get drugs;

  /// No description provided for @presetTitle.
  ///
  /// In en, this message translates to:
  /// **'Preset Title'**
  String get presetTitle;

  /// No description provided for @deletePresetPrompt.
  ///
  /// In en, this message translates to:
  /// **'Confirm Deleting This Preset ? This Action Cannot Be Reversed ?'**
  String get deletePresetPrompt;

  /// No description provided for @todayVisit.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Visit'**
  String get todayVisit;

  /// No description provided for @firstVisit.
  ///
  /// In en, this message translates to:
  /// **'First Visit'**
  String get firstVisit;

  /// No description provided for @visitNumber.
  ///
  /// In en, this message translates to:
  /// **'Visit Number'**
  String get visitNumber;

  /// No description provided for @totalVisits.
  ///
  /// In en, this message translates to:
  /// **'Total Visits'**
  String get totalVisits;

  /// No description provided for @noDiagnosisRecorded.
  ///
  /// In en, this message translates to:
  /// **'No Diagnosis Recorded'**
  String get noDiagnosisRecorded;

  /// No description provided for @editDrugInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Drug Info'**
  String get editDrugInfo;

  /// No description provided for @editDrugDose.
  ///
  /// In en, this message translates to:
  /// **'Edit Drug Dose'**
  String get editDrugDose;

  /// No description provided for @enterDrugDoseAsPerPrescription.
  ///
  /// In en, this message translates to:
  /// **'Enter Drug Dose As Per Prescription'**
  String get enterDrugDoseAsPerPrescription;

  /// No description provided for @pickPatientContract.
  ///
  /// In en, this message translates to:
  /// **'Pick Patient Contract'**
  String get pickPatientContract;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @bkStatus.
  ///
  /// In en, this message translates to:
  /// **'Transaction Status'**
  String get bkStatus;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
