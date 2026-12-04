import 'package:flutter/material.dart';

import '../theme/app_palette.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap ?? () => Navigator.maybePop(context),
      child: Container(
        width: 41,
        height: 41,
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.palette.border),
        ),
        child: Icon(
          Icons.arrow_back_ios_new,
          size: 18,
          color: context.palette.text,
        ),
      ),
    );
  }
}
