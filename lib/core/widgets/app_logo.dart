import 'package:flutter/material.dart';

import '../theme/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_palette.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    if (!context.isDark) return Image.asset(AppAssets.logo, width: 210);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.menu_book_rounded,
          size: 52,
          color: AppColors.primaryColor,
        ),
        const SizedBox(width: 8),
        Text(
          'Bookia',
          style: TextStyle(fontSize: 48, color: context.palette.text),
        ),
      ],
    );
  }
}
