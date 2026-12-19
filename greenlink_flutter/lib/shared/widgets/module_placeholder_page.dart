import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../features/demo/demo_session_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'widgets.dart';

/// Clean editorial placeholder for workspace modules scheduled in Steps 3–9.
class ModulePlaceholderPage extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String description;
  final String plannedStep;
  final GlBadgeTone badgeTone;

  const ModulePlaceholderPage({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.plannedStep,
    this.badgeTone = GlBadgeTone.rose,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ResponsiveContainer(
        padding: EdgeInsets.all(
          Responsive.value<double>(
            context,
            mobile: AppTokens.spaceMd,
            tablet: AppTokens.spaceLg,
            desktop: AppTokens.spaceXl,
          ),
        ),
        child: ListenableBuilder(
          listenable: demoSessionController,
          builder: (context, _) {
            final perspective = demoSessionController.activePerspective;
            final org = demoSessionController.activeOrganisation;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlSectionHeader(
                  eyebrow: eyebrow,
                  badgeTone: badgeTone,
                  title: title,
                  subtitle: description,
                ),
                const SizedBox(height: AppTokens.spaceXl),
                GlCard(
                  backgroundColor: AppColors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: AppTokens.spaceSm,
                        runSpacing: AppTokens.spaceSm,
                        children: [
                          GlStatusBadge(
                            label: perspective.badgeText,
                            tone: GlBadgeTone.mustard,
                          ),
                          GlStatusBadge(
                            label: plannedStep,
                            tone: GlBadgeTone.charcoal,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                      Text(
                        org.name,
                        style: AppTypography.subheading(fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${org.roleSummary} • ${org.city}',
                        style: AppTypography.body(color: AppColors.charcoalMuted),
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                      Text(
                        org.activeFocusSummary,
                        style: AppTypography.bodyLarge(),
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                      Wrap(
                        spacing: AppTokens.spaceSm,
                        runSpacing: AppTokens.spaceSm,
                        children: [
                          for (final cap in org.capabilities)
                            GlStatusBadge(
                              label: cap,
                              tone: GlBadgeTone.blush,
                            ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.spaceLg),
                      Wrap(
                        spacing: AppTokens.spaceMd,
                        runSpacing: AppTokens.spaceMd,
                        children: [
                          if (GoRouterState.of(context).uri.path !=
                              AppRoutes.dashboard)
                            GlButton(
                              label: 'Go to Overview',
                              icon: Icons.grid_view_rounded,
                              iconTrailing: false,
                              onPressed: () => context.go(AppRoutes.dashboard),
                            ),
                          GlButton(
                            label: 'Explore Business Model',
                            variant: GlButtonVariant.outline,
                            icon: Icons.arrow_forward,
                            onPressed: () =>
                                context.go(AppRoutes.businessModel),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

