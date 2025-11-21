import 'package:flutter/material.dart';
import '../colors.dart';
import '../core/routes.dart';

class OnboardingPage1 extends StatelessWidget {
	const OnboardingPage1({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: AppColors.white,
			appBar: AppBar(
				backgroundColor: Colors.transparent,
				elevation: 0,
				leading: IconButton(
					icon: const Icon(Icons.arrow_back, color: AppColors.primary),
					onPressed: () => Routes.maybePop(context),
				),
			),
			body: Padding(
				padding: const EdgeInsets.all(24.0),
				child: Column(
					mainAxisAlignment: MainAxisAlignment.center,
					children: [
						Image.asset(
							"assets/images/onboard_secure.png",
							height: 250,
						),

						const SizedBox(height: 30),

					const Text(
						"آمن وسري",
						style: TextStyle(
							color: AppColors.primary,
							fontSize: 26,
							fontWeight: FontWeight.bold,
						),
					),

						const SizedBox(height: 12),

						const Text(
							"كل بياناتك في خصوصية تامة حماية لملفك الطبي.",
							textAlign: TextAlign.center,
							style: TextStyle(fontSize: 16),
						),

						const SizedBox(height: 60),

						ElevatedButton(
							onPressed: () => Routes.push(context, Routes.onboarding2),
							style: ElevatedButton.styleFrom(
								backgroundColor: AppColors.primary,
								minimumSize: const Size(double.infinity, 50),
								shape: RoundedRectangleBorder(
									borderRadius: BorderRadius.circular(16),
								),
							),
							child: const Text(
								"التالي",
								style: TextStyle(color: Colors.white, fontSize: 20),
							),
						)
					],
				),
			),
		);
	}
}