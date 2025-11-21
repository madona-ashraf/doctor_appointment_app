import 'package:flutter/material.dart';
import '../models/user_type.dart';

class Routes {
  Routes._(); // Prevent creating an instance

  // ============================
  // Route Names
  // ============================
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String onboarding1 = '/on1';
  static const String onboarding2 = '/on2';
  static const String onboarding3 = '/on3';

  // Doctor
  static const String doctorLogin = '/doctor_login';
  static const String doctorRegister = '/doctor_register';

  // Patient
  static const String patientLogin = '/patient_login';
  static const String patientRegister = '/patient_register';
  static const String patientProfile = '/patient_profile';

  static const String patientMain = '/patient_main';

  // ============================
  // Navigator Helpers
  // ============================

  /// Push page
  static Future<T?> push<T>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamed<T>(
      context,
      routeName,
      arguments: arguments,
    );
  }

  /// Push replacement
  static Future<T?> pushReplacement<T>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushReplacementNamed<T, Object?>(
      context,
      routeName,
      arguments: arguments,
    );
  }

  /// Remove old pages & push new
  static Future<T?> pushAndRemoveUntil<T>(
    BuildContext context,
    String routeName,
    bool Function(Route<dynamic>) predicate, {
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      context,
      routeName,
      predicate,
      arguments: arguments,
    );
  }

  static void pop<T>(BuildContext context, [T? result]) {
    Navigator.pop<T>(context, result);
  }

  static void maybePop<T>(BuildContext context, [T? result]) {
    Navigator.maybePop<T>(context, result);
  }

  // ============================
  // Shortcuts
  // ============================

  static Future<void> pushNextOnboarding(BuildContext context, int index) {
    final screens = [onboarding1, onboarding2, onboarding3];
    if (index < screens.length - 1) {
      return push(context, screens[index + 1]);
    }
    return Future.value();
  }

  static Future<void> pushLogin(BuildContext context, UserType userType) {
    final route =
        userType == UserType.doctor ? doctorLogin : patientLogin;

    return push(context, route);
  }

  static Future<void> pushHome(BuildContext context, UserType userType) {
    // You can change it later
    return pushAndRemoveUntil(
      context,
      patientProfile,
      (route) => false,
      arguments: userType,
    );
  }

  static Future<void> replaceWithWelcome(BuildContext context) {
    return pushReplacement(context, welcome);
  }

  static Future<void> replaceWithOnboarding(BuildContext context) {
    return pushReplacement(context, onboarding1);
  }
}
