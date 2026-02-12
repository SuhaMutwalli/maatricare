import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
    Locale('mr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Maatricare'**
  String get appTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @workerId.
  ///
  /// In en, this message translates to:
  /// **'Worker ID'**
  String get workerId;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @phcLocality.
  ///
  /// In en, this message translates to:
  /// **'PHC Locality'**
  String get phcLocality;

  /// No description provided for @phcArea.
  ///
  /// In en, this message translates to:
  /// **'Service Area / Village'**
  String get phcArea;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Your Role'**
  String get role;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Language'**
  String get chooseLanguage;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Healthcare Worker Account'**
  String get createAccount;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get invalidCredentials;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @selectRoleError.
  ///
  /// In en, this message translates to:
  /// **'Please select your role'**
  String get selectRoleError;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @emergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency Assistance'**
  String get emergency;

  /// No description provided for @emergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency Call'**
  String get emergencyTitle;

  /// No description provided for @emergencyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Call 108 Ambulance?'**
  String get emergencyConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @startCheckup.
  ///
  /// In en, this message translates to:
  /// **'Start Checkup'**
  String get startCheckup;

  /// No description provided for @mothersList.
  ///
  /// In en, this message translates to:
  /// **'Mothers List'**
  String get mothersList;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @syncData.
  ///
  /// In en, this message translates to:
  /// **'Sync Data'**
  String get syncData;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @registerNewMother.
  ///
  /// In en, this message translates to:
  /// **'Register New Patient'**
  String get registerNewMother;

  /// No description provided for @registerNewMotherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create profile for first visit'**
  String get registerNewMotherSubtitle;

  /// No description provided for @selectExistingMother.
  ///
  /// In en, this message translates to:
  /// **'Select Existing Patient'**
  String get selectExistingMother;

  /// No description provided for @selectExistingMotherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Continue checkup for registered mother'**
  String get selectExistingMotherSubtitle;

  /// No description provided for @registerMother.
  ///
  /// In en, this message translates to:
  /// **'Register New Mother'**
  String get registerMother;

  /// No description provided for @motherName.
  ///
  /// In en, this message translates to:
  /// **'Mother Name'**
  String get motherName;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @guardianName.
  ///
  /// In en, this message translates to:
  /// **'Guardian Name'**
  String get guardianName;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @gravida.
  ///
  /// In en, this message translates to:
  /// **'Gravida (Total Pregnancies)'**
  String get gravida;

  /// No description provided for @parity.
  ///
  /// In en, this message translates to:
  /// **'Parity (Live Births)'**
  String get parity;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select LMP Date'**
  String get selectDate;

  /// No description provided for @motherAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Mother already registered'**
  String get motherAlreadyRegistered;

  /// No description provided for @searchMotherHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, phone or ID'**
  String get searchMotherHint;

  /// No description provided for @noMotherFound.
  ///
  /// In en, this message translates to:
  /// **'No mother found'**
  String get noMotherFound;

  /// No description provided for @motherDetails.
  ///
  /// In en, this message translates to:
  /// **'Mother Details'**
  String get motherDetails;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @editComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Edit feature coming soon'**
  String get editComingSoon;

  /// No description provided for @maatriId.
  ///
  /// In en, this message translates to:
  /// **'Patient ID'**
  String get maatriId;

  /// No description provided for @vitalCheckupTitle.
  ///
  /// In en, this message translates to:
  /// **'Maternal Vital Checkup'**
  String get vitalCheckupTitle;

  /// No description provided for @patientName.
  ///
  /// In en, this message translates to:
  /// **'Patient Name'**
  String get patientName;

  /// No description provided for @patientAge.
  ///
  /// In en, this message translates to:
  /// **'Patient Age'**
  String get patientAge;

  /// No description provided for @gestationalWeeks.
  ///
  /// In en, this message translates to:
  /// **'Gestational Age (Weeks)'**
  String get gestationalWeeks;

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get heightCm;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @hb.
  ///
  /// In en, this message translates to:
  /// **'Haemoglobin (g/dL)'**
  String get hb;

  /// No description provided for @systolicBP.
  ///
  /// In en, this message translates to:
  /// **'Systolic BP (mmHg)'**
  String get systolicBP;

  /// No description provided for @diastolicBP.
  ///
  /// In en, this message translates to:
  /// **'Diastolic BP (mmHg)'**
  String get diastolicBP;

  /// No description provided for @proteinuria.
  ///
  /// In en, this message translates to:
  /// **'Protein in Urine'**
  String get proteinuria;

  /// No description provided for @diabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get diabetes;

  /// No description provided for @abortion.
  ///
  /// In en, this message translates to:
  /// **'Number of Abortions'**
  String get abortion;

  /// No description provided for @methodOfConception.
  ///
  /// In en, this message translates to:
  /// **'Method of Conception'**
  String get methodOfConception;

  /// No description provided for @spontaneous.
  ///
  /// In en, this message translates to:
  /// **'Spontaneous'**
  String get spontaneous;

  /// No description provided for @ivf.
  ///
  /// In en, this message translates to:
  /// **'IVF'**
  String get ivf;

  /// No description provided for @pregnancyType.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy Type'**
  String get pregnancyType;

  /// No description provided for @singleton.
  ///
  /// In en, this message translates to:
  /// **'Singleton'**
  String get singleton;

  /// No description provided for @twins.
  ///
  /// In en, this message translates to:
  /// **'Twins'**
  String get twins;

  /// No description provided for @previousIllness.
  ///
  /// In en, this message translates to:
  /// **'Previous / Current Illness'**
  String get previousIllness;

  /// No description provided for @ongoingMedicine.
  ///
  /// In en, this message translates to:
  /// **'Ongoing Medication'**
  String get ongoingMedicine;

  /// No description provided for @chronicHabits.
  ///
  /// In en, this message translates to:
  /// **'Chronic Habits'**
  String get chronicHabits;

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

  /// No description provided for @predictRisk.
  ///
  /// In en, this message translates to:
  /// **'Predict Risk'**
  String get predictRisk;

  /// No description provided for @riskResult.
  ///
  /// In en, this message translates to:
  /// **'Risk Result'**
  String get riskResult;

  /// No description provided for @lowRisk.
  ///
  /// In en, this message translates to:
  /// **'Low Risk'**
  String get lowRisk;

  /// No description provided for @highRisk.
  ///
  /// In en, this message translates to:
  /// **'High Risk'**
  String get highRisk;

  /// No description provided for @checkupSaved.
  ///
  /// In en, this message translates to:
  /// **'Checkup Saved Successfully'**
  String get checkupSaved;

  /// No description provided for @backToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Back to Dashboard'**
  String get backToDashboard;

  /// No description provided for @trimesterLabel.
  ///
  /// In en, this message translates to:
  /// **'Trimester'**
  String get trimesterLabel;

  /// No description provided for @trimesterFirst.
  ///
  /// In en, this message translates to:
  /// **'1st Trimester'**
  String get trimesterFirst;

  /// No description provided for @trimesterSecond.
  ///
  /// In en, this message translates to:
  /// **'2nd Trimester'**
  String get trimesterSecond;

  /// No description provided for @trimesterThird.
  ///
  /// In en, this message translates to:
  /// **'3rd Trimester'**
  String get trimesterThird;

  /// No description provided for @proteinuriaLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein in Urine'**
  String get proteinuriaLabel;

  /// No description provided for @proteinNegative.
  ///
  /// In en, this message translates to:
  /// **'Negative'**
  String get proteinNegative;

  /// No description provided for @proteinTrace.
  ///
  /// In en, this message translates to:
  /// **'Trace'**
  String get proteinTrace;

  /// No description provided for @proteinPlus1.
  ///
  /// In en, this message translates to:
  /// **'+1'**
  String get proteinPlus1;

  /// No description provided for @proteinPlus2.
  ///
  /// In en, this message translates to:
  /// **'+2'**
  String get proteinPlus2;

  /// No description provided for @proteinPlus3.
  ///
  /// In en, this message translates to:
  /// **'+3'**
  String get proteinPlus3;

  /// No description provided for @diabetesLabel.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get diabetesLabel;

  /// No description provided for @conceptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Method of Conception'**
  String get conceptionLabel;

  /// No description provided for @fetusLabel.
  ///
  /// In en, this message translates to:
  /// **'Fetus Type'**
  String get fetusLabel;

  /// No description provided for @illnessLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous or Current Illness'**
  String get illnessLabel;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @hypertension.
  ///
  /// In en, this message translates to:
  /// **'Hypertension'**
  String get hypertension;

  /// No description provided for @thyroid.
  ///
  /// In en, this message translates to:
  /// **'Thyroid'**
  String get thyroid;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @ongoingMedicineLabel.
  ///
  /// In en, this message translates to:
  /// **'Ongoing Medicine'**
  String get ongoingMedicineLabel;

  /// No description provided for @habitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Chronic Habits'**
  String get habitsLabel;

  /// No description provided for @smoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking'**
  String get smoking;

  /// No description provided for @tobacco.
  ///
  /// In en, this message translates to:
  /// **'Tobacco'**
  String get tobacco;

  /// No description provided for @alcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get alcohol;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi', 'kn', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'hi': return AppLocalizationsHi();
    case 'kn': return AppLocalizationsKn();
    case 'mr': return AppLocalizationsMr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
