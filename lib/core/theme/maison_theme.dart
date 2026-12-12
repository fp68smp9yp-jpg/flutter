import 'package:flutter/material.dart';

class MaisonColors {
  static const Color background = Color(0xFFFBF9F5);
  static const Color cardSurface = Color(0xFFFAF7F0);
  static const Color fieldFill = Color(0xFFF2EFE7);
  static const Color darkSurface = Color(0xFF151613);
  static const Color oliveGreen = Color(0xFF4B5B45);
  static const Color goldAccent = Color(0xFFC29E56);
  static const Color infoBannerBg = Color(0xFFE7EAE2);
  static const Color borderLight = Color(0xFFE5E0D5);
  static const Color textPrimary = Color(0xFF1A1A18);
  static const Color textSecondary = Color(0xFF6A6A62);
}

class MaisonTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: MaisonColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: MaisonColors.oliveGreen,
        surface: MaisonColors.cardSurface,
      ),
      useMaterial3: true,
    );
  }
}