import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

class AppTypography {
  static TextStyle get displayLarge => GoogleFonts.spaceMono(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.03 * 40,
    height: 1.05,
    color: AppColors.labelPrimary,
  );

  static TextStyle get h1 => GoogleFonts.spaceMono(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.02 * 32,
    height: 1.10,
    color: AppColors.labelPrimary,
  );

  static TextStyle get h2 => GoogleFonts.spaceMono(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.015 * 24,
    height: 1.15,
    color: AppColors.labelPrimary,
  );

  static TextStyle get body => GoogleFonts.spaceMono(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.55,
    color: AppColors.labelPrimary,
  );

  static TextStyle get small => GoogleFonts.spaceMono(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.labelSecondary,
  );

  static TextStyle get xs => GoogleFonts.spaceMono(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.02 * 12,
    height: 1.4,
    color: AppColors.labelTertiary,
  );

  // Para countdown y número de ticket
  static TextStyle get countdown => GoogleFonts.spaceMono(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.03 * 40,
    height: 1.0,
    color: AppColors.hudRedBright,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
