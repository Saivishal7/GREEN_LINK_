import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Centralized typography using Bricolage Grotesque for headings/metrics and
/// DM Sans for body copy and UI controls.
abstract final class AppTypography {
  static TextStyle displayHero({
    double fontSize = 68,
    Color color = AppColors.charcoal,
  }) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      height: 0.96,
      letterSpacing: -2.0,
      color: color,
    );
  }

  static TextStyle heading({
    double fontSize = 40,
    Color color = AppColors.charcoal,
  }) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      height: 1.08,
      letterSpacing: -1.0,
      color: color,
    );
  }

  static TextStyle subheading({
    double fontSize = 24,
    Color color = AppColors.charcoal,
  }) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: -0.4,
      color: color,
    );
  }

  static TextStyle metric({
    double fontSize = 44,
    Color color = AppColors.charcoal,
  }) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      height: 1.0,
      letterSpacing: -1.2,
      fontFeatures: const [FontFeature.tabularFigures()],
      color: color,
    );
  }

  static TextStyle bodyLarge({Color color = AppColors.charcoal}) {
    return GoogleFonts.dmSans(
      fontSize: 19,
      fontWeight: FontWeight.w400,
      height: 1.55,
      color: color,
    );
  }

  static TextStyle body({Color color = AppColors.charcoal}) {
    return GoogleFonts.dmSans(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.55,
      color: color,
    );
  }

  static TextStyle label({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w600,
    Color color = AppColors.charcoal,
  }) {
    return GoogleFonts.dmSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: 0.4,
      color: color,
    );
  }

  static TextStyle eyebrow({Color color = AppColors.charcoal}) {
    return GoogleFonts.dmSans(
      fontSize: 12.5,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.3,
      color: color,
    );
  }

  static TextTheme buildTextTheme() {
    return TextTheme(
      displayLarge: displayHero(fontSize: 64),
      displayMedium: heading(fontSize: 48),
      displaySmall: heading(fontSize: 36),
      headlineMedium: heading(fontSize: 28),
      headlineSmall: subheading(fontSize: 22),
      titleLarge: subheading(fontSize: 20),
      titleMedium: GoogleFonts.dmSans(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.charcoal,
      ),
      bodyLarge: bodyLarge(),
      bodyMedium: body(),
      bodySmall: GoogleFonts.dmSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.charcoalMuted,
      ),
      labelLarge: label(fontSize: 16, fontWeight: FontWeight.w700),
      labelMedium: label(fontSize: 14),
      labelSmall: eyebrow(),
    );
  }
}

