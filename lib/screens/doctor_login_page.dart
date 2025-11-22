// import 'package:flutter/material.dart';
// import '../colors.dart';

// class DoctorLoginPage extends StatelessWidget {
//   const DoctorLoginPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text("سجل دخول الى 'دكتور'"),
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
//               onPressed: () => Navigator.pushNamed(context, "/doctor_profile_completion"),
//               style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
//               child: const Text("تسجيل الدخول"),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pushNamed(context, "/doctor_register"),
//               child: const Text("ليس لدي حساب؟ سجل الآن"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
