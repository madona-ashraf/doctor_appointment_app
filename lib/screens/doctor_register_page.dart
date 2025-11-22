// import 'package:flutter/material.dart';
// import '../colors.dart';

// class DoctorRegisterPage extends StatelessWidget {
//   const DoctorRegisterPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text("سجل حساب جديد لـ 'دكتور'", style: TextStyle(fontFamily: "Cairo")),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             const TextField(
//               decoration: InputDecoration(labelText: "الاسم"),
//             ),
//             const TextField(
//               decoration: InputDecoration(labelText: "البريد الإلكتروني"),
//             ),
//             const TextField(
//               obscureText: true,
//               decoration: InputDecoration(labelText: "كلمة المرور"),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
//               child: const Text("تسجيل حساب", style: TextStyle(fontFamily: "Cairo")),
//             ),
//             TextButton(
//               onPressed: () => Navigator.pushNamed(context, "/doctor_login"),
//               child: const Text("لدي حساب؟ سجل دخول", style: TextStyle(fontFamily: "Cairo")),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
