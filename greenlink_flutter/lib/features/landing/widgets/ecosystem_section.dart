import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

class _StakeholderData {
  final String number;
  final String title;
  final String roleType;
  final String description;
  final Color accent;

  const _StakeholderData({
    required this.number,
    required this.title,
    required this.roleType,
    required this.description,
    required this.accent,
  });
}

const _stakeholders = [
  _StakeholderData(
    number: '01',
    title: 'Material Providers',
    roleType: 'Supply Origin',
    description:
        'Households, enterprises, and industrial sites scheduling verified pickups for discarded electronics, tyres, glass, wood, and auto components.',
    accent: AppColors.vermilion,
  ),
  _StakeholderData(
    number: '02',
    title: 'Collection & Logistics Partners',
    roleType: 'First-Mile Fleet',
    description:
        'Geo-matched haulers and reverse-logistics operators dispatched for compliant, tracked material intake.',
    accent: AppColors.mustard,
  ),
  _StakeholderData(
    number: '03',
    title: 'Segregation & Dismantlers',
    roleType: 'Sorting & Extraction',
    description:
        'Specialised facilities grading incoming batches, isolating hazardous fractions, and recovering high-purity sub-assemblies.',
    accent: AppColors.rose,
  ),
  _StakeholderData(
    number: '04',
    title: 'Repairers & Refurbishers',
    roleType: 'Life Extension',
    description:
        'Certified technicians restoring functional electronics and automotive parts before materials are broken down.',
    accent: AppColors.blush,
  ),
  _StakeholderData(
    number: '05',
    title: 'Recyclers & Manufacturers',
    roleType: 'Secondary Feedstock',
    description:
        'Industrial processors converting recovered glass, polymers, metals, wood, and rubber into production-grade raw inputs.',
    accent: AppColors.vermilion,
  ),
  _StakeholderData(
    number: '06',
    title: 'Material Buyers',
    roleType: 'Circular Demand',
    description:
        'Procurement teams sourcing traceable, specification-verified secondary materials directly through the GreenLink marketplace.',
    accent: AppColors.mustard,
  ),
];

/// Explains the GreenLink coordination ecosystem and stakeholder network.
class EcosystemSection extends StatelessWidget {
  const EcosystemSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlSectionHeader(
              eyebrow: 'The Ecosystem',
              badgeTone: GlBadgeTone.rose,
              title: 'One coordination layer across every circular handoff.',
              subtitle:
                  'GreenLink replaces fragmented brokers and spreadsheets with structured intake, verified partner discovery, and end-to-end material traceability.',
            ),
            const SizedBox(height: AppTokens.space2xl),
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = AppTokens.spaceLg;
                final cardWidth =
                    (constraints.maxWidth - gap * (columns - 1)) / columns;

                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final item in _stakeholders)
                      SizedBox(
                        width: cardWidth,
                        child: _StakeholderCard(data: item),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StakeholderCard extends StatelessWidget {
  final _StakeholderData data;

  const _StakeholderCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.ivory,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                data.number,
                style: AppTypography.metric(
                  fontSize: 32,
                  color: data.accent == AppColors.blush
                      ? AppColors.charcoal
                      : data.accent,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.charcoal, width: 1),
                  ),
                  child: Text(
                    data.roleType.toUpperCase(),
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.eyebrow().copyWith(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            data.title,
            style: AppTypography.subheading(fontSize: 21),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            data.description,
            style: AppTypography.body(color: AppColors.charcoalMuted),
          ),
        ],
      ),
    );
  }
}

