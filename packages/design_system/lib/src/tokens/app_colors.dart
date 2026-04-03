import 'package:flutter/material.dart';

/// Brand colour palette.
///
/// Use these constants everywhere colour is needed; never hardcode hex values
/// outside this file so theme updates are a single-file change.
abstract final class AppColors {
  // Primary
  static const Color primary = Color(0xFF005BAC);
  static const Color primaryVariant = Color(0xFF003F7A);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Secondary
  static const Color secondary = Color(0xFFFFC107);
  static const Color secondaryVariant = Color(0xFFFFA000);
  static const Color onSecondary = Color(0xFF1A1A1A);

  // Surface / background
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onBackground = Color(0xFF1A1A1A);
  static const Color onSurface = Color(0xFF1A1A1A);

  // Status
  static const Color error = Color(0xFFD32F2F);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);

  // Dark theme overrides
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkOnBackground = Color(0xFFE0E0E0);
  static const Color darkOnSurface = Color(0xFFE0E0E0);
}
