import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'add_event_screen.dart';
import 'event_details_screen.dart';
import 'forget_password_screen.dart';
import 'home_screen.dart';
import 'login_screen.dart';
import 'onboarding_screen.dart';
import 'personalize_screen.dart';
import 'profile_screen.dart';
import 'register_screen.dart';
import 'splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>();

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');

  void toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void toggleLanguage(bool isEnglish) {
    setState(() {
      _locale = isEnglish ? const Locale('en') : const Locale('ar');
    });
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isEnglish => _locale.languageCode == 'en';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Evently',
      themeMode: _themeMode,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF2F5F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5669FF),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101828),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5669FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        PersonalizeScreen.routeName: (context) => const PersonalizeScreen(),
        OnboardingScreen.routeName: (context) => const OnboardingScreen(),
        LoginScreen.routeName: (context) => const LoginScreen(),
        RegisterScreen.routeName: (context) => const RegisterScreen(),
        ForgetPasswordScreen.routeName: (context) => const ForgetPasswordScreen(),
        AddEventScreen.routeName: (context) => const AddEventScreen(),
        EventDetailsScreen.routeName: (context) => const EventDetailsScreen(),
        ProfileScreen.routeName: (context) => const ProfileScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
      },
    );
  }
}
