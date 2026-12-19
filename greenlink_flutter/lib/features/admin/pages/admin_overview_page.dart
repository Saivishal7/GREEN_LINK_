import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/services/collections_controller.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../../organisations/models/organisation_models.dart';
import '../../recovery/services/recovery_controller.dart';
import '../models/admin_models.dart';
import '../services/admin_intelligence_controller.dart';

/// Dedicated Admin Material Intelligence Dashboard overview.
class AdminOverviewPage extends StatelessWidget {
  const AdminOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('admin_overview_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            adminIntelligenceController,
            marketplaceController,
            collectionsController,
            recoveryController,
          ]),
          builder: (context, _) {
            final batches = adminIntelligenceController.batches;
            final transactions = adminIntelligenceController.transactions;
            final alerts = adminIntelligenceController.investigationAlerts;
            final verifications =
                adminIntelligenceController.organisationVerifications;

            final activeCount = batches
                .where((b) => b.status == MaterialBatchStatus.active)
                .length;
            final completedCount = batches
                .where((b) => b.status == MaterialBatchStatus.completed)
                .length;
            final flaggedCount = batches
                .where((b) => b.status == MaterialBatchStatus.flagged)
                .length;
            final pendingVerifications = verifications
                .where((v) => v.status != VerificationStatus.verified)
                .toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Editorial Charcoal Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppTokens.spaceLg),
                  decoration: BoxDecoration(
                    color: AppColors.charcoal,
                    border: Border.all(color: AppColors.charcoal, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          GlStatusBadge(
                            label: 'ADMIN MATERIAL INTELLIGENCE',
                            tone: GlBadgeTone.mustard,
                          ),
                          GlStatusBadge(
                            label: 'GOVERNANCE & AUDIT',
                            tone: GlBadgeTone.ivory,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      Text(
                        'Material Custody, Passport & Risk Monitor',
                        style: AppTypography.heading(
                          fontSize: Responsive.isMobile(context) ? 24 : 32,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Live cross-module intelligence derived from Material Batches, Collections, Recovery, and Marketplace records (Demo).',
                        style: AppTypography.body(color: AppColors.ivory)
                            .copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // 6 Overview Metrics
                Wrap(
                  spacing: AppTokens.spaceMd,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    _AdminMetricBlock(
                      key: const Key('admin_metric_total_batches'),
                      label: 'Total Material Batches',
                      value: '${batches.length}',
                      accent: AppColors.vermilion,
                    ),
                    _AdminMetricBlock(
                      key: const Key('admin_metric_total_tx'),
                      label: 'Total Transactions',
                      value: '${transactions.length}',
                      accent: AppColors.charcoal,
                    ),
                    _AdminMetricBlock(
                      label: 'Active Batches',
                      value: '$activeCount',
                      accent: AppColors.mustard,
                    ),
                    _AdminMetricBlock(
                      label: 'Completed Batches',
                      value: '$completedCount',
                      accent: AppColors.charcoal,
                    ),
                    _AdminMetricBlock(
                      label: 'Flagged Batches',
                      value: '$flaggedCount',
                      accent: AppColors.rose,
                    ),
                    _AdminMetricBlock(
                      label: 'Pending Verifications',
                      value: '${pendingVerifications.length}',
                      accent: AppColors.vermilion,
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceXl),

                // Recent Batch Activity + Recent Transactions
                _ResponsiveTwoCol(
                  left: _SectionPanel(
                    title: 'Recent Batch Activity',
                    actionLabel: 'Open Registry →',
                    onAction: () => context.go(AppRoutes.adminRegistry),
                    child: Column(
                      children: [
                        for (final b in batches.take(4)) ...[
                          InkWell(
                            onTap: () =>
                                context.go('/admin/passport/${b.batchId}'),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          b.batchId,
                                          style: AppTypography.label(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.vermilion,
                                          ),
                                        ),
                                        Text(
                                          '${b.materialName} • ${b.currentStage.label}',
                                          style: AppTypography.body(
                                            color: AppColors.charcoal,
                                          ).copyWith(fontSize: 13.5),
                                        ),
                                      ],
                                    ),
                                  ),
                                  GlStatusBadge(
                                    label: b.status.label,
                                    tone: b.status == MaterialBatchStatus.flagged
                                        ? GlBadgeTone.vermilion
                                        : GlBadgeTone.ivory,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Divider(color: AppColors.borderSubtle),
                        ],
                      ],
                    ),
                  ),
                  right: _SectionPanel(
                    title: 'Recent Transactions',
                    actionLabel: 'View All →',
                    onAction: () => context.go(AppRoutes.adminTransactions),
                    child: Column(
                      children: [
                        for (final t in transactions.take(4)) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${t.reference} • ${t.batchId}',
                                        style: AppTypography.label(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${t.transactionType} • ${t.quantityLabel}',
                                        style: AppTypography.body(
                                          color: AppColors.charcoalMuted,
                                        ).copyWith(fontSize: 12.5),
                                      ),
                                    ],
                                  ),
                                ),
                                GlStatusBadge(
                                  label: t.statusLabel,
                                  tone: GlBadgeTone.mustard,
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: AppColors.borderSubtle),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // Investigation Alerts + Organisation Verification Requests
                _ResponsiveTwoCol(
                  left: _SectionPanel(
                    title: 'Investigation Alerts',
                    actionLabel: 'Open Centre →',
                    onAction: () => context.go(AppRoutes.adminInvestigations),
                    child: Column(
                      children: [
                        for (final a in alerts.take(4)) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${a.category.label} • ${a.batchId}',
                                        style: AppTypography.label(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        a.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTypography.body(
                                          color: AppColors.charcoalMuted,
                                        ).copyWith(fontSize: 12.5),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GlStatusBadge(
                                  label: a.status.label,
                                  tone: a.status == InvestigationStatus.open
                                      ? GlBadgeTone.vermilion
                                      : GlBadgeTone.ivory,
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: AppColors.borderSubtle),
                        ],
                      ],
                    ),
                  ),
                  right: _SectionPanel(
                    title: 'Organisation Verification Queue',
                    actionLabel: 'Manage KYB →',
                    onAction: () => context.go(AppRoutes.adminVerification),
                    child: Column(
                      children: [
                        for (final v in verifications) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        v.organisationName,
                                        style: AppTypography.label(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${v.city} • ${v.capabilities.join(', ')}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTypography.body(
                                          color: AppColors.charcoalMuted,
                                        ).copyWith(fontSize: 12.5),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GlStatusBadge(
                                  label: v.status.label,
                                  tone: v.status == VerificationStatus.verified
                                      ? GlBadgeTone.mustard
                                      : GlBadgeTone.vermilion,
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: AppColors.borderSubtle),
                        ],
                      ],
                    ),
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

class _AdminMetricBlock extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _AdminMetricBlock({
    super.key,
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 205,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.charcoal, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 11.5),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTypography.metric(fontSize: 30, color: accent),
          ),
        ],
      ),
    );
  }
}

class _SectionPanel extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onAction;
  final Widget child;

  const _SectionPanel({
    required this.title,
    required this.actionLabel,
    required this.onAction,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.charcoal, width: 1.5),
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
              Text(title, style: AppTypography.subheading(fontSize: 19)),
              TextButton(onPressed: onAction, child: Text(actionLabel)),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _ResponsiveTwoCol extends StatelessWidget {
  final Widget left;
  final Widget right;

  const _ResponsiveTwoCol({required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: left),
          const SizedBox(width: AppTokens.spaceLg),
          Expanded(child: right),
        ],
      );
    }
    return Column(
      children: [
        left,
        const SizedBox(height: AppTokens.spaceLg),
        right,
      ],
    );
  }
}

