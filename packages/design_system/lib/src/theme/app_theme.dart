import 'package:flutter/material.dart';

import 'package:design_system/src/tokens/app_colors.dart';
import 'package:design_system/src/tokens/app_typography.dart';

/// Builds [ThemeData] from [AppColors] and [AppTypography] tokens.
abstract final class AppTheme {
  static ThemeData light() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          secondary: AppColors.secondary,
          onSecondary: AppColors.onSecondary,
          error: AppColors.error,
          onError: AppColors.onError,
          surface: AppColors.surface,
          onSurface: AppColors.onSurface,
        ),
        textTheme: AppTypography.textTheme,
        scaffoldBackgroundColor: AppColors.background,
      );

  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          surface: AppColors.darkSurface,
          onSurface: AppColors.darkOnSurface,
        ),
        textTheme: AppTypography.textTheme.apply(
          bodyColor: AppColors.darkOnBackground,
          displayColor: AppColors.darkOnBackground,
        ),
        scaffoldBackgroundColor: AppColors.darkBackground,
      );
}
