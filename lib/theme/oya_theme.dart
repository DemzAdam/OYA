import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OyaColors {
  static const Color primary = Color(0xFF2563EB);   // Royal Blue
  static const Color secondary = Color(0xFFF97316); // Bright Orange
  static const Color accent = Color(0xFF10B981);    // Emerald
  static const Color dark = Color(0xFF0F172A);      // Slate 900
  static const Color bg = Color(0xFFF8FAFC);        // Slate 50
  static const Color surface = Color(0xFFF8FAFC);   // alias for bg (from tailwind config)
  static const Color white = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFF64748B);     // Slate 500
  static const Color subtle = Color(0xFFE2E8F0);    // Slate 200
  static const Color text = Color(0xFF1E293B);      // Slate 800
  static const Color violet = Color(0xFF7C3AED);
  static const Color danger = Color(0xFFE05252);
}

/// Shadow presets matching tailwind.config.ts boxShadow definitions
class OyaShadows {
  /// shadow-soft: 0 10px 40px -10px rgba(0,0,0,0.08)
  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 40,
      offset: Offset(0, 10),
      spreadRadius: -10,
    ),
  ];

  /// shadow-card: subtle two-layer card shadow
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 6,
      offset: Offset(0, 4),
      spreadRadius: -1,
    ),
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 4,
      offset: Offset(0, 2),
      spreadRadius: -1,
    ),
  ];

  /// shadow-glow: 0 0 20px rgba(37,99,235,0.3) — blue glow for primary buttons
  static const List<BoxShadow> glow = [
    BoxShadow(
      color: Color(0x4D2563EB),
      blurRadius: 20,
      offset: Offset(0, 0),
    ),
  ];
}

class OyaTheme {
  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: OyaColors.bg,
        colorScheme: const ColorScheme.light(
          primary: OyaColors.primary,
          secondary: OyaColors.secondary,
          surface: OyaColors.white,
        ),
        textTheme: GoogleFonts.nunitoTextTheme(),
        useMaterial3: true,
      );

  static TextStyle get displayStyle => GoogleFonts.nunito(
        fontWeight: FontWeight.w800,
        color: OyaColors.dark,
        fontSize: 28,
      );

  static TextStyle get headingStyle => GoogleFonts.nunito(
        fontWeight: FontWeight.w700,
        color: OyaColors.dark,
        fontSize: 22,
      );

  static TextStyle get subheadingStyle => GoogleFonts.nunito(
        fontWeight: FontWeight.w700,
        color: OyaColors.dark,
        fontSize: 18,
      );

  static TextStyle get bodyStyle => GoogleFonts.nunito(
        fontWeight: FontWeight.w400,
        color: OyaColors.text,
        fontSize: 14,
      );

  static TextStyle get mutedStyle => GoogleFonts.nunito(
        fontWeight: FontWeight.w400,
        color: OyaColors.muted,
        fontSize: 13,
      );

  static TextStyle get labelStyle => GoogleFonts.nunito(
        fontWeight: FontWeight.w700,
        color: OyaColors.dark,
        fontSize: 13,
      );

  static BoxDecoration get cardDecoration => const BoxDecoration(
        color: OyaColors.white,
        borderRadius: BorderRadius.all(Radius.circular(24)),
        boxShadow: OyaShadows.card,
      );

  static BoxDecoration get cardDecorationSoft => const BoxDecoration(
        color: OyaColors.white,
        borderRadius: BorderRadius.all(Radius.circular(24)),
        boxShadow: OyaShadows.soft,
      );

  static BoxDecoration get primaryButtonDecoration => BoxDecoration(
        gradient: const LinearGradient(
          colors: [OyaColors.primary, Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: OyaShadows.glow,
      );
}
