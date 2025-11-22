// import '../../../colors.dart';
// import 'package:flutter/material.dart';

// class PatientProfilePage extends StatelessWidget {
//   const PatientProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.maybePop(context),
//         ),
//         title: const Text("الملف الشخصي", style: TextStyle(fontFamily: "Cairo")),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             const CircleAvatar(radius: 48, backgroundColor: AppColors.gray),
//             const SizedBox(height: 12),
//             const Text('اسم المستخدم', style: TextStyle(fontSize: 20, fontFamily: 'Cairo')),
//             const SizedBox(height: 8),
//             const Text("مرحباً بك", style: TextStyle(fontSize: 16, fontFamily: "Cairo")),
//             const SizedBox(height: 16),
//             ListTile(
//               leading: const Icon(Icons.email_outlined),
//               title: const Text('user@example.com'),
//             ),
//             ListTile(
//               leading: const Icon(Icons.phone),
//               title: const Text('+20 0123 456 789'),
//             ),
//             const SizedBox(height: 16),
//             const Divider(),
//             const SizedBox(height: 12),
//             TextField(decoration: const InputDecoration(labelText: "العمر")),
//             const SizedBox(height: 8),
//             TextField(decoration: const InputDecoration(labelText: "النوع")),
//             const SizedBox(height: 8),
//             TextField(decoration: const InputDecoration(labelText: "العنوان")),
//             const SizedBox(height: 8),
//             TextField(decoration: const InputDecoration(labelText: "رقم الهاتف")),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
//                   child: const Text('تعديل الملف', style: TextStyle(fontFamily: 'Cairo')),
//                 ),
//                 const SizedBox(width: 12),
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
//                   child: const Text('حفظ البيانات', style: TextStyle(fontFamily: 'Cairo')),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
