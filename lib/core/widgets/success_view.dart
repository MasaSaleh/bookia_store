import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_palette.dart';
import 'app_text_button.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({
    super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.onPressed,
  });

  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              const Spacer(flex: 2),
              const Icon(Icons.verified, size: 150, color: Color(0xFF1BC47D)),
              const SizedBox(height: 30),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  color: context.palette.text,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: GoogleFonts.nunitoSans(
                  fontSize: 17,
                  height: 1.5,
                  color: context.palette.subText,
                ),
              ),
              const SizedBox(height: 50),
              AppTextButton(text: buttonText, fontSize: 20, onPressed: onPressed),
              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }
}
