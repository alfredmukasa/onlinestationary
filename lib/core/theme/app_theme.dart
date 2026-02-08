import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Color Palette
  static const Color primary = Color(0xFF06F957); // Neon Green
  static const Color greenPrimary = Color(0xFF2D6A4F); // Keeping for legacy/backup
  static const Color forestGreen = Color(0xFF2E8B57);
  static const Color backgroundLight = Color(0xFFF5F8F6);
  static const Color backgroundDark = Color(0xFF0F2316);
  static const Color softCream = Color(0xFFF5F5DC);
  static const Color secondaryDark = Color(0xFF1A2E22);
  
  // Legacy mappings to keep existing code working
  static const Color creamBackground = backgroundLight;
  static const Color darkGreen = backgroundDark;
  static const Color lightGreen = forestGreen;
  static const Color creamAccent = softCream;
  static const Color errorRed = Color(0xFFD32F2F);
  static const Color textDark = Color(0xFF1D1D1D); // Slate 900
  static const Color textLight = Color(0xFF6C757D);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: creamBackground,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: greenPrimary,
        onPrimary: Colors.white,
        secondary: lightGreen,
        onSecondary: Colors.white,
        error: errorRed,
        onError: Colors.white,
        background: creamBackground,
        onBackground: textDark,
        surface: Colors.white, // Cards etc.
        onSurface: textDark,
      ),
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: textDark,
        displayColor: textDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: creamBackground, // Transparent/Cream
        foregroundColor: textDark,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: greenPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: greenPrimary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}
