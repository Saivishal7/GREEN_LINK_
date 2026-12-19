import 'package:flutter/material.dart';

/// GreenLink brand color palette.
///
/// Direction: Editorial Brutalism + Contemporary Climate Tech.
/// Warm ivory serves as the primary canvas; charcoal provides high-contrast ink
/// and crisp structural borders; vermilion drives primary actions; rose and
/// blush differentiate secondary sections; mustard highlights metrics and states.
abstract final class AppColors {
  // Core Brand Palette
  static const Color vermilion = Color(0xFFE43D12);
  static const Color rose = Color(0xFFD6536D);
  static const Color blush = Color(0xFFFFA2B6);
  static const Color mustard = Color(0xFFEFB11D);
  static const Color ivory = Color(0xFFEBE9E1);
  static const Color charcoal = Color(0xFF242321);
  static const Color white = Color(0xFFFFFFFF);

  // Derived Neutrals & Surfaces
  static const Color ivorySubtle = Color(0xFFE2DFD5);
  static const Color charcoalMuted = Color(0xFF57544E);
  static const Color charcoalSoft = Color(0xFF7A766E);
  static const Color border = charcoal;
  static const Color borderSubtle = Color(0xFFD0CCC0);

  // Semantic Feedback
  static const Color vermilionHover = Color(0xFFC9330D);
  static const Color error = Color(0xFFC62828);
  static const Color errorSurface = Color(0xFFFDECEA);
  static const Color success = Color(0xFF2E6F40);
  static const Color successSurface = Color(0xFFE6F2EA);
}

