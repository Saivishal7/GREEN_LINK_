import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

class _LotPreview {
  final String category;
  final String title;
  final String quantity;
  final String origin;
  final GlBadgeTone tone;

  const _LotPreview({
    required this.category,
    required this.title,
    required this.quantity,
    required this.origin,
    required this.tone,
  });
}

const _sampleLots = [
  _LotPreview(
    category: 'E-Waste',
    title: 'Sorted PCB & Copper-Bearing Sub-Assemblies',
    quantity: '2.4 Tonnes',
    origin: 'Certified Dismantler • Grade A',
    tone: GlBadgeTone.vermilion,
  ),
  _LotPreview(
    category: 'Glass',
    title: 'Color-Separated Clear Industrial Cullet',
    quantity: '8.0 Tonnes',
    origin: 'Segregation Hub • Clean',
    tone: GlBadgeTone.mustard,
  ),
  _LotPreview(
    category: 'Tyres',
    title: 'Shredded Crumb Rubber Feedstock (20 Mesh)',
    quantity: '5.5 Tonnes',
    origin: 'Recovery Plant • Verified',
    tone: GlBadgeTone.rose,
  ),
];

/// Introduces the secondary-material marketplace and closes with the primary CTA.
class MarketplaceSection extends StatelessWidget {
  final VoidCallback onStartJourney;

  const MarketplaceSection({
    super.key,
    required this.onStartJourney,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Column(
      children: [
        // Marketplace introduction band
        Container(
          decoration: const BoxDecoration(
            color: AppColors.blush,
            border: Border(
              top: BorderSide(
                color: AppColors.charcoal,
                width: AppTokens.borderStandard,
              ),
              bottom: BorderSide(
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
                mobile: AppTokens.space2xl,
                tablet: AppTokens.space3xl,
                desktop: AppTokens.space4xl,
              ),
            ),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 5,
                        child: _MarketplaceCopy(onStartJourney: onStartJourney),
                      ),
                      const SizedBox(width: AppTokens.space2xl),
                      const Expanded(
                        flex: 6,
                        child: _MarketplaceLotList(),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _MarketplaceCopy(onStartJourney: onStartJourney),
                      const SizedBox(height: AppTokens.spaceXl),
                      const _MarketplaceLotList(),
                    ],
                  ),
          ),
        ),

        // Final bold CTA band
        ResponsiveContainer(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: Responsive.value<double>(
              context,
              mobile: AppTokens.space2xl,
              tablet: AppTokens.space3xl,
              desktop: AppTokens.space3xl,
            ),
          ),
          child: GlCard(
            backgroundColor: AppColors.vermilion,
            padding: EdgeInsets.all(
              Responsive.value<double>(
                context,
                mobile: AppTokens.spaceLg,
                tablet: AppTokens.space2xl,
                desktop: AppTokens.space2xl,
              ),
            ),
            child: isDesktop
                ? Row(
                    children: [
                      Expanded(
                        child: _FinalCtaCopy(),
                      ),
                      const SizedBox(width: AppTokens.spaceXl),
                      GlButton(
                        label: 'Start Your Journey',
                        variant: GlButtonVariant.secondary,
                        icon: Icons.arrow_forward,
                        onPressed: onStartJourney,
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _FinalCtaCopy(),
                      const SizedBox(height: AppTokens.spaceLg),
                      GlButton(
                        label: 'Start Your Journey',
                        variant: GlButtonVariant.secondary,
                        icon: Icons.arrow_forward,
                        onPressed: onStartJourney,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _MarketplaceCopy extends StatelessWidget {
  final VoidCallback onStartJourney;

  const _MarketplaceCopy({required this.onStartJourney});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GlSectionHeader(
          eyebrow: 'Material Marketplace',
          badgeTone: GlBadgeTone.charcoal,
          title: 'Circular supply, listed with industrial precision.',
          subtitle:
              'Recovered metals, cullet, timber, rubber, and tested components are published directly from verified recovery partners to manufacturers and buyers.',
          subtitleColor: AppColors.charcoal,
        ),
        const SizedBox(height: AppTokens.spaceLg),
        GlButton(
          label: 'Join The Network',
          variant: GlButtonVariant.secondary,
          icon: Icons.arrow_forward,
          onPressed: onStartJourney,
        ),
      ],
    );
  }
}

class _MarketplaceLotList extends StatelessWidget {
  const _MarketplaceLotList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < _sampleLots.length; i++) ...[
          _LotCard(lot: _sampleLots[i]),
          if (i < _sampleLots.length - 1)
            const SizedBox(height: AppTokens.spaceMd),
        ],
      ],
    );
  }
}

class _LotCard extends StatelessWidget {
  final _LotPreview lot;

  const _LotCard({required this.lot});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlStatusBadge(label: lot.category, tone: lot.tone),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  lot.title,
                  style: AppTypography.subheading(fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text(
                  lot.origin,
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppTokens.spaceMd),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                lot.quantity,
                style: AppTypography.metric(fontSize: 22),
              ),
              const SizedBox(height: 4),
              Text(
                'LOT READY',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FinalCtaCopy extends StatelessWidget {
  const _FinalCtaCopy();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'READY TO CLOSE THE LOOP?',
          style: AppTypography.eyebrow(color: AppColors.ivory),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        Text(
          'Coordinate pickups, recovery, and secondary material supply on GreenLink.',
          style: AppTypography.heading(
            fontSize: Responsive.isMobile(context) ? 26 : 34,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}

