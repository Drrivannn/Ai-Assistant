import 'package:ai_assistant_project/helper/pref.dart';
import 'package:ai_assistant_project/screen/auth/auth_wrapper.dart';
import 'package:ai_assistant_project/screen/auth/login_screen.dart';
import 'package:ai_assistant_project/screen/auth/register_screen.dart';
import 'package:ai_assistant_project/screen/dashboard_screen.dart';
import 'package:ai_assistant_project/screen/oboarding_screen.dart';
import 'package:ai_assistant_project/screen/splash_screen.dart';
import 'package:ai_assistant_project/services/auth_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'helper/global.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp();

  // Initialize Prefs
  await Pref.initialize();

  // Initialize AuthService
  Get.put(AuthService());

  // Force showing Status Bar and Navigation Bar
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,

      themeMode: Pref.isDarkMode ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFF8F9FD),
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFFF8F9FD),
          iconTheme: IconThemeData(color: Colors.black87, size: 26),
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF007AFF),
          primary: const Color(0xFF007AFF),
        ),
      ),

      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFF121212),
          iconTheme: IconThemeData(color: Colors.white, size: 26),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A84FF),
          brightness: Brightness.dark,
          primary: const Color(0xFF0A84FF),
          surface: const Color(0xFF121212),
        ),
      ),
      home: const AuthWrapper(), // Using AuthWrapper for auto-login handling
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
        GetPage(name: '/dashboard', page: () => const DashboardScreen()),
        GetPage(name: '/onboarding', page: () => const OboardingScreen()),
      ],
    );
  }
}
