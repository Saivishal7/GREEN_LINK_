import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/models/collection_models.dart';
import '../../collections/services/collections_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../../repairs/services/repairs_controller.dart';
import '../../repairs/widgets/repair_request_dialog.dart';
import '../../rewards/models/rewards_models.dart';
import '../../rewards/services/green_points_controller.dart';
import 'quick_report_flow.dart';

/// Mobile-first Household Home Experience integrated into the GreenLink workspace.
class HouseholdHomeView extends StatelessWidget {
  final DemoOrganisationContext household;

  const HouseholdHomeView({
    super.key,
    required this.household,
  });

  String _friendlyStatus(CollectionStatus status) {
    return switch (status) {
      CollectionStatus.materialReported ||
      CollectionStatus.collectionRequested =>
        'Requested',
      CollectionStatus.collectionAssigned ||
      CollectionStatus.acceptedByPartner =>
        'Assigned',
      CollectionStatus.pickupScheduled => 'Pickup Scheduled',
      CollectionStatus.collected => 'Collected',
      CollectionStatus.receivedAtFacility => 'Received',
      CollectionStatus.completed => 'Completed',
      CollectionStatus.rejected => 'Needs Reschedule',
    };
  }

  double _statusProgress(CollectionStatus status) {
    return switch (status) {
      CollectionStatus.materialReported ||
      CollectionStatus.collectionRequested =>
        0.18,
      CollectionStatus.collectionAssigned ||
      CollectionStatus.acceptedByPartner =>
        0.35,
      CollectionStatus.pickupScheduled => 0.55,
      CollectionStatus.collected => 0.72,
      CollectionStatus.receivedAtFacility => 0.88,
      CollectionStatus.completed => 1.0,
      CollectionStatus.rejected => 0.1,
    };
  }

  Future<void> _openQuickReport(BuildContext context) async {
    final created = await QuickReportFlowDialog.show(context);
    if (created == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pickup request submitted! Track it below.'),
        ),
      );
    }
  }

  Future<void> _openRepairRequest(BuildContext context) async {
    final createdId = await RepairRequestDialog.show(context);
    if (createdId != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Repair request $createdId submitted! Track it in Repair Services.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        collectionsController,
        greenPointsController,
        repairsController,
      ]),
      builder: (context, _) {
        final allRequests = collectionsController.requests;
        final activeRequests = allRequests
            .where((r) => r.status != CollectionStatus.completed)
            .take(2)
            .toList();
        final recentContributions = allRequests.take(3).toList();
        final householdPoints =
            greenPointsController.availablePoints(GreenWalletScope.household);

        return Column(
          key: const Key('household_home_view'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting + Location + Primary Report Material CTA
            GlCard(
              backgroundColor: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GlStatusBadge(
                    label: 'Household Recycling',
                    tone: GlBadgeTone.mustard,
                    icon: Icons.home_outlined,
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  Text(
                    'Hello, Ananya',
                    style: AppTypography.heading(fontSize: 28),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: AppColors.vermilion,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '${household.name} • ${household.city}',
                          style: AppTypography.body(color: AppColors.charcoalMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  GlButton(
                    key: const Key('household_report_cta'),
                    label: 'Report Material for Pickup',
                    icon: Icons.add_box_outlined,
                    fullWidth: true,
                    onPressed: () => _openQuickReport(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),

            // Prominent Request Repair Service Card
            GlCard(
              key: const Key('household_repair_card'),
              backgroundColor: AppColors.ivorySubtle,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.mustard,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
                          border: Border.all(
                            color: AppColors.charcoal,
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.build_circle_outlined,
                          size: 22,
                          color: AppColors.charcoal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Repair Instead of Discard',
                              style: AppTypography.subheading(fontSize: 18),
                            ),
                            Text(
                              'Get quotes from verified local repair partners for electronics, appliances & furniture.',
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      GlButton(
                        key: const Key('household_repair_cta'),
                        label: 'Request Repair Service',
                        icon: Icons.build_outlined,
                        onPressed: () => _openRepairRequest(context),
                      ),
                      GlButton(
                        key: const Key('household_view_repairs_btn'),
                        label:
                            'Track Repairs (${repairsController.requests.length})',
                        variant: GlButtonVariant.outline,
                        onPressed: () => context.go(AppRoutes.repairs),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),

            // Gamification Foundation: Clickable Green Points + Weekly / Monthly Goals
            InkWell(
              key: const Key('household_green_points_tap'),
              onTap: () => context.go(AppRoutes.rewards),
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
              child: GlCard(
                key: const Key('household_gamification_card'),
                backgroundColor: AppColors.charcoal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'GREEN POINTS WALLET',
                          style: AppTypography.eyebrow(color: AppColors.mustard),
                        ),
                        const GlStatusBadge(
                          label: 'Open Rewards →',
                          tone: GlBadgeTone.ivory,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$householdPoints pts',
                      style: AppTypography.metric(
                        fontSize: 38,
                        color: AppColors.white,
                      ),
                    ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Text(
                    'Weekly Goal: 2 of 3 pickups completed',
                    style: AppTypography.label(
                      fontSize: 14,
                      color: AppColors.ivory,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: 0.67,
                    minHeight: 8,
                    backgroundColor: AppColors.charcoalMuted,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.mustard),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Monthly Goal: 14 / 20 kg recycled',
                    style: AppTypography.label(
                      fontSize: 14,
                      color: AppColors.ivory,
                    ),
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: 0.70,
                    minHeight: 8,
                    backgroundColor: AppColors.charcoalMuted,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.blush),
                  ),
                ],
              ),
            ),
            ),
            const SizedBox(height: AppTokens.spaceLg),

            // Active Collection Status
            GlCard(
              key: const Key('household_active_collections'),
              backgroundColor: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Active Collection Status',
                          style: AppTypography.subheading(fontSize: 20),
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go(AppRoutes.collections),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Requested → Assigned → Pickup Scheduled → Collected → Received → Completed',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 13),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  if (activeRequests.isEmpty)
                    Text(
                      'No active pickups right now. Tap Report Material above to schedule one.',
                      style: AppTypography.body(color: AppColors.charcoalMuted),
                    )
                  else
                    for (final req in activeRequests) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.ivory,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
                          border: Border.all(color: AppColors.charcoal),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              alignment: WrapAlignment.spaceBetween,
                              children: [
                                Text(
                                  req.materialTitle,
                                  style: AppTypography.label(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                GlStatusBadge(
                                  label: _friendlyStatus(req.status),
                                  tone: GlBadgeTone.mustard,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: _statusProgress(req.status),
                              minHeight: 6,
                              backgroundColor: AppColors.white,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.vermilion,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),

            // Recent Contributions
            GlCard(
              backgroundColor: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Contributions',
                    style: AppTypography.subheading(fontSize: 20),
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  for (final item in recentContributions) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.recycling_rounded,
                            size: 18,
                            color: AppColors.vermilion,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.materialTitle,
                                  style: AppTypography.label(fontSize: 14),
                                ),
                                Text(
                                  '${item.estimatedQuantity.toStringAsFixed(0)} ${item.unit} • ${_friendlyStatus(item.status)}',
                                  style: AppTypography.body(
                                    color: AppColors.charcoalMuted,
                                  ).copyWith(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: AppColors.borderSubtle),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),

            // Rewards Preview (Navigates to Rewards Marketplace)
            InkWell(
              key: const Key('household_rewards_preview_tap'),
              onTap: () => context.go(AppRoutes.rewards),
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
              child: GlCard(
                key: const Key('household_rewards_preview'),
                backgroundColor: AppColors.ivorySubtle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Rewards Catalogue',
                          style: AppTypography.subheading(fontSize: 20),
                        ),
                        const GlStatusBadge(
                          label: 'Redeem Points →',
                          tone: GlBadgeTone.blush,
                        ),
                      ],
                    ),
                  const SizedBox(height: 8),
                  Text(
                    'Upcoming community incentives earned from verified household drop-offs and pickups:',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: const [
                      GlStatusBadge(
                        label: '250 pts • Sustainable Living Gift Card',
                        tone: GlBadgeTone.ivory,
                      ),
                      GlStatusBadge(
                        label: '300 pts • Priority E-Waste Pickup',
                        tone: GlBadgeTone.ivory,
                      ),
                      GlStatusBadge(
                        label: '350 pts • Refurbished Tech Coupon',
                        tone: GlBadgeTone.ivory,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ),
          ],
        );
      },
    );
  }
}

