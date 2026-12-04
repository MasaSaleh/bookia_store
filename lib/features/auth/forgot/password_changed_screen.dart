import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/success_view.dart';

class PasswordChangedScreen extends StatelessWidget {
  const PasswordChangedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SuccessView(
      title: 'Password Changed!',
      message: 'Your password has been changed successfully.',
      buttonText: 'Back to Login',
      onPressed: () => Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.loginScreen,
        (route) => route.settings.name == AppRoutes.onBoardingScreen,
      ),
    );
  }
}
