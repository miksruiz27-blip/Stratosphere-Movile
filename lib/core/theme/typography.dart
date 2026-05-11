import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

abstract final class AppTypography {
  static TextStyle get display => GoogleFonts.spaceMono(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.2,
        height: 1.05,
        color: AppColors.labelPrimary,
      );

  static TextStyle get h1 => GoogleFonts.spaceMono(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.64,
        height: 1.10,
        color: AppColors.labelPrimary,
      );

  static TextStyle get h2 => GoogleFonts.spaceMono(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.36,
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
        color: AppColors.labelPrimary,
      );

  static TextStyle get xs => GoogleFonts.spaceMono(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.24,
        height: 1.4,
        color: AppColors.labelPrimary,
      );

  /// Countdown / ticket number: 40px bold, tabular figures, HUD Red Bright
  static TextStyle get countdown => GoogleFonts.spaceMono(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: AppColors.hudRedBright,
        fontFeatures: [const FontFeature.tabularFigures()],
      );
}
