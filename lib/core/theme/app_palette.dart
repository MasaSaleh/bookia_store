import 'package:flutter/material.dart';

class AppPalette extends ThemeExtension<AppPalette> {
  final Color background;
  final Color surface;
  final Color text;
  final Color subText;
  final Color hint;
  final Color border;
  final Color onPrimary;
  final Color avatar;

  const AppPalette({
    required this.background,
    required this.surface,
    required this.text,
    required this.subText,
    required this.hint,
    required this.border,
    required this.onPrimary,
    required this.avatar,
  });

  static const light = AppPalette(
    background: Color(0xFFF7F8F9),
    surface: Color(0xFFFFFFFF),
    text: Color(0xFF2F2F2F),
    subText: Color(0xFF6A707C),
    hint: Color(0xFF8391A1),
    border: Color(0xFFE8ECF4),
    onPrimary: Color(0xFFFFFFFF),
    avatar: Color(0xFFD9D9D9),
  );

  static const dark = AppPalette(
    background: Color(0xFF191A1C),
    surface: Color(0xFF242527),
    text: Color(0xFFF3EEE5),
    subText: Color(0xFFC0BDB6),
    hint: Color(0xFFAAA9A5),
    border: Color(0xFF414245),
    onPrimary: Color(0xFF191A1C),
    avatar: Color(0xFF414245),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? text,
    Color? subText,
    Color? hint,
    Color? border,
    Color? onPrimary,
    Color? avatar,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      text: text ?? this.text,
      subText: subText ?? this.subText,
      hint: hint ?? this.hint,
      border: border ?? this.border,
      onPrimary: onPrimary ?? this.onPrimary,
      avatar: avatar ?? this.avatar,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      text: Color.lerp(text, other.text, t)!,
      subText: Color.lerp(subText, other.subText, t)!,
      hint: Color.lerp(hint, other.hint, t)!,
      border: Color.lerp(border, other.border, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      avatar: Color.lerp(avatar, other.avatar, t)!,
    );
  }
}

extension PaletteContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
