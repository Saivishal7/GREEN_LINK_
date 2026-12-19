import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../data/business_model_data.dart';
import '../models/business_model_models.dart';

/// Displays all 8 GreenLink revenue streams in an asymmetric editorial layout.
class RevenueStreamSection extends StatelessWidget {
  const RevenueStreamSection({super.key});

  @override
  Widget build(BuildContext context) {
    final streams = BusinessModelData.revenueStreams;
    final featured = streams.where((s) => s.isFeatured).toList();
    final secondary = streams.where((s) => !s.isFeatured).toList();
    final isDesktop = Responsive.isDesktop(context);
    final secondaryCols = Responsive.value<int>(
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
            mobile: AppTokens.spaceXl,
            tablet: AppTokens.space2xl,
            desktop: AppTokens.space3xl,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlSectionHeader(
              eyebrow: '8 Revenue Streams',
              badgeTone: GlBadgeTone.vermilion,
              title: 'Diversified monetization across every circular transaction.',
              subtitle:
                  'All fees, commissions, and tiers shown below are proposed illustrative models.',
            ),
            const SizedBox(height: AppTokens.spaceXl),
            // Asymmetric featured pair
            if (isDesktop)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (int i = 0; i < featured.length; i++) ...[
                      Expanded(
                        child: _FeaturedStreamCard(stream: featured[i]),
                      ),
                      if (i < featured.length - 1)
                        const SizedBox(width: AppTokens.spaceLg),
                    ],
                  ],
                ),
              )
            else
              Column(
                children: [
                  for (int i = 0; i < featured.length; i++) ...[
                    _FeaturedStreamCard(stream: featured[i]),
                    if (i < featured.length - 1)
                      const SizedBox(height: AppTokens.spaceMd),
                  ],
                ],
              ),
            const SizedBox(height: AppTokens.spaceLg),
            // Remaining 6 streams in structured multi-column grid
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = AppTokens.spaceMd;
                final cardWidth =
                    (constraints.maxWidth - gap * (secondaryCols - 1)) /
                        secondaryCols;

                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final stream in secondary)
                      SizedBox(
                        width: cardWidth,
                        child: _CompactStreamCard(stream: stream),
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

class _FeaturedStreamCard extends StatelessWidget {
  final RevenueStreamModel stream;

  const _FeaturedStreamCard({required this.stream});

  @override
  Widget build(BuildContext context) {
    final isDarkAccent = stream.accentColor == AppColors.vermilion ||
        stream.accentColor == AppColors.rose;
    final headerInk = isDarkAccent ? AppColors.white : AppColors.charcoal;

    return GlCard(
      backgroundColor: AppColors.ivory,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceLg,
              vertical: AppTokens.spaceMd,
            ),
            decoration: BoxDecoration(
              color: stream.accentColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppTokens.radiusMd - 1.5),
              ),
              border: const Border(
                bottom: BorderSide(
                  color: AppColors.charcoal,
                  width: AppTokens.borderStandard,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(stream.icon, size: 22, color: headerInk),
                const SizedBox(width: 10),
                Text(
                  stream.number,
                  style: AppTypography.metric(fontSize: 24, color: headerInk),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                        border: Border.all(color: AppColors.charcoal, width: 1),
                      ),
                      child: Text(
                        stream.mechanism.toUpperCase(),
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.eyebrow().copyWith(fontSize: 12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stream.name,
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  stream.description,
                  style: AppTypography.body(color: AppColors.charcoalMuted),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                _StreamMetaRow(label: 'WHO PAYS', value: stream.whoPays),
                const SizedBox(height: 6),
                _StreamMetaRow(
                  label: 'PRICING',
                  value: stream.proposedPricing,
                  highlight: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactStreamCard extends StatelessWidget {
  final RevenueStreamModel stream;

  const _CompactStreamCard({required this.stream});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.ivory,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: stream.accentColor,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(color: AppColors.charcoal, width: 1.2),
                ),
                child: Icon(
                  stream.icon,
                  size: 18,
                  color: (stream.accentColor == AppColors.charcoal ||
                          stream.accentColor == AppColors.rose ||
                          stream.accentColor == AppColors.vermilion)
                      ? AppColors.white
                      : AppColors.charcoal,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                stream.number,
                style: AppTypography.metric(fontSize: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    stream.mechanism.toUpperCase(),
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            stream.name,
            style: AppTypography.subheading(fontSize: 19),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            stream.description,
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 14),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const Divider(color: AppColors.borderSubtle),
          const SizedBox(height: AppTokens.spaceSm),
          _StreamMetaRow(label: 'WHO PAYS', value: stream.whoPays),
          const SizedBox(height: 4),
          _StreamMetaRow(
            label: 'PRICING',
            value: stream.proposedPricing,
            highlight: true,
          ),
        ],
      ),
    );
  }
}

class _StreamMetaRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _StreamMetaRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTypography.label(
              fontSize: 12,
              fontWeight: highlight ? FontWeight.w700 : FontWeight.w500,
              color: highlight ? AppColors.vermilion : AppColors.charcoal,
            ),
          ),
        ),
      ],
    );
  }
}

