import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OyaColors {
  static const Color primary = Color(0xFF2563EB);   // Royal Blue
  static const Color secondary = Color(0xFFF97316); // Tangerine
  static const Color accent = Color(0xFF10B981);    // Emerald
  static const Color dark = Color(0xFF0F172A);      // Slate 900
  static const Color bg = Color(0xFFF8FAFC);        // Slate 50
  static const Color white = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFF64748B);     // Slate 500
  static const Color subtle = Color(0xFFE2E8F0);    // Slate 200
  static const Color text = Color(0xFF1E293B);      // Slate 800
  static const Color violet = Color(0xFF7C3AED);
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

  static BoxDecoration get cardDecoration => BoxDecoration(
        color: OyaColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: OyaColors.subtle),
        boxShadow: [
          BoxShadow(
            color: OyaColors.dark.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      );
}
