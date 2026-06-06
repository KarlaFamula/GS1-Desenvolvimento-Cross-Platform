import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // AgroSat color palette
  static const Color spaceDark   = Color(0xFF0A1628);
  static const Color neonGreen   = Color(0xFF22C55E);
  static const Color satelliteBlue = Color(0xFF38BDF8);
  static const Color cardSurface = Color(0xFF132035);
  static const Color starWhite   = Color(0xFFE2E8F0);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: spaceDark,
      primaryColor: neonGreen,
      colorScheme: const ColorScheme.dark(
        primary: neonGreen,
        secondary: satelliteBlue,
        surface: cardSurface,
        onSurface: starWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: spaceDark,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: neonGreen),
        titleTextStyle: TextStyle(
          color: neonGreen,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 2.0,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonGreen,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardSurface,
        labelStyle: const TextStyle(color: starWhite),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: satelliteBlue),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: neonGreen),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
      ),
    );
  }
}
