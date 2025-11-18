import 'package:flutter/material.dart';

/// App-wide color constants for consistent theming
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Primary Colors
  static const Color primary = Color(0xFFB85C38);
  static const Color primaryDark = Color(0xFF9A4A2E);

  // Background Colors
  static const Color background = Color(0xFFFAFAFA);
  static const Color cardBackground = Color(0xFFFFF5F0); // Light cream/beige

  // Text Colors
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF999999); // Lighter gray for descriptions
  static const Color textTertiary = Color(0xFFAAAAAA);

  // Accent Colors
  static const Color success = Color(0xFF2D6A4F);
  static const Color discount = Color(0xFFD32F2F);

  // Border Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);
  static const Color borderBrandProminent = Color(0xFFAD6038); // Brand-prominent border
}
