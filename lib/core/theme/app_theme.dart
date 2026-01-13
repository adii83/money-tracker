import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Backgrounds
  // static const Color background = Color(0xFF121212); // Deep Black
  static const Color background = Color(
    0xFF161616,
  ); // Slightly lighter for better contrast
  static const Color surface = Color(0xFF222222);
  static const Color surfaceLight = Color(0xFF333333);

  // Accents
  static const Color primaryGold = Color(0xFFFFD700); // Brighter Gold
  static const Color accentPurple = Color(0xFFBB86FC);

  // Indicators
  static const Color incomeGreen = Color(0xFF69F0AE); // Material Green Accent
  static const Color expenseRed = Color(0xFFFF5252); // Material Red Accent

  // Text
  static const Color textPrimary = Color(0xFFEEEEEE);
  static const Color textSecondary = Color(0xFFAAAAAA);
}

class AppTheme {
  static ThemeData get darkTheme {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: GoogleFonts.poppins().fontFamily,
    );

    return baseTheme.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primaryGold,
      colorScheme: baseTheme.colorScheme.copyWith(
        primary: AppColors.primaryGold,
        secondary: AppColors.accentPurple,
        surface: AppColors.surface,
        background: AppColors.background,
        error: AppColors.expenseRed,
        onSurface: AppColors.textPrimary,
        brightness: Brightness.dark,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.5),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      textTheme: GoogleFonts.poppinsTextTheme(baseTheme.textTheme).copyWith(
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: AppColors.textPrimary),
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.textSecondary),
      ),
    );
  }
}
