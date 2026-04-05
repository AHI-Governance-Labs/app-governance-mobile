import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color ink = Color(0xFF08111F);
  static const Color midnight = Color(0xFF0A0A0A);
  static const Color panel = Color(0xFF151515);
  static const Color steel = Color(0xFF2A8CFF);
  static const Color signal = Color(0xFF00FF41);
  static const Color amber = Color(0xFFFFC107);
  static const Color sand = Color(0xFFB7C0CC);
  static const Color cloud = Color(0xFFE8EDF2);
  static const Color danger = Color(0xFFFF3B30);

  static ThemeData dark() {
    final baseText = GoogleFonts.spaceGroteskTextTheme(ThemeData.dark().textTheme);
    final colorScheme = const ColorScheme.dark(
      primary: steel,
      secondary: signal,
      surface: panel,
      error: danger,
      onPrimary: midnight,
      onSecondary: midnight,
      onSurface: cloud,
      onError: Colors.white,
    );
    final textTheme = baseText.copyWith(
      displayLarge: baseText.displayLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -1.8,
        color: Colors.white,
      ),
      displaySmall: baseText.displaySmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -1,
        color: Colors.white,
      ),
      headlineSmall: baseText.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(
        height: 1.5,
        color: cloud,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        height: 1.45,
        color: cloud.withValues(alpha: 0.8),
      ),
      labelLarge: GoogleFonts.spaceMono(
        textStyle: baseText.labelLarge?.copyWith(
          color: cloud,
          fontWeight: FontWeight.w600,
        ),
      ),
      labelMedium: GoogleFonts.spaceMono(
        textStyle: baseText.labelMedium?.copyWith(
          color: sand,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: midnight,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: panel,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white.withValues(alpha: 0.06),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        labelStyle: textTheme.labelLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: steel,
          foregroundColor: midnight,
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: textTheme.titleMedium,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: textTheme.titleMedium,
        ),
      ),
      dividerColor: Colors.white.withValues(alpha: 0.08),
    );
  }
}