import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_palette.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(Brightness.light, AppPalette.light);

  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette palette) {
    final base = ThemeData(brightness: brightness);
    return base.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: brightness,
        primary: AppColors.primaryColor,
        surface: palette.surface,
      ),
      scaffoldBackgroundColor: palette.background,
      textTheme: GoogleFonts.dmSerifDisplayTextTheme(base.textTheme).apply(
        bodyColor: palette.text,
        displayColor: palette.text,
      ),
      dialogTheme: DialogThemeData(backgroundColor: palette.surface),
      extensions: [palette],
    );
  }
}
