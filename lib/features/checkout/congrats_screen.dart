import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/widgets/success_view.dart';

class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SuccessView(
      title: 'SUCCESS!',
      message:
          'Your order will be delivered soon.\nThank you for choosing our app!',
      buttonText: 'Back To Home',
      onPressed: () => Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.homeScreen,
        (route) => false,
      ),
    );
  }
}
