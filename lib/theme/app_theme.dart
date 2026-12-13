import 'package:flutter/material.dart';

class FocusColors {
  static const pine = Color(0xFF0D3B2E);
  static const lime = Color(0xFFC8F042);
  static const mist = Color(0xFFE8F0EA);
  static const ink = Color(0xFF10241C);
  static const muted = Color(0xFF4A6658);
}

ThemeData buildFocusTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: FocusColors.pine,
      brightness: Brightness.light,
      primary: FocusColors.pine,
      onPrimary: const Color(0xFFEEF8D8),
      secondary: FocusColors.lime,
      surface: FocusColors.mist,
    ),
    scaffoldBackgroundColor: FocusColors.mist,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: FocusColors.pine,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: FocusColors.pine,
        foregroundColor: const Color(0xFFEEF8D8),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      ),
    ),
  );
}
