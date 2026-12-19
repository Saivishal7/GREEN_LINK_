import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../admin/pages/admin_overview_page.dart';
import '../../demo/demo_session_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../../household/widgets/household_home_view.dart';
import '../../rewards/models/rewards_models.dart';
import '../../rewards/services/green_points_controller.dart';
import '../data/dashboard_demo_data.dart';
import '../widgets/capability_modules_section.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_metrics_grid.dart';
import '../widgets/dashboard_quick_actions.dart';
import '../widgets/operational_insights_section.dart';

/// Capability-aware GreenLink operational dashboard (/dashboard).
///
/// Adapts dynamically to the active organisation's capabilities in Demo Mode.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pagePad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            demoSessionController,
            greenPointsController,
          ]),
          builder: (context, _) {
            final perspective = demoSessionController.activePerspective;
            final org = demoSessionController.activeOrganisation;
            if (perspective == DemoStakeholderPerspective.household) {
              return HouseholdHomeView(household: org);
            }
            if (perspective == DemoStakeholderPerspective.platformAdmin) {
              return const AdminOverviewPage();
            }
            final metrics = DashboardDemoData.metricsFor(org, perspective);
            final actions = DashboardDemoData.quickActionsFor(org, perspective);
            final modules =
                DashboardDemoData.capabilityModulesFor(org, perspective);
            final chartSeries = DashboardDemoData.chartSeriesFor(perspective);
            final isMaterialProvider = perspective ==
                    DemoStakeholderPerspective.materialProvider ||
                org.capabilities
                    .any((c) => c.toLowerCase() == 'material provider');
            final orgPoints = greenPointsController
                .availablePoints(GreenWalletScope.organisation);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DashboardHeader(
                  organisation: org,
                  perspective: perspective,
                  isDemoActive: demoSessionController.isDemoActive,
                ),
                if (isMaterialProvider) ...[
                  const SizedBox(height: AppTokens.spaceLg),
                  _OrgGreenPointsBanner(
                    orgName: org.name,
                    points: orgPoints,
                    onTap: () => context.go(AppRoutes.rewards),
                  ),
                ],
                const SizedBox(height: AppTokens.spaceLg),
                DashboardMetricsGrid(metrics: metrics),
                const SizedBox(height: AppTokens.spaceLg),
                DashboardQuickActions(actions: actions),
                const SizedBox(height: AppTokens.spaceXl),
                CapabilityModulesSection(modules: modules),
                const SizedBox(height: AppTokens.spaceXl),
                OperationalInsightsSection(
                  chartSeries: chartSeries,
                  activities: DashboardDemoData.activities,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _OrgGreenPointsBanner extends StatelessWidget {
  final String orgName;
  final int points;
  final VoidCallback onTap;

  const _OrgGreenPointsBanner({
    required this.orgName,
    required this.points,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: const Key('org_green_points_card'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      child: GlCard(
        backgroundColor: AppColors.charcoal,
        child: Wrap(
          spacing: AppTokens.spaceMd,
          runSpacing: AppTokens.spaceSm,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ORGANISATION GREEN POINTS',
                  style: AppTypography.eyebrow(color: AppColors.mustard),
                ),
                const SizedBox(height: 4),
                Text(
                  '$points pts • $orgName',
                  style: AppTypography.subheading(
                    fontSize: 22,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Earned from verified collections & material recovery. Tap to view team challenges & rewards.',
                  style: AppTypography.body(color: AppColors.ivory)
                      .copyWith(fontSize: 13.5),
                ),
              ],
            ),
            const GlStatusBadge(
              label: 'Open Org Rewards →',
              tone: GlBadgeTone.mustard,
            ),
          ],
        ),
      ),
    );
  }
}

