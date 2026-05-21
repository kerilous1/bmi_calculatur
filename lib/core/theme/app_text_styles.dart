import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Centralized text styles — referenced by theme and widgets.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle barTitle = GoogleFonts.poppins(
    fontSize: 23,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryGreen,
  );

  static TextStyle labels = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.lightTextSecondary,
  );

  static const TextStyle inputNumber = TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.bold,
    color: AppColors.lightTextMain,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
    color: Colors.white,
  );
}
