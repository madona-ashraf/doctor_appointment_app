// import 'package:doctor_appointment_app/colors.dart';
// import 'package:flutter/material.dart';

// class PatientLoginPage extends StatelessWidget {
//   const PatientLoginPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text("تسجيل دخول مريض", style: TextStyle(fontFamily: "Cairo")),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             const TextField(decoration: InputDecoration(labelText: "البريد الإلكتروني")),
//             const TextField(obscureText: true, decoration: InputDecoration(labelText: "كلمة المرور")),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () => Navigator.pushNamed(context, "/patient_register"),
//               style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
//               child: const Text("تسجيل الدخول", style: TextStyle(fontFamily: "Cairo")),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
