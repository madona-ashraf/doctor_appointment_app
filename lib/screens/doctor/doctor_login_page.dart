import 'package:flutter/material.dart';
import '../login_page.dart';
import '../../models/user_type.dart';

class DoctorLoginPage extends StatelessWidget {
  const DoctorLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginPage(userType: UserType.doctor);
  }
}
