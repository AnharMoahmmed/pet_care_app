import 'package:flutter/material.dart';

abstract class AppColors {
  // PRIMARY
  static const Color primary = Color(0xFF5CB15A);
  static const Color primaryLight = Color(0xFF7EC87C);
  static const Color primaryDark = Color(0xFF439242);

  // SECONDARY
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGrey = Color(0xFFD4D4D4);
  static const Color black = Color(0xFF000000);

  // OTHER
  static const Color yellow = Color(0xFFF0BB22);
  static const Color mutedBlue = Color(0xFF7A86AE);
  static const Color red = Color(0xFFE54D4D);

  // Functional Assignments
  static const Color secondary = yellow;
  static const Color accent = mutedBlue;
  static const Color info = mutedBlue;
  static const Color success = primary;
  static const Color warning = yellow;
  static const Color error = red;

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFF9FBF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF4F4F4);
  static const Color card = Color(0xFFFFFFFF);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF262626);

  // Text Colors
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF7A86AE);
  static const Color textLight = Color(0xFFD4D4D4);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Dividers & Borders
  static const Color border = Color(0xFFD4D4D4);
  static const Color divider = Color(0xFFD4D4D4);
}
