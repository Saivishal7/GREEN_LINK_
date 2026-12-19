import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

class _ImpactPillar {
  final String number;
  final String title;
  final String summary;
  final String indicator;
  final Color accentColor;

  const _ImpactPillar({
    required this.number,
    required this.title,
    required this.summary,
    required this.indicator,
    required this.accentColor,
  });
}

const _pillars = [
  _ImpactPillar(
    number: '01',
    title: 'Recurring and Transactional Revenue',
    summary:
        'Combines predictable SaaS subscriptions with volume-linked booking fees and recovery commissions across every material handoff.',
    indicator: 'DUAL ENGINE',
    accentColor: AppColors.vermilion,
  ),
  _ImpactPillar(
    number: '02',
    title: 'Circular Economy Participation',
    summary:
        'Aligns incentives so repairers, refurbishers, dismantlers, and recyclers earn more by diverting assets from informal disposal.',
    indicator: 'MULTI-PATH',
    accentColor: AppColors.mustard,
  ),
  _ImpactPillar(
    number: '03',
    title: 'Scalable B2B Partnerships',
    summary:
        'Enables manufacturers and enterprise procurement teams to source verified secondary feedstock with full chain-of-custody reporting.',
    indicator: 'ENTERPRISE READY',
    accentColor: AppColors.rose,
  ),
];

/// Summarizes the three core strategic outcomes of GreenLink's business model.
class BusinessImpactSection extends StatelessWidget {
  const BusinessImpactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.charcoal,
            width: AppTokens.borderStandard,
          ),
        ),
      ),
      child: ResponsiveContainer(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context),
          vertical: Responsive.value<double>(
            context,
            mobile: AppTokens.spaceXl,
            tablet: AppTokens.space2xl,
            desktop: AppTokens.space3xl,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlSectionHeader(
              eyebrow: 'Business Impact',
              badgeTone: GlBadgeTone.charcoal,
              title: 'Designed for economic durability and material traceability.',
            ),
            const SizedBox(height: AppTokens.spaceXl),
            if (isDesktop)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (int i = 0; i < _pillars.length; i++) ...[
                      Expanded(child: _ImpactCard(pillar: _pillars[i])),
                      if (i < _pillars.length - 1)
                        const SizedBox(width: AppTokens.spaceLg),
                    ],
                  ],
                ),
              )
            else
              Column(
                children: [
                  for (int i = 0; i < _pillars.length; i++) ...[
                    _ImpactCard(pillar: _pillars[i]),
                    if (i < _pillars.length - 1)
                      const SizedBox(height: AppTokens.spaceMd),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ImpactCard extends StatelessWidget {
  final _ImpactPillar pillar;

  const _ImpactCard({required this.pillar});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.ivory,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                pillar.number,
                style: AppTypography.metric(
                  fontSize: 32,
                  color: pillar.accentColor,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: GlStatusBadge(
                  label: pillar.indicator,
                  tone: GlBadgeTone.ivory,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            pillar.title,
            style: AppTypography.subheading(fontSize: 21),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            pillar.summary,
            style: AppTypography.body(color: AppColors.charcoalMuted),
          ),
        ],
      ),
    );
  }
}

