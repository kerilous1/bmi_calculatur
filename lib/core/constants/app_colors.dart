import 'package:flutter/material.dart';

/// All color constants — zero hardcoded hex values elsewhere in the codebase.
class AppColors {
  AppColors._(); // prevent instantiation

  // ── Primary ──
  static const Color primaryGreen = Color(0xFF69BD4A);
  static const Color primaryGreenDark = Color(0xFF4CAF50);

  // ── Light Theme ──
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardNeutral = Color(0xFFF6F3EE);
  static const Color lightTextMain = Color(0xFF2C2C2C);
  static const Color lightTextSecondary = Color(0xFF414C4B);

  // ── Dark Theme ──
  static const Color darkBackground = Color(0xFF1A1A2E);
  static const Color darkSurface = Color(0xFF25253E);
  static const Color darkCard = Color(0xFF2D2D4A);
  static const Color darkTextMain = Color(0xFFE8E8EE);
  static const Color darkTextSecondary = Color(0xFFA0A0B8);

  // ── Semantic (BMI categories) ──
  static const Color statusRed = Color(0xFFFF4D4D);
  static const Color statusOrange = Color(0xFFFFA726);
  static const Color statusBlue = Color(0xFF42A5F5);

  // ── Alpha values used across widgets ──
  static const int shimmerAlpha = 35;
  static const int glowAlpha = 80;
  static const int shadowAlphaLight = 18;
  static const int shadowAlphaDark = 40;
  static const int hintAlpha = 77;
  static const int iconInactiveAlphaLight = 128;
  static const int iconInactiveAlphaDark = 100;
}
