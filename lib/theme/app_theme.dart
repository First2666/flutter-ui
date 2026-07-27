import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // === 60-30-10 Color Palette ===
  
  // 60% DOMINANT COLOR (Clean Backgrounds)
  static const Color background = Color(0xFFF8FAFC); // Clean Slate White
  static const Color surface = Color(0xFFFFFFFF); // Pure White

  // 30% SECONDARY COLOR (Text, Prominent Cards, AppBars)
  static const Color primary = Color(0xFF0F172A); // Deep Navy / Slate
  static const Color textDark = Color(0xFF1E293B);
  static const Color textMedium = Color(0xFF475569);
  
  // 10% ACCENT COLOR (Call to Actions, Active States)
  static const Color accent = Color(0xFF2563EB); // Royal Blue
  static const Color accentLight = Color(0xFFDBEAFE); // Light Blue Background

  // Utility colors
  static const Color textLight = Color(0xFF94A3B8); // Muted text
  static const Color divider = Color(0xFFE2E8F0); // Light divider
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  
  // Semantic colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color shimmer = Color(0xFFF1F5F9);
  static const Color overlay = Color(0x660F172A);

  // ─── Shadow Presets ───
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: const Color(0xFF1E293B).withValues(alpha: 0.08),
      blurRadius: 16,
      spreadRadius: 0,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: const Color(0xFF1E293B).withValues(alpha: 0.04),
      blurRadius: 6,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get cardShadowMedium => [
    BoxShadow(
      color: const Color(0xFF1E293B).withValues(alpha: 0.12),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 6),
    ),
    BoxShadow(
      color: const Color(0xFF1E293B).withValues(alpha: 0.05),
      blurRadius: 8,
      spreadRadius: 0,
      offset: const Offset(0, 3),
    ),
  ];

  static List<BoxShadow> get cardShadowLarge => [
    BoxShadow(
      color: const Color(0xFF1E293B).withValues(alpha: 0.18),
      blurRadius: 28,
      spreadRadius: 0,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: const Color(0xFF1E293B).withValues(alpha: 0.06),
      blurRadius: 10,
      spreadRadius: 0,
      offset: const Offset(0, 4),
    ),
  ];

  static ThemeData get lightTheme {
    // Build the full Prompt text theme applied to every text style
    final promptTextTheme = GoogleFonts.promptTextTheme(
      const TextTheme(
        displayLarge:  TextStyle(color: textDark, fontWeight: FontWeight.w900),
        displayMedium: TextStyle(color: textDark, fontWeight: FontWeight.w900),
        displaySmall:  TextStyle(color: textDark, fontWeight: FontWeight.w800),
        headlineLarge: TextStyle(color: textDark, fontWeight: FontWeight.w800),
        headlineMedium:TextStyle(color: textDark, fontWeight: FontWeight.w700),
        headlineSmall: TextStyle(color: textDark, fontWeight: FontWeight.w700),
        titleLarge:    TextStyle(color: textDark, fontWeight: FontWeight.w700),
        titleMedium:   TextStyle(color: textDark, fontWeight: FontWeight.w600),
        titleSmall:    TextStyle(color: textDark, fontWeight: FontWeight.w600),
        bodyLarge:     TextStyle(color: textDark, fontWeight: FontWeight.w400),
        bodyMedium:    TextStyle(color: textMedium, fontWeight: FontWeight.w400),
        bodySmall:     TextStyle(color: textLight, fontWeight: FontWeight.w400),
        labelLarge:    TextStyle(color: textDark, fontWeight: FontWeight.w700),
        labelMedium:   TextStyle(color: textMedium, fontWeight: FontWeight.w600),
        labelSmall:    TextStyle(color: textLight, fontWeight: FontWeight.w500),
      ),
    );

    return ThemeData(
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      // Apply Prompt as default font family globally
      fontFamily: GoogleFonts.prompt().fontFamily,
      textTheme: promptTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        iconTheme: const IconThemeData(color: primary),
        titleTextStyle: GoogleFonts.prompt(
          color: textDark,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        surface: surface,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
