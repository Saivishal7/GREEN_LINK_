import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/services/collections_controller.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../models/admin_models.dart';
import '../services/admin_intelligence_controller.dart';

class AdminInvestigationsPage extends StatelessWidget {
  const AdminInvestigationsPage({super.key});

  GlBadgeTone _severityTone(InvestigationSeverity severity) {
    return switch (severity) {
      InvestigationSeverity.low => GlBadgeTone.ivory,
      InvestigationSeverity.medium => GlBadgeTone.mustard,
      InvestigationSeverity.high => GlBadgeTone.rose,
      InvestigationSeverity.critical => GlBadgeTone.vermilion,
    };
  }

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('admin_investigations_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            adminIntelligenceController,
            collectionsController,
            marketplaceController,
          ]),
          builder: (context, _) {
            final alerts = adminIntelligenceController.investigationAlerts;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlSectionHeader(
                  eyebrow: 'Rule-Based Demo Alerts • Governance',
                  badgeTone: GlBadgeTone.vermilion,
                  title: 'Fraud & Investigation Centre',
                  subtitle:
                      'Automated demo rules flag quantity mismatches, missing custody confirmations, duplicates, and processing delays for admin review.',
                ),
                const SizedBox(height: AppTokens.spaceLg),
                if (alerts.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.charcoal, width: 1.5),
                    ),
                    child: Text(
                      'No active investigation alerts triggered.',
                      style: AppTypography.body(color: AppColors.charcoalMuted),
                    ),
                  )
                else
                  for (final alert in alerts)
                    Container(
                      key: Key('admin_alert_${alert.id}'),
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(AppTokens.spaceMd),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border:
                            Border.all(color: AppColors.charcoal, width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  Text(
                                    alert.id,
                                    style: AppTypography.eyebrow(
                                      color: AppColors.vermilion,
                                    ),
                                  ),
                                  GlStatusBadge(
                                    label: alert.severity.label,
                                    tone: _severityTone(alert.severity),
                                  ),
                                  GlStatusBadge(
                                    label: alert.category.label,
                                    tone: GlBadgeTone.ivory,
                                  ),
                                  GlStatusBadge(
                                    key: Key('admin_alert_status_${alert.id}'),
                                    label: alert.status.label,
                                    tone: GlBadgeTone.mustard,
                                  ),
                                ],
                              ),
                              Text(
                                '${alert.detectedAt.day}/${alert.detectedAt.month}/${alert.detectedAt.year}',
                                style: AppTypography.label(
                                  fontSize: 12.5,
                                  color: AppColors.charcoalMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Associated Batch: ${alert.batchId}',
                            style: AppTypography.label(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            alert.description,
                            style: AppTypography.body(color: AppColors.charcoal),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              if (alert.batchId.startsWith('GL-BATCH-'))
                                GlButton(
                                  label: 'View Passport',
                                  variant: GlButtonVariant.outline,
                                  onPressed: () => context
                                      .go('/admin/passport/${alert.batchId}'),
                                ),
                              if (alert.status == InvestigationStatus.open)
                                GlButton(
                                  key: Key('admin_investigate_${alert.id}'),
                                  label: 'Mark Under Investigation',
                                  onPressed: () => adminIntelligenceController
                                      .updateInvestigationStatus(
                                    alert.id,
                                    InvestigationStatus.underInvestigation,
                                  ),
                                ),
                              if (alert.status != InvestigationStatus.resolved)
                                GlButton(
                                  key: Key('admin_resolve_${alert.id}'),
                                  label: 'Resolve',
                                  variant: GlButtonVariant.secondary,
                                  onPressed: () => adminIntelligenceController
                                      .updateInvestigationStatus(
                                    alert.id,
                                    InvestigationStatus.resolved,
                                  ),
                                ),
                              if (alert.status != InvestigationStatus.dismissed)
                                GlButton(
                                  key: Key('admin_dismiss_${alert.id}'),
                                  label: 'Dismiss',
                                  variant: GlButtonVariant.outline,
                                  onPressed: () => adminIntelligenceController
                                      .updateInvestigationStatus(
                                    alert.id,
                                    InvestigationStatus.dismissed,
                                  ),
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

