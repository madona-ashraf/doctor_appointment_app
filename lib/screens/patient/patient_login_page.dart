import 'package:flutter/material.dart';
import '../login_page.dart';
import '../../models/user_type.dart';

class PatientLoginPage extends StatelessWidget {
  const PatientLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginPage(userType: UserType.patient);
  }
}
