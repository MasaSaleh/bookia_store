import 'package:flutter/material.dart';

import '../theme/app_palette.dart';
import 'app_back_button.dart';

class FormPage extends StatelessWidget {
  const FormPage({
    super.key,
    required this.title,
    this.subtitle,
    this.centerTitle = false,
    required this.children,
    required this.bottom,
  });

  final String title;
  final String? subtitle;
  final bool centerTitle;
  final List<Widget> children;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  crossAxisAlignment: centerTitle
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: AppBackButton(),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      title,
                      textAlign:
                          centerTitle ? TextAlign.center : TextAlign.start,
                      style: TextStyle(
                        fontSize: 30,
                        height: 1.3,
                        letterSpacing: -0.3,
                        color: context.palette.text,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: context.palette.hint,
                        ),
                      ),
                    ],
                    const SizedBox(height: 32),
                    ...children,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
              child: bottom,
            ),
          ],
        ),
      ),
    );
  }
}
