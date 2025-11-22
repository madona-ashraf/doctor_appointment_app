// import 'package:flutter/material.dart';

// class PatientRegisterPage extends StatefulWidget {
//   const PatientRegisterPage({super.key});

//   @override
//   State<PatientRegisterPage> createState() => _PatientRegisterPageState();
// }

// class _PatientRegisterPageState extends State<PatientRegisterPage> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final TextEditingController nameController = TextEditingController();

//   bool _obscureText = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xff008EA0),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           "إنشاء حساب المريض",
//           style: TextStyle(color: Colors.white, fontSize: 20),
//         ),
//         centerTitle: true,
//       ),

//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             const SizedBox(height: 40),

//             /// Logo
//             Image.asset(
//               "assets/images/logo.png",
//               height: 110,
//             ),
//             const SizedBox(height: 10),

//             /// Full Name
//             _buildTextField(
//               controller: nameController,
//               hint: "الاسم الكامل",
//               icon: Icons.person,
//             ),

//             const SizedBox(height: 15),

//             /// Email
//             _buildTextField(
//               controller: emailController,
//               hint: "البريد الإلكتروني",
//               icon: Icons.email_outlined,
//             ),

//             const SizedBox(height: 15),

//             /// Password
//             _buildTextField(
//               controller: passwordController,
//               hint: "كلمة المرور",
//               icon: Icons.lock_outline,
//               isPassword: true,
//             ),

//             const SizedBox(height: 30),

//             /// Register Button
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xff008EA0),
//                 ),
//                 onPressed: () {},
//                 child: const Text(
//                   "إنشاء حساب",
//                   style: TextStyle(fontSize: 18, color: Colors.white),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// Already have account
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Text("لديك حساب بالفعل؟ "),
//                 GestureDetector(
//                   onTap: () => Navigator.pop(context),
//                   child: const Text(
//                     "تسجيل الدخول",
//                     style: TextStyle(
//                       color: Color(0xff008EA0),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     bool isPassword = false,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword ? _obscureText : false,
//       textAlign: TextAlign.right,
//       decoration: InputDecoration(
//         hintText: hint,
//         prefixIcon: Icon(icon),
//         suffixIcon: isPassword
//             ? IconButton(
//                 icon: Icon(
//                   _obscureText ? Icons.visibility_off : Icons.visibility,
//                 ),
//                 onPressed: () =>
//                     setState(() => _obscureText = !_obscureText),
//               )
//             : null,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//     );
//   }
// }
