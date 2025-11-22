// import 'package:doctor_appointment_app/colors.dart';
// import 'package:flutter/material.dart';
// import 'package:doctor_appointment_app/screens/complete_registration_page.dart';

// class PatientRegisterPage extends StatelessWidget {
//   const PatientRegisterPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text("حساب جديد مريض", style: TextStyle(fontFamily: "Cairo")),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             const TextField(decoration: InputDecoration(labelText: "الاسم")),
//             const TextField(decoration: InputDecoration(labelText: "البريد الإلكتروني")),
//             const TextField(obscureText: true, decoration: InputDecoration(labelText: "كلمة المرور")),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () => Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const CompleteRegistrationPage()),
//               ),
//               style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
//               child: const Text("تسجيل حساب", style: TextStyle(fontFamily: "Cairo")),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
