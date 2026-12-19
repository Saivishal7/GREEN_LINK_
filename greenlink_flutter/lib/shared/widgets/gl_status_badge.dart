import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';

enum GlBadgeTone {
  vermilion,
  rose,
  blush,
  mustard,
  charcoal,
  ivory,
}

/// High-contrast editorial pill badge for categories, statuses, and eyebrows.
class GlStatusBadge extends StatelessWidget {
  final String label;
  final GlBadgeTone tone;
  final IconData? icon;

  const GlStatusBadge({
    super.key,
    required this.label,
    this.tone = GlBadgeTone.mustard,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      GlBadgeTone.vermilion => (AppColors.vermilion, AppColors.white),
      GlBadgeTone.rose => (AppColors.rose, AppColors.white),
      GlBadgeTone.blush => (AppColors.blush, AppColors.charcoal),
      GlBadgeTone.mustard => (AppColors.mustard, AppColors.charcoal),
      GlBadgeTone.charcoal => (AppColors.charcoal, AppColors.ivory),
      GlBadgeTone.ivory => (AppColors.ivory, AppColors.charcoal),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppTokens.radiusPill),
        border: Border.all(
          color: AppColors.charcoal,
          width: AppTokens.borderThin,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label.toUpperCase(),
              overflow: TextOverflow.ellipsis,
              style: AppTypography.eyebrow(color: fg).copyWith(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

