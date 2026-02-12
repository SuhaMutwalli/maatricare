import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:maatricare/l10n/app_localizations.dart';

// MODELS
import 'models/user_model.dart';
import 'models/mother_profile.dart';
import 'models/maternal_checkup.dart';

// SERVICES
import 'services/hive_service.dart';

// SCREENS
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/new_checkup_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/language_screen.dart';
import 'screens/register_mother_screen.dart';
import 'screens/select_mother_screen.dart';
import 'screens/mother_cards_screen.dart';
import 'screens/new_vital_checkup_screen.dart';
import 'screens/risk_prediction_screen.dart';
import 'screens/mother_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔥 Firebase Initialization
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  /// 🔥 Hive Initialization
  await Hive.initFlutter();

  /// 🔥 Register Hive Adapters (Safe Registration)
  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(AppUserAdapter());
  }

  if (!Hive.isAdapterRegistered(2)) {
    Hive.registerAdapter(MotherProfileAdapter());
  }

  if (!Hive.isAdapterRegistered(3)) {
    Hive.registerAdapter(MaternalCheckupAdapter());
  }

  /// 🔥 Open Hive Boxes
  await Hive.openBox(HiveService.appBox);
  await Hive.openBox<AppUser>(HiveService.usersBox);
  await Hive.openBox<MotherProfile>(HiveService.mothersBox);
  await Hive.openBox<MaternalCheckup>('checkupsBox');

  runApp(const MaatricareApp());
}

class MaatricareApp extends StatefulWidget {
  const MaatricareApp({super.key});

  @override
  State<MaatricareApp> createState() => _MaatricareAppState();

  /// 🌍 Used to dynamically change language
  static void setLocale(BuildContext context, Locale newLocale) {
    final state =
        context.findAncestorStateOfType<_MaatricareAppState>();
    state?.changeLocale(newLocale);
  }
}

class _MaatricareAppState extends State<MaatricareApp> {
  Locale _locale = const Locale('en');

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  void _loadSavedLanguage() {
    final box = Hive.box(HiveService.appBox);
    final savedCode = box.get('selectedLanguage');

    if (savedCode != null && savedCode is String) {
      setState(() {
        _locale = Locale(savedCode);
      });
    }
  }

  void changeLocale(Locale newLocale) {
    setState(() {
      _locale = newLocale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maatricare',
      debugShowCheckedModeBanner: false,

      /// 🌍 Localization
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('mr'),
        Locale('kn'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      initialRoute: '/',

      /// 🔹 Static Routes
      routes: {
        '/': (context) => const SplashScreen(),
        '/language': (context) => const LanguageScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/new-checkup': (context) => const NewCheckupScreen(),

        // Dashboard Cards
        '/mother-list': (context) => const MotherListScreen(),
        '/reports': (context) => const ReportsScreen(),

        // Registration Flow
        '/register-mother': (context) =>
            const RegisterMotherScreen(),
        '/select-mother': (context) =>
            const SelectMotherScreen(),
      },

      /// Routes With Arguments
      onGenerateRoute: (settings) {

        /// Mother Profile Screen
        if (settings.name == '/mother-cards') {
          final mother =
              settings.arguments as MotherProfile;

          return MaterialPageRoute(
            builder: (_) =>
                MotherCardsScreen(mother: mother),
          );
        }

        /// Vital Checkup Screen
        if (settings.name == '/checkup-14') {
          final mother =
              settings.arguments as MotherProfile;

          return MaterialPageRoute(
            builder: (_) =>
                NewVitalCheckupScreen(mother: mother),
          );
        }

        /// Risk Result Screen (Mother + Checkup)
        if (settings.name == '/risk-result') {
          final args =
              settings.arguments as Map<String, dynamic>;

          final mother =
              args['mother'] as MotherProfile;

          final checkup =
              args['checkup'] as MaternalCheckup;

          return MaterialPageRoute(
            builder: (_) => RiskPredictionScreen(
              mother: mother,
              checkup: checkup,
            ),
          );
        }

        return null;
      },
    );
  }
}
