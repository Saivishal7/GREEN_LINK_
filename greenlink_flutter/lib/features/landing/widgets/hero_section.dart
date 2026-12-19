import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import 'circular_diagram.dart';

/// Editorial Hero Section with asymmetric two-column layout on desktop and
/// clean stacked hierarchy on tablet/mobile.
class HeroSection extends StatelessWidget {
  final VoidCallback onExploreDemo;
  final VoidCallback onStartJourney;
  final VoidCallback onExploreEcosystem;

  const HeroSection({
    super.key,
    required this.onExploreDemo,
    required this.onStartJourney,
    required this.onExploreEcosystem,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final verticalPad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceXl,
      tablet: AppTokens.space2xl,
      desktop: AppTokens.space3xl,
    );

    return ResponsiveContainer(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: verticalPad,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: _HeroCopy(
                    onExploreDemo: onExploreDemo,
                    onStartJourney: onStartJourney,
                    onExploreEcosystem: onExploreEcosystem,
                  ),
                ),
                const SizedBox(width: AppTokens.space2xl),
                const Expanded(
                  flex: 5,
                  child: CircularTransformDiagram(),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroCopy(
                  onExploreDemo: onExploreDemo,
                  onStartJourney: onStartJourney,
                  onExploreEcosystem: onExploreEcosystem,
                ),
                const SizedBox(height: AppTokens.spaceXl),
                const CircularTransformDiagram(),
              ],
            ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final VoidCallback onExploreDemo;
  final VoidCallback onStartJourney;
  final VoidCallback onExploreEcosystem;

  const _HeroCopy({
    required this.onExploreDemo,
    required this.onStartJourney,
    required this.onExploreEcosystem,
  });

  @override
  Widget build(BuildContext context) {
    final headlineSize = Responsive.value<double>(
      context,
      mobile: 44,
      tablet: 58,
      desktop: 72,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GlStatusBadge(
          label: 'Circular Economy Infrastructure',
          tone: GlBadgeTone.blush,
          icon: Icons.bolt,
        ),
        const SizedBox(height: AppTokens.spaceLg),
        Text(
          'Nothing Goes\nTo Waste.',
          style: AppTypography.displayHero(fontSize: headlineSize),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            'Connecting people, organisations and industries to give electronic materials a second life.',
            style: AppTypography.bodyLarge(color: AppColors.charcoalMuted)
                .copyWith(fontSize: Responsive.isMobile(context) ? 16 : 19),
          ),
        ),
        const SizedBox(height: AppTokens.spaceXl),
        Wrap(
          spacing: AppTokens.spaceMd,
          runSpacing: AppTokens.spaceMd,
          children: [
            GlButton(
              label: 'Explore GreenLink Demo',
              icon: Icons.play_arrow_rounded,
              onPressed: onExploreDemo,
            ),
            GlButton(
              label: 'Start Your Journey',
              variant: GlButtonVariant.secondary,
              icon: Icons.arrow_forward,
              onPressed: onStartJourney,
            ),
            GlButton(
              label: 'Explore The Ecosystem',
              variant: GlButtonVariant.outline,
              icon: Icons.south_east,
              onPressed: onExploreEcosystem,
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceXl),
        Wrap(
          spacing: AppTokens.spaceSm,
          runSpacing: AppTokens.spaceSm,
          children: const [
            _MaterialTag('E-Waste'),
            _MaterialTag('Automotive Parts'),
            _MaterialTag('Tyres'),
            _MaterialTag('Wood'),
            _MaterialTag('Glass'),
          ],
        ),
      ],
    );
  }
}

class _MaterialTag extends StatelessWidget {
  final String label;

  const _MaterialTag(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.ivorySubtle,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(color: AppColors.charcoal, width: 1),
      ),
      child: Text(
        label,
        style: AppTypography.label(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

