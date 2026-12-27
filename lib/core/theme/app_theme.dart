import 'package:flutter/material.dart';

class AppColors {
  static const navy = Color(0xFF0F2942);
  static const orange = Color(0xFFF97316);
  static const blue = Color(0xFF1D4ED8);
  static const lightBg = Color(0xFFF4F7FB);
  static const darkBg = Color(0xFF0B1626);
  static const darkCard = Color(0xFF13243A);
}

class AppTheme {
  static ThemeData light = _build(Brightness.light, AppColors.lightBg, Colors.white, AppColors.navy);
  static ThemeData dark = _build(Brightness.dark, AppColors.darkBg, AppColors.darkCard, Colors.white);

  static ThemeData _build(Brightness brightness, Color bg, Color card, Color text) {
    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: bg,
      cardColor: card,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.blue,
        brightness: brightness,
      ).copyWith(
        primary: AppColors.blue,
        secondary: AppColors.orange,
        surface: card,
        onSurface: text,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: text,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}