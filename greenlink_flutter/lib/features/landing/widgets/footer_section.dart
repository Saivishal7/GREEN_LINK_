import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

/// Professional editorial footer in high-contrast charcoal.
class FooterSection extends StatelessWidget {
  final VoidCallback onExploreEcosystem;
  final VoidCallback onExploreWorkflow;
  final VoidCallback onExploreMarketplace;
  final VoidCallback onLogin;
  final VoidCallback onRegister;

  const FooterSection({
    super.key,
    required this.onExploreEcosystem,
    required this.onExploreWorkflow,
    required this.onExploreMarketplace,
    required this.onLogin,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return ColoredBox(
      color: AppColors.charcoal,
      child: ResponsiveContainer(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context),
          vertical: AppTokens.space2xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isDesktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(flex: 4, child: _FooterBrandColumn()),
                  const SizedBox(width: AppTokens.space2xl),
                  Expanded(
                    flex: 2,
                    child: _FooterLinkColumn(
                      heading: 'PLATFORM',
                      links: [
                        ('Ecosystem', onExploreEcosystem),
                        ('Recovery Process', onExploreWorkflow),
                        ('Marketplace', onExploreMarketplace),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _FooterLinkColumn(
                      heading: 'MATERIALS',
                      links: [
                        ('E-Waste', onExploreEcosystem),
                        ('Automotive Parts', onExploreEcosystem),
                        ('Tyres, Wood & Glass', onExploreEcosystem),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _FooterLinkColumn(
                      heading: 'ACCOUNT',
                      links: [
                        ('Sign In', onLogin),
                        ('Start Your Journey', onRegister),
                      ],
                    ),
                  ),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _FooterBrandColumn(),
                  const SizedBox(height: AppTokens.spaceXl),
                  Wrap(
                    spacing: AppTokens.space2xl,
                    runSpacing: AppTokens.spaceXl,
                    children: [
                      _FooterLinkColumn(
                        heading: 'PLATFORM',
                        links: [
                          ('Ecosystem', onExploreEcosystem),
                          ('Recovery Process', onExploreWorkflow),
                          ('Marketplace', onExploreMarketplace),
                        ],
                      ),
                      _FooterLinkColumn(
                        heading: 'ACCOUNT',
                        links: [
                          ('Sign In', onLogin),
                          ('Start Your Journey', onRegister),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            const SizedBox(height: AppTokens.space2xl),
            Divider(color: AppColors.ivory.withValues(alpha: 0.2)),
            const SizedBox(height: AppTokens.spaceLg),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: AppTokens.spaceSm,
              children: [
                Text(
                  '© ${DateTime.now().year} GreenLink Circular Infrastructure. All rights reserved.',
                  style: AppTypography.body(
                    color: AppColors.ivory.withValues(alpha: 0.7),
                  ).copyWith(fontSize: 13),
                ),
                Text(
                  'BUILT FOR MATERIAL TRACEABILITY',
                  style: AppTypography.eyebrow(
                    color: AppColors.mustard,
                  ).copyWith(fontSize: 12.5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterBrandColumn extends StatelessWidget {
  const _FooterBrandColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GlBrandMark(lightOnDark: true),
        const SizedBox(height: AppTokens.spaceMd),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Text(
            'Coordinating material providers, recovery specialists, and industrial buyers in one verifiable circular supply network.',
            style: AppTypography.body(
              color: AppColors.ivory.withValues(alpha: 0.78),
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterLinkColumn extends StatelessWidget {
  final String heading;
  final List<(String, VoidCallback)> links;

  const _FooterLinkColumn({
    required this.heading,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: AppTypography.eyebrow(color: AppColors.mustard),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        for (final (label, onTap) in links) ...[
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  label,
                  style: AppTypography.body(
                    color: AppColors.ivory.withValues(alpha: 0.88),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

