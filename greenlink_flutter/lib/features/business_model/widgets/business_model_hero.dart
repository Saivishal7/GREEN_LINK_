import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

/// Editorial hero section for the GreenLink Business Model page.
class BusinessModelHero extends StatelessWidget {
  final VoidCallback onExploreStreams;
  final VoidCallback onJumpToEstimator;

  const BusinessModelHero({
    super.key,
    required this.onExploreStreams,
    required this.onJumpToEstimator,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return ResponsiveContainer(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value<double>(
          context,
          mobile: AppTokens.spaceLg,
          tablet: AppTokens.spaceXl,
          desktop: AppTokens.space2xl,
        ),
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: _HeroTextColumn(
                    onExploreStreams: onExploreStreams,
                    onJumpToEstimator: onJumpToEstimator,
                  ),
                ),
                const SizedBox(width: AppTokens.space2xl),
                const Expanded(
                  flex: 5,
                  child: _RevenueEcosystemPanel(),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroTextColumn(
                  onExploreStreams: onExploreStreams,
                  onJumpToEstimator: onJumpToEstimator,
                ),
                const SizedBox(height: AppTokens.spaceXl),
                const _RevenueEcosystemPanel(),
              ],
            ),
    );
  }
}

class _HeroTextColumn extends StatelessWidget {
  final VoidCallback onExploreStreams;
  final VoidCallback onJumpToEstimator;

  const _HeroTextColumn({
    required this.onExploreStreams,
    required this.onJumpToEstimator,
  });

  @override
  Widget build(BuildContext context) {
    final headlineSize = Responsive.value<double>(
      context,
      mobile: 36,
      tablet: 46,
      desktop: 56,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GlStatusBadge(
          label: 'Monetization Architecture',
          tone: GlBadgeTone.mustard,
          icon: Icons.insights_rounded,
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          'Turning Circular Impact Into Sustainable Revenue.',
          style: AppTypography.displayHero(fontSize: headlineSize),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'GreenLink creates value across the electronic material recovery lifecycle through service fees, transaction commissions, subscriptions and enterprise partnerships.',
            style: AppTypography.bodyLarge(color: AppColors.charcoalMuted),
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        Wrap(
          spacing: AppTokens.spaceMd,
          runSpacing: AppTokens.spaceMd,
          children: [
            GlButton(
              label: 'Explore Revenue Opportunities',
              icon: Icons.south_east,
              onPressed: onExploreStreams,
            ),
            GlButton(
              label: 'Open Revenue Estimator',
              variant: GlButtonVariant.outline,
              icon: Icons.calculate_outlined,
              onPressed: onJumpToEstimator,
            ),
          ],
        ),
      ],
    );
  }
}

class _RevenueEcosystemPanel extends StatelessWidget {
  const _RevenueEcosystemPanel();

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: GlStatusBadge(
                  label: 'Value Capture Model',
                  tone: GlBadgeTone.charcoal,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'ILLUSTRATIVE',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          Row(
            children: [
              Expanded(
                child: _IndicatorBox(
                  value: '08',
                  label: 'Revenue Streams',
                  bgColor: AppColors.vermilion,
                  inkColor: AppColors.white,
                ),
              ),
              const SizedBox(width: AppTokens.spaceMd),
              Expanded(
                child: _IndicatorBox(
                  value: '03',
                  label: 'SaaS Tiers',
                  bgColor: AppColors.mustard,
                  inkColor: AppColors.charcoal,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            decoration: BoxDecoration(
              color: AppColors.ivory,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(
                color: AppColors.charcoal,
                width: AppTokens.borderStandard,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HYBRID MONETIZATION ENGINE',
                  style: AppTypography.eyebrow(color: AppColors.rose)
                      .copyWith(fontSize: 10),
                ),
                const SizedBox(height: 6),
                Text(
                  'Transactional Fees + Percentage Commissions + Recurring B2B Subscriptions',
                  style: AppTypography.subheading(fontSize: 17),
                ),
                const SizedBox(height: 6),
                Text(
                  'Captures value at intake, sorting, repair, secondary trading, and enterprise reporting.',
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IndicatorBox extends StatelessWidget {
  final String value;
  final String label;
  final Color bgColor;
  final Color inkColor;

  const _IndicatorBox({
    required this.value,
    required this.label,
    required this.bgColor,
    required this.inkColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(
          color: AppColors.charcoal,
          width: AppTokens.borderStandard,
        ),
        boxShadow: AppTokens.hardShadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: AppTypography.metric(fontSize: 34, color: inkColor),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.label(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: inkColor,
            ),
          ),
        ],
      ),
    );
  }
}

