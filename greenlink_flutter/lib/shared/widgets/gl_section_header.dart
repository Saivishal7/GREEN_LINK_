import 'package:flutter/material.dart';

import '../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'gl_status_badge.dart';

/// Editorial section header with an eyebrow badge, bold display title, and
/// optional supporting copy.
class GlSectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? subtitle;
  final GlBadgeTone badgeTone;
  final CrossAxisAlignment alignment;
  final Color? titleColor;
  final Color? subtitleColor;
  final double maxTitleWidth;

  const GlSectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.badgeTone = GlBadgeTone.mustard,
    this.alignment = CrossAxisAlignment.start,
    this.titleColor,
    this.subtitleColor,
    this.maxTitleWidth = 760,
  });

  @override
  Widget build(BuildContext context) {
    final titleSize = Responsive.value<double>(
      context,
      mobile: 32,
      tablet: 40,
      desktop: 48,
    );

    final textAlign = alignment == CrossAxisAlignment.center
        ? TextAlign.center
        : TextAlign.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        GlStatusBadge(label: eyebrow, tone: badgeTone),
        const SizedBox(height: AppTokens.spaceMd),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxTitleWidth),
          child: Text(
            title,
            textAlign: textAlign,
            style: AppTypography.heading(
              fontSize: titleSize,
              color: titleColor ?? AppColors.charcoal,
            ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppTokens.spaceMd),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxTitleWidth - 80),
            child: Text(
              subtitle!,
              textAlign: textAlign,
              style: AppTypography.bodyLarge(
                color: subtitleColor ?? AppColors.charcoalMuted,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

