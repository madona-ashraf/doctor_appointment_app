import 'package:doctor_appointment_app/models/user_type.dart';
import 'package:doctor_appointment_app/screens/register_page.dart';
import 'package:flutter/material.dart';

class PatientRegisterPage extends StatelessWidget {
  const PatientRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RegisterPage(userType: UserType.patient);
  }
}
