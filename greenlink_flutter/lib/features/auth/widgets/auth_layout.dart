import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

/// Shared responsive layout for GreenLink authentication and onboarding flows.
///
/// Desktop displays an asymmetric editorial side panel alongside the form card;
/// tablet and mobile stack cleanly with generous whitespace and zero overflow.
class AuthLayout extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final double maxFormWidth;

  const AuthLayout({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    this.maxFormWidth = 540,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: AppColors.ivory,
              border: Border(
                bottom: BorderSide(
                  color: AppColors.charcoal,
                  width: AppTokens.borderStandard,
                ),
              ),
            ),
            child: ResponsiveContainer(
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.horizontalPadding(context),
                vertical: 14,
              ),
              child: Row(
                children: [
                  GlBrandMark(
                    onTap: () => context.go(AppRoutes.landing),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: GlButton(
                        label: Responsive.isMobile(context)
                            ? 'Back'
                            : 'Back to Landing',
                        variant: GlButtonVariant.outline,
                        icon: Icons.arrow_back,
                        iconTrailing: false,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        onPressed: () => context.go(AppRoutes.landing),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: ResponsiveContainer(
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: _EditorialAside(
                              eyebrow: eyebrow,
                              title: title,
                              subtitle: subtitle,
                            ),
                          ),
                          const SizedBox(width: AppTokens.space2xl),
                          Expanded(
                            flex: 6,
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: ConstrainedBox(
                                constraints:
                                    BoxConstraints(maxWidth: maxFormWidth),
                                child: child,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: maxFormWidth),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GlStatusBadge(
                                label: eyebrow,
                                tone: GlBadgeTone.mustard,
                              ),
                              const SizedBox(height: AppTokens.spaceMd),
                              Text(
                                title,
                                style: AppTypography.heading(
                                  fontSize: Responsive.isMobile(context)
                                      ? 30
                                      : 38,
                                ),
                              ),
                              const SizedBox(height: AppTokens.spaceSm),
                              Text(
                                subtitle,
                                style: AppTypography.body(
                                  color: AppColors.charcoalMuted,
                                ),
                              ),
                              const SizedBox(height: AppTokens.spaceLg),
                              child,
                            ],
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorialAside extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;

  const _EditorialAside({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlStatusBadge(
          label: eyebrow,
          tone: GlBadgeTone.mustard,
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          title,
          style: AppTypography.heading(fontSize: 44),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          subtitle,
          style: AppTypography.bodyLarge(color: AppColors.charcoalMuted),
        ),
        const SizedBox(height: AppTokens.spaceXl),
        GlCard(
          backgroundColor: AppColors.charcoal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GlStatusBadge(
                label: 'Frontend Preview',
                tone: GlBadgeTone.blush,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(
                'Coordinated Material Recovery',
                style: AppTypography.subheading(
                  fontSize: 20,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                'Multi-capability organisations collaborate across collection, segregation, repair, dismantling, recycling, and secondary material trade.',
                style: AppTypography.body(
                  color: AppColors.ivory.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

