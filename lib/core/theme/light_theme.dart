import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundLight,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    background: AppColors.backgroundLight,
    surface: AppColors.surfaceLight,
    error: AppColors.error,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.surfaceLight,
    foregroundColor: AppColors.textPrimaryLight,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: AppTextStyles.h3.copyWith(color: AppColors.textPrimaryLight),
  ),
  // cardTheme: const CardTheme(
  //   color: AppColors.surfaceLight,
  //   elevation: 0,
  //   shape: RoundedRectangleBorder(
  //     side: BorderSide(color: AppColors.borderLight, width: 1),
  //     borderRadius: BorderRadius.all(Radius.circular(12)),
  //   ),
  // ),
  dividerTheme: const DividerThemeData(
    color: AppColors.borderLight,
    thickness: 1,
    space: 1,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surfaceLight,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.borderLight),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.borderLight),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    labelStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
    hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPlaceholderLight),
  ),
  textTheme: TextTheme(
    headlineLarge: AppTextStyles.h1.copyWith(color: AppColors.textPrimaryLight),
    headlineMedium: AppTextStyles.h2.copyWith(color: AppColors.textPrimaryLight),
    titleLarge: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimaryLight),
    bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimaryLight),
    bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondaryLight),
    labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.textPrimaryLight),
  ),
);
