import 'package:flutter/material.dart';

/// Color palette for the Gateway Experience app.
/// Designed for meditation/mindfulness aesthetic with dark mode focus.
class AppColors {
  AppColors._();

  // Primary colors - Deep indigo/purple representing consciousness/depth
  static const Color primary = Color(0xFF3F51B5);
  static const Color primaryLight = Color(0xFF757DE8);
  static const Color primaryDark = Color(0xFF002984);

  // Secondary colors - Soft teal/cyan representing calm/balance
  static const Color secondary = Color(0xFF00BCD4);
  static const Color secondaryLight = Color(0xFF62EFFF);
  static const Color secondaryDark = Color(0xFF008BA3);

  // Background colors - Dark blue-black representing the void/space
  static const Color background = Color(0xFF0D1B2A);
  static const Color backgroundLight = Color(0xFF1B263B);

  // Surface colors - For cards/containers
  static const Color surface = Color(0xFF1B263B);
  static const Color surfaceLight = Color(0xFF253449);
  static const Color surfaceDark = Color(0xFF0A1421);

  // Text colors - Off-white for dark mode readability
  static const Color textPrimary = Color(0xFFE0E1DD);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textDisabled = Color(0xFF6B7280);

  // Focus Level accent colors
  static const Color focus3 = Color(0xFF4CAF50);  // Green - Beginning
  static const Color focus10 = Color(0xFF2196F3); // Blue - Deep state
  static const Color focus12 = Color(0xFF9C27B0); // Purple - Expanded awareness

  // Functional colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFEF5350);
  static const Color info = Color(0xFF2196F3);

  // Gradient colors for meditation visuals
  static const Color gradientStart = Color(0xFF1A237E);
  static const Color gradientMiddle = Color(0xFF311B92);
  static const Color gradientEnd = Color(0xFF4A148C);

  // Overlay colors
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
}
