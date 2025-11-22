
import 'package:doctor_appointment_app/screens/patient/patient_login_page.dart';
import 'package:doctor_appointment_app/screens/patient/patient_profile_page.dart';
import 'package:doctor_appointment_app/screens/patient/patient_register_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// Core
import 'core/routes.dart';

// Splash & Onboarding
import 'screens/splash_logo_page.dart';
import 'screens/welcome_page.dart';
import 'screens/onboarding1.dart';
import 'screens/onboarding2.dart';
import 'screens/onboarding3.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Firebase Error: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: "Cairo"),

      // First Screen
      home: const SplashLogoPage(),

      // ============================
      // ROUTES
      // ============================
      routes: {
        // Splash + Welcome + Onboarding
        Routes.welcome: (_) => const WelcomePage(),
        Routes.onboarding1: (_) => const OnboardingPage1(),
        Routes.onboarding2: (_) => const OnboardingPage2(),
        Routes.onboarding3: (_) => const OnboardingPage3(),

        // Doctor Routes
        

        // Patient Routes
        Routes.patientLogin: (_) => const PatientLoginPage(),
        Routes.patientRegister: (_) => const PatientRegisterPage(),
        Routes.patientProfile: (_) => const PatientProfilePage(),
      },
    );
  }
}
