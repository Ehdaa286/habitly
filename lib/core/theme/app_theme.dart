import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary, brightness: Brightness.light),
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundLight,
  );

  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary, brightness: Brightness.dark),
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.backgroundDark,
  );
}
