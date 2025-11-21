import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../colors.dart';
import '../core/routes.dart';


class SplashLogoPage extends StatefulWidget {
const SplashLogoPage({super.key});


@override
State<SplashLogoPage> createState() => _SplashLogoPageState();
}


class _SplashLogoPageState extends State<SplashLogoPage> {
@override
void initState() {
super.initState();
	_navigateFromSplash();
}

	Future<void> _navigateFromSplash() async {
		final prefs = await SharedPreferences.getInstance();
		final seen = prefs.getBool('seenOnboarding') ?? false;
		await Future.delayed(const Duration(seconds: 2));
		if (!mounted) return;
		if (seen) {
			Routes.replaceWithWelcome(context);
		} else {
			Routes.replaceWithOnboarding(context);
		}
	}


@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: AppColors.white,
body: Center(
child: Image.asset(
"assets/images/app_logo.png",
width: 150,
),
),
);
}
}