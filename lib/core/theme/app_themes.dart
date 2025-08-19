// lib/core/theme/app_themes.dart
import 'package:flutter/material.dart';
import 'package:habitly_project_complete/core/constants/colors.dart';

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.bgLight,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    // Use ColorScheme.fromSeed and set brightness explicitly to avoid mismatch
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary, brightness: Brightness.light),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.bgDark,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary, brightness: Brightness.dark),
  );
}
