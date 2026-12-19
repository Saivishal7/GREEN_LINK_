import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Spacing, border, radius, and shadow tokens for Editorial Brutalism styling.
abstract final class AppTokens {
  // Spacing scale
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double spaceXl = 32;
  static const double space2xl = 48;
  static const double space3xl = 72;
  static const double space4xl = 96;

  // Borders
  static const double borderThin = 1.0;
  static const double borderStandard = 1.5;
  static const double borderThick = 2.0;

  // Radii (crisp architectural corners)
  static const double radiusSm = 4;
  static const double radiusMd = 8;
  static const double radiusLg = 12;
  static const double radiusPill = 999;

  // Editorial offset shadows
  static const List<BoxShadow> hardShadowSm = [
    BoxShadow(
      color: AppColors.charcoal,
      offset: Offset(3, 3),
      blurRadius: 0,
    ),
  ];

  static const List<BoxShadow> hardShadowMd = [
    BoxShadow(
      color: AppColors.charcoal,
      offset: Offset(5, 5),
      blurRadius: 0,
    ),
  ];

  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color(0x14242321),
      offset: Offset(0, 8),
      blurRadius: 24,
    ),
  ];
}

