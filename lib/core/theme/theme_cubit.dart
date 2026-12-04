import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/cache_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit()
      : super(CacheHelper.isDarkMode ? ThemeMode.dark : ThemeMode.light);

  bool get isDark => state == ThemeMode.dark;

  Future<void> toggle() async {
    final dark = !isDark;
    emit(dark ? ThemeMode.dark : ThemeMode.light);
    await CacheHelper.setDarkMode(dark);
  }
}
