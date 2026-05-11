import 'package:flutter/material.dart';

class AppColors {
  // Surfaces
  static const bg              = Color(0xFF0A0A0C);
  static const surface         = Color(0xFF140C10);
  static const surfaceElevated = Color(0xFF1C1018);

  // Hairlines
  static const hairline        = Color(0x14FFFFFF); // rgba(255,255,255,0.08)
  static const hairlineStrong  = Color(0x24FFFFFF); // 0.14

  // Labels (jerarquía Apple HIG)
  static const labelPrimary    = Color(0xFFF4F4F5);
  static const labelSecondary  = Color(0x99FFFFFF); // 0.60
  static const labelTertiary   = Color(0x61FFFFFF); // 0.38
  static const labelQuaternary = Color(0x2DFFFFFF); // 0.18

  // HUD Rojo (brand)
  static const hudRed          = Color(0xFFCC2A3A);
  static const hudRedBright    = Color(0xFFE63D4F);
  static const hudRedDim       = Color(0xFF8A1E28);
  static const hudRedGlow      = Color(0x8CE63D4F); // 0.55 alpha
  static const hudFrame        = Color(0xFFB02535);
  static const hudFrameSoft    = Color(0x59B02535); // 0.35

  // Grid backdrop
  static const gridLine        = Color(0x0FD4365A); // 0.06
}