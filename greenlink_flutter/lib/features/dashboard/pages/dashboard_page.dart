import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../theme/app_tokens.dart';
import '../../demo/demo_session_controller.dart';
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
          listenable: demoSessionController,
          builder: (context, _) {
            final perspective = demoSessionController.activePerspective;
            final org = demoSessionController.activeOrganisation;
            final metrics = DashboardDemoData.metricsFor(org, perspective);
            final actions = DashboardDemoData.quickActionsFor(org, perspective);
            final modules =
                DashboardDemoData.capabilityModulesFor(org, perspective);
            final chartSeries = DashboardDemoData.chartSeriesFor(perspective);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DashboardHeader(
                  organisation: org,
                  perspective: perspective,
                  isDemoActive: demoSessionController.isDemoActive,
                ),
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

