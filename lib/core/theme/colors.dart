import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color background = Color(0xFF0A0A0C);
  static const Color surface = Color(0xFF140C10);
  static const Color surfaceElevated = Color(0xFF1C1018);

  // rgba(255,255,255,0.08)
  static const Color hairline = Color(0x14FFFFFF);

  static const Color labelPrimary = Color(0xFFF4F4F5);

  // rgba(255,255,255,0.60)
  static const Color labelSecondary = Color(0x99FFFFFF);

  // rgba(255,255,255,0.38)
  static const Color labelTertiary = Color(0x61FFFFFF);

  static const Color hudRed = Color(0xFFCC2A3A);
  static const Color hudRedBright = Color(0xFFE63D4F);
  static const Color hudRedDim = Color(0xFF8A1E28);

  // rgba(176,37,53,0.35) → alpha=0x59, R=0xB0, G=0x25, B=0x35
  static const Color hudFrameSoft = Color(0x59B02535);
}
