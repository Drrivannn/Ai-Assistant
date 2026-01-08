import 'package:ai_assistant_project/helper/pref.dart';
import 'package:ai_assistant_project/screen/auth/login_screen.dart';
import 'package:ai_assistant_project/screen/dashboard_screen.dart';
import 'package:ai_assistant_project/screen/oboarding_screen.dart';
import 'package:ai_assistant_project/screen/splash_screen.dart';
import 'package:ai_assistant_project/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthWrapper extends StatefulWidget {
  final bool showSplash;
  const AuthWrapper({super.key, this.showSplash = true});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  // Initially show splash
  late bool _showSplash;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.showSplash;

    // Only start timer if we are showing splash
    if (_showSplash) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _showSplash = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Show Splash Screen while timer is running
    if (_showSplash) {
      return const SplashScreen();
    }

    final authService = Get.find<AuthService>();

    return Obx(() {
      // Access observable first to register the listener
      final user = authService.firebaseUser.value;

      // 2. Check for Onboarding preference
      if (Pref.showOnboarding) {
        return const OboardingScreen();
      }

      // 3. Check for Auth State
      if (user != null) {
        return const DashboardScreen();
      } else {
        return const LoginScreen();
      }
    });
  }
}
