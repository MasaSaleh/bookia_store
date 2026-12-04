import 'package:flutter/material.dart';

import '../../core/helpers/cache_helper.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_palette.dart';
import '../../core/widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(
        context,
        CacheHelper.isLoggedIn
            ? AppRoutes.homeScreen
            : AppRoutes.onBoardingScreen,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLogo(),
            const SizedBox(height: 14),
            Text(
              'Order Your Book Now!',
              style: TextStyle(fontSize: 18, color: context.palette.text),
            ),
          ],
        ),
      ),
    );
  }
}
