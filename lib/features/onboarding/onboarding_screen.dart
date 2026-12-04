import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_text_button.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.welcomeBg, fit: BoxFit.cover),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  const SizedBox(height: 90),
                  Image.asset(AppAssets.logo, width: 210),
                  const SizedBox(height: 14),
                  const Text(
                    'Order Your Book Now!',
                    style: TextStyle(fontSize: 18, color: AppColors.darkColor),
                  ),
                  const Spacer(),
                  AppTextButton(
                    text: 'Login',
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.loginScreen),
                  ),
                  const SizedBox(height: 15),
                  AppTextButton(
                    text: 'Register',
                    backgroundColor: AppColors.white,
                    textColor: AppColors.darkColor,
                    borderColor: AppColors.darkColor,
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.registerScreen),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
