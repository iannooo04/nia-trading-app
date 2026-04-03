import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color surface = Color(0xFF0e1514);
  static const Color onSurface = Color(0xFFdee4e2);
  static const Color primary = Color(0xFF6feee1);
  static const Color primaryContainer = Color(0xFF4fd1c5);
  static const Color onPrimary = Color(0xFF003733);
  static const Color surfaceContainerHighest = Color(0xFF303635);
  static const Color surfaceContainerHigh = Color(0xFF252b2a);
  static const Color surfaceContainerLow = Color(0xFF171d1c);
  static const Color surfaceContainerLowest = Color(0xFF090f0e);
  static const Color surfaceContainer = Color(0xFF1b2120);
  static const Color onSurfaceVariant = Color(0xFFbbc9c7);
  static const Color outline = Color(0xFF869491);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        surface: surface,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.manrope(
          fontWeight: FontWeight.w800,
          color: onSurface,
          letterSpacing: -1.0,
        ),
        displayMedium: GoogleFonts.manrope(
          fontWeight: FontWeight.w800,
          color: onSurface,
          letterSpacing: -0.5,
        ),
        headlineLarge: GoogleFonts.manrope(
          fontWeight: FontWeight.w800,
          color: onSurface,
        ),
        headlineMedium: GoogleFonts.manrope(
          fontWeight: FontWeight.w800,
          color: onSurface,
        ),
        headlineSmall: GoogleFonts.manrope(
          fontWeight: FontWeight.w800,
          color: onSurface,
        ),
        titleLarge: GoogleFonts.manrope(
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        bodyLarge: GoogleFonts.inter(
          color: onSurface,
        ),
        bodyMedium: GoogleFonts.inter(
          color: onSurface,
        ),
        labelLarge: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          letterSpacing: 1.0,
          color: onSurfaceVariant,
        ),
        labelMedium: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          letterSpacing: 1.5,
          color: onSurfaceVariant,
        ),
        labelSmall: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          letterSpacing: 2.0,
          color: onSurfaceVariant,
        ),
      ),
      iconTheme: const IconThemeData(
        color: onSurface,
      ),
    );
  }
}
