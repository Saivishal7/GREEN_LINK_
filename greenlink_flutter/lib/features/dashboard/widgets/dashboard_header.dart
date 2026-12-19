import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/models/demo_persona.dart';

/// Operational dashboard header showing greeting, organisation name, active
/// multi-capability badges, and current date.
class DashboardHeader extends StatelessWidget {
  final DemoOrganisationContext organisation;
  final DemoStakeholderPerspective perspective;
  final bool isDemoActive;

  const DashboardHeader({
    super.key,
    required this.organisation,
    required this.perspective,
    required this.isDemoActive,
  });

  String _formattedDate() {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final now = DateTime.now();
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return GlCard(
      backgroundColor: AppColors.white,
      padding: EdgeInsets.all(
        isMobile ? AppTokens.spaceMd : AppTokens.spaceLg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppTokens.spaceSm,
            runSpacing: AppTokens.spaceSm,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  GlStatusBadge(
                    label: perspective.badgeText,
                    tone: GlBadgeTone.vermilion,
                  ),
                  if (isDemoActive)
                    const GlStatusBadge(
                      label: 'Active Organisation',
                      tone: GlBadgeTone.mustard,
                    ),
                ],
              ),
              Text(
                '${_formattedDate()} • ${organisation.city}'.toUpperCase(),
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12.5),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            '${_greeting()}, ${organisation.name}',
            style: AppTypography.heading(
              fontSize: isMobile ? 24 : 32,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            organisation.activeFocusSummary,
            style: AppTypography.bodyLarge(color: AppColors.charcoalMuted)
                .copyWith(fontSize: isMobile ? 14 : 16),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'ACTIVE CAPABILITIES:',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              for (final cap in organisation.capabilities)
                GlStatusBadge(
                  label: cap,
                  tone: GlBadgeTone.blush,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
