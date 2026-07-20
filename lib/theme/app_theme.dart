import 'package:flutter/material.dart';

class AppTheme {
  // === Color Palette — Fresh Blue & Clean White ===
  static const Color primary = Color(0xFF1E293B); // เทาอมน้ำเงินเข้ม (Slate)
  static const Color accent = Color(
    0xFF2563EB,
  ); // น้ำเงินสดใส (Vibrant Royal Blue)
  static const Color accentLight = Color(0xFFDBEAFE); // พื้นหลังสีฟ้าอ่อนสว่าง
  static const Color secondary = Color(
    0xFFF43F5E,
  ); // สีชมพูอมแดง (Rose) ไว้สร้างสีสันลูกเล่น (Pop of color)
  static const Color background = Color(
    0xFFF4F7FE,
  ); // พื้นหลังสีขาวอมฟ้าเย็นๆ (Ice White)
  static const Color surface = Color(0xFFFFFFFF); // ขาวบริสุทธิ์
  static const Color cardAlt = Color(0xFFE0E7FF); // ฟ้าอ่อนอมม่วงนิดๆ
  static const Color textDark = Color(0xFF0F172A); // กรมท่าเกือบดำ อ่านสบายตา
  static const Color textMedium = Color(0xFF475569); // เทาอมน้ำเงิน
  static const Color textLight = Color(0xFF94A3B8); // เทาสว่าง
  static const Color divider = Color(0xFFE2E8F0); // เส้นแบ่งสีฟ้าเทาอ่อน
  static const Color success = Color(0xFF10B981); // เขียวสด
  static const Color warning = Color(0xFFF59E0B); // เหลืองอำพัน

  static ThemeData get modernTheme {
    return ThemeData(
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      fontFamily: 'sans-serif',
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        iconTheme: IconThemeData(color: primary),
        titleTextStyle: TextStyle(
          color: textDark,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        background: background,
        surface: surface,
      ),
    );
  }
}
