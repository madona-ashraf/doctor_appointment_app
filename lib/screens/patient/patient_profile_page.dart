import 'package:flutter/material.dart';
import '../../colors.dart';

class PatientProfilePage extends StatelessWidget {
  const PatientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text('الملف الشخصي', style: TextStyle(fontFamily: 'Cairo')),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('صفحة الملف الشخصي', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
