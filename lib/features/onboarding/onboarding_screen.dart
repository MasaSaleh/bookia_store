import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_assets.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_logo.dart';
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
          if (context.isDark)
            Container(color: Colors.black.withValues(alpha: 0.6)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                children: [
                  const SizedBox(height: 90),
                  const AppLogo(),
                  const SizedBox(height: 14),
                  Text(
                    'Order Your Book Now!',
                    style: TextStyle(fontSize: 18, color: context.palette.text),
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
                    backgroundColor: context.palette.surface,
                    textColor: context.palette.text,
                    borderColor: context.palette.text,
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
