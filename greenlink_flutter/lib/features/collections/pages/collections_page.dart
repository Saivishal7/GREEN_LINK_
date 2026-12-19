import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../../household/widgets/quick_report_flow.dart';
import '../../recovery/services/recovery_controller.dart';
import '../models/collection_models.dart';
import '../models/collection_operations_models.dart';
import '../services/collections_controller.dart';
import '../widgets/collection_org_dialogs.dart';
import '../widgets/collection_transaction_panel.dart';
import '../widgets/report_material_dialog.dart';

/// Collection Coordination workflow page (/collections).
class CollectionsPage extends StatefulWidget {
  const CollectionsPage({super.key});

  @override
  State<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends State<CollectionsPage> {
  CollectionStatus? _statusFilter;
  String? _expandedRequestId;
  String? _selectedCollectorIdFilter;

  GlBadgeTone _toneFor(CollectionStatus status) {
    return switch (status) {
      CollectionStatus.materialReported => GlBadgeTone.ivory,
      CollectionStatus.collectionRequested => GlBadgeTone.mustard,
      CollectionStatus.collectionAssigned => GlBadgeTone.blush,
      CollectionStatus.acceptedByPartner => GlBadgeTone.rose,
      CollectionStatus.pickupScheduled => GlBadgeTone.mustard,
      CollectionStatus.collected => GlBadgeTone.vermilion,
      CollectionStatus.receivedAtFacility => GlBadgeTone.blush,
      CollectionStatus.completed => GlBadgeTone.charcoal,
      CollectionStatus.rejected => GlBadgeTone.vermilion,
    };
  }

  Future<void> _openReportDialog() async {
    if (demoSessionController.activePerspective ==
        DemoStakeholderPerspective.household) {
      final created = await QuickReportFlowDialog.show(context);
      if (created == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pickup request submitted!'),
          ),
        );
      }
      return;
    }

    final res = await ReportMaterialDialog.show(context);
    if (res == null) return;
    collectionsController.createRequest(
      materialTitle: res.title,
      materialCategory: res.category,
      description: res.description,
      estimatedQuantity: res.quantity,
      unit: res.unit,
      sourceOrg: demoSessionController.activeOrganisation,
      pickupAddress: res.address,
      contactInfo: res.contact,
      preferredPickupDate: res.preferredDate,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Collection request "${res.title}" created.'),
      ),
    );
  }

  Future<void> _assignAndSchedule(
    CollectionRequest req,
    DemoOrganisationContext org, {
    bool isReschedule = false,
  }) async {
    final staff = collectionsController.staffForOrg(org.id);
    final currentAssignment = collectionsController.internalAssignmentFor(req.id);
    final currentSchedule = collectionsController.scheduleFor(req.id);
    final initialCollector = currentAssignment != null
        ? staff
            .where((s) => s.id == currentAssignment.collectorId)
            .firstOrNull
        : null;

    final result = await AssignCollectorAndScheduleDialog.show(
      context,
      staff: staff,
      initialCollector: initialCollector,
      initialDate: currentSchedule?.pickupDate,
      initialTimeSlot: currentSchedule?.timeSlot,
      initialInstructions: currentSchedule?.instructions,
      isReschedule: isReschedule,
    );
    if (result == null) return;

    final assignedOk = collectionsController.assignInternalCollector(
      requestId: req.id,
      actingOrg: org,
      collector: result.collector,
      assignedByMemberName: 'Operations Lead (${org.name})',
      instructions: result.instructions,
    );
    if (!assignedOk) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Not authorised to modify another organisation\'s assignment.'),
          ),
        );
      }
      return;
    }

    collectionsController.scheduleCollection(
      requestId: req.id,
      actingOrg: org,
      pickupDate: result.pickupDate,
      timeSlot: result.timeSlot,
      instructions: result.instructions,
    );
  }

  Future<void> _recordCollected(CollectionRequest req) async {
    final result = await RecordCollectionCompletionDialog.show(
      context,
      estimatedQty: req.estimatedQuantity,
      unit: req.unit,
    );
    if (result != null) {
      collectionsController.markCollected(
        requestId: req.id,
        actualQuantity: result.qty,
        actorOrgName: demoSessionController.activeOrganisation.name,
        discrepancyNote: result.discrepancyNote,
        note: result.note,
        photo: result.photo,
      );
    }
  }

  Future<void> _recordPayment(CollectionRequest req) async {
    final tx = collectionsController.transactionFor(req.id);
    if (tx == null) return;
    final res = await RecordPaymentDialog.show(
      context,
      outstandingInr: tx.outstandingBalanceInr,
    );
    if (res == null) return;
    collectionsController.recordPayment(
      requestId: req.id,
      method: res.method,
      amountInr: res.amountInr,
      recordedBy: demoSessionController.activeOrganisation.name,
      note: res.note,
    );
  }

  void _receiveAtFacility(CollectionRequest req) {
    final org = demoSessionController.activeOrganisation;
    final batchId = recoveryController.receiveFromCollection(
      collectionId: req.id,
      originalMaterial: req.materialTitle,
      sourceOrganisation: req.sourceOrgName,
      collectionPartner: req.assignment?.partnerOrgName ?? 'Direct Delivery',
      receivingFacility: req.assignment?.targetFacilityName ?? org.name,
      processingOrganisation: org.name,
      receivedQuantity: req.actualCollectedQuantity ?? req.estimatedQuantity,
      unit: req.unit,
    );
    collectionsController.markReceivedAtFacility(
      requestId: req.id,
      actorOrgName: org.name,
      linkedBatchId: batchId,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Received at facility and created Recovery Batch $batchId.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pagePad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return ListenableBuilder(
      listenable: Listenable.merge([
        demoSessionController,
        collectionsController,
      ]),
      builder: (context, _) {
        final org = demoSessionController.activeOrganisation;
        final all = collectionsController.requests;
        final orgStaff = collectionsController.staffForOrg(org.id);

        var filtered = _statusFilter == null
            ? all
            : all.where((r) => r.status == _statusFilter).toList();
        if (_selectedCollectorIdFilter != null) {
          filtered = filtered.where((r) {
            final assigned = collectionsController.internalAssignmentFor(r.id);
            return assigned?.collectorId == _selectedCollectorIdFilter;
          }).toList();
        }

        final now = DateTime.now();
        final pendingRequests = all
            .where(
              (r) =>
                  r.status == CollectionStatus.materialReported ||
                  r.status == CollectionStatus.collectionRequested,
            )
            .length;
        final todaysPickups = all.where((r) {
          final sched = collectionsController.scheduleFor(r.id)?.pickupDate ??
              r.scheduledPickupDate;
          if (sched == null) return false;
          return sched.year == now.year &&
              sched.month == now.month &&
              sched.day == now.day;
        }).length;
        final activeCollectors = all
            .map((r) => collectionsController.internalAssignmentFor(r.id)?.collectorId)
            .whereType<String>()
            .toSet()
            .length;
        final completedCount =
            all.where((r) => r.status == CollectionStatus.completed).length;

        final totalMaterialCollected = all.fold<double>(
          0,
          (sum, r) => sum + (r.actualCollectedQuantity ?? 0),
        );

        double payableToProviders = 0;
        double feesReceivable = 0;
        double outstandingSettlements = 0;
        for (final r in all) {
          final tx = collectionsController.transactionFor(r.id);
          if (tx == null || tx.verifiedQuantity == null) continue;
          if (tx.transactionType ==
              CollectionTransactionType.collectorPaysProvider) {
            payableToProviders += tx.finalPayableAmountInr;
          } else {
            feesReceivable += tx.finalPayableAmountInr;
          }
          outstandingSettlements += tx.outstandingBalanceInr;
        }

        final canReport = collectionsController.canReportMaterial(org);
        final canOperate = collectionsController.canOperateCollection(org);
        final canReceive = collectionsController.canReceiveAtFacility(org);

        return SingleChildScrollView(
          child: ResponsiveContainer(
            padding: EdgeInsets.all(pagePad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: AppTokens.spaceLg,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: const GlSectionHeader(
                        eyebrow: 'Collection Management • Active Operations',
                        badgeTone: GlBadgeTone.vermilion,
                        title: 'Material Reporting & Collection Coordination',
                        subtitle:
                            'Accept requests at the organisation level, assign internal collectors, verify quantities, and track payment settlements.',
                      ),
                    ),
                    if (canReport)
                      GlButton(
                        key: const Key('col_report_material_button'),
                        label: 'Report Material',
                        icon: Icons.add_box_outlined,
                        iconTrailing: false,
                        onPressed: _openReportDialog,
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // Collection Organisation Dashboard Metrics
                Wrap(
                  key: const Key('col_dashboard_metrics'),
                  spacing: AppTokens.spaceMd,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    _ColMetricTile('Pending Requests', '$pendingRequests'),
                    _ColMetricTile("Today's Pickups", '$todaysPickups'),
                    _ColMetricTile('Active Collectors', '$activeCollectors'),
                    _ColMetricTile('Completed', '$completedCount'),
                    _ColMetricTile(
                      'Collected Volume',
                      '${totalMaterialCollected.toStringAsFixed(0)} kg',
                    ),
                    _ColMetricTile(
                      'Payable to Providers',
                      '₹${payableToProviders.toStringAsFixed(0)}',
                    ),
                    _ColMetricTile(
                      'Fees Receivable',
                      '₹${feesReceivable.toStringAsFixed(0)}',
                    ),
                    _ColMetricTile(
                      'Outstanding',
                      '₹${outstandingSettlements.toStringAsFixed(0)}',
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // Collector Job Filter (My Assigned Jobs)
                if (canOperate) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'COLLECTOR VIEW:',
                        style: AppTypography.eyebrow(
                          color: AppColors.charcoalMuted,
                        ).copyWith(fontSize: 12),
                      ),
                      ChoiceChip(
                        label: const Text('All Jobs'),
                        selected: _selectedCollectorIdFilter == null,
                        selectedColor: AppColors.charcoal,
                        backgroundColor: AppColors.white,
                        labelStyle: AppTypography.label(
                          fontSize: 12.5,
                          color: _selectedCollectorIdFilter == null
                              ? AppColors.white
                              : AppColors.charcoal,
                        ),
                        side: const BorderSide(color: AppColors.charcoal),
                        onSelected: (_) =>
                            setState(() => _selectedCollectorIdFilter = null),
                      ),
                      for (final staff in orgStaff)
                        ChoiceChip(
                          key: Key('col_filter_staff_${staff.id}'),
                          label: Text('${staff.name} Jobs'),
                          selected: _selectedCollectorIdFilter == staff.id,
                          selectedColor: AppColors.vermilion,
                          backgroundColor: AppColors.white,
                          labelStyle: AppTypography.label(
                            fontSize: 12.5,
                            color: _selectedCollectorIdFilter == staff.id
                                ? AppColors.white
                                : AppColors.charcoal,
                          ),
                          side: const BorderSide(color: AppColors.charcoal),
                          onSelected: (_) => setState(
                            () => _selectedCollectorIdFilter =
                                _selectedCollectorIdFilter == staff.id
                                    ? null
                                    : staff.id,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                ],

                // Status filter chips
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: _statusFilter == null,
                      selectedColor: AppColors.charcoal,
                      backgroundColor: AppColors.white,
                      labelStyle: AppTypography.label(
                        fontSize: 12,
                        color: _statusFilter == null
                            ? AppColors.white
                            : AppColors.charcoal,
                      ),
                      side: const BorderSide(color: AppColors.charcoal),
                      onSelected: (_) => setState(() => _statusFilter = null),
                    ),
                    for (final s in CollectionStatus.values)
                      ChoiceChip(
                        label: Text(s.label),
                        selected: _statusFilter == s,
                        selectedColor: AppColors.charcoal,
                        backgroundColor: AppColors.white,
                        labelStyle: AppTypography.label(
                          fontSize: 12,
                          color: _statusFilter == s
                              ? AppColors.white
                              : AppColors.charcoal,
                        ),
                        side: const BorderSide(color: AppColors.charcoal),
                        onSelected: (_) => setState(() => _statusFilter = s),
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                for (int i = 0; i < filtered.length; i++) ...[
                  _CollectionRequestCard(
                    request: filtered[i],
                    internalAssignment: collectionsController
                        .internalAssignmentFor(filtered[i].id),
                    schedule:
                        collectionsController.scheduleFor(filtered[i].id),
                    transaction:
                        collectionsController.transactionFor(filtered[i].id),
                    collectionPhoto: collectionsController
                        .collectionPhotoFor(filtered[i].id),
                    badgeTone: _toneFor(filtered[i].status),
                    isExpanded: _expandedRequestId == filtered[i].id,
                    canOperate: canOperate,
                    canManageAssignment: collectionsController
                        .canManageCollectionAssignment(filtered[i].id, org),
                    canReceive: canReceive,
                    onToggleExpand: () => setState(() {
                      _expandedRequestId = _expandedRequestId == filtered[i].id
                          ? null
                          : filtered[i].id;
                    }),
                    onAcceptOrg: () =>
                        collectionsController.acceptRequestByOrg(
                      requestId: filtered[i].id,
                      org: org,
                    ),
                    onAssignAndSchedule: () =>
                        _assignAndSchedule(filtered[i], org),
                    onReschedule: () => _assignAndSchedule(
                      filtered[i],
                      org,
                      isReschedule: true,
                    ),
                    onCancelAssignment: () =>
                        collectionsController.cancelCollectorAssignment(
                      requestId: filtered[i].id,
                      actingOrg: org,
                    ),
                    onStartCollection: () =>
                        collectionsController.startCollection(
                      requestId: filtered[i].id,
                      actorOrgName: org.name,
                    ),
                    onMarkCollected: () => _recordCollected(filtered[i]),
                    onReceiveAtFacility: () => _receiveAtFacility(filtered[i]),
                    onMarkCompleted: () => collectionsController.markCompleted(
                      requestId: filtered[i].id,
                      actorOrgName: org.name,
                    ),
                    onChangeTxType: (type) =>
                        collectionsController.setTransactionType(
                      requestId: filtered[i].id,
                      type: type,
                    ),
                    onRecordPayment: () => _recordPayment(filtered[i]),
                    onMarkSettled: () =>
                        collectionsController.markPaymentSettled(
                      requestId: filtered[i].id,
                      actorName: org.name,
                    ),
                    onOpenRecovery: () => context.go(AppRoutes.recovery),
                  ),
                  if (i < filtered.length - 1)
                    const SizedBox(height: AppTokens.spaceMd),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ColMetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _ColMetricTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(value, style: AppTypography.metric(fontSize: 26)),
        ],
      ),
    );
  }
}

class _CollectionRequestCard extends StatelessWidget {
  final CollectionRequest request;
  final InternalCollectorAssignment? internalAssignment;
  final CollectionSchedule? schedule;
  final CollectionTransaction? transaction;
  final GlPickedImage? collectionPhoto;
  final GlBadgeTone badgeTone;
  final bool isExpanded;
  final bool canOperate;
  final bool canManageAssignment;
  final bool canReceive;
  final VoidCallback onToggleExpand;
  final VoidCallback onAcceptOrg;
  final VoidCallback onAssignAndSchedule;
  final VoidCallback onReschedule;
  final VoidCallback onCancelAssignment;
  final VoidCallback onStartCollection;
  final VoidCallback onMarkCollected;
  final VoidCallback onReceiveAtFacility;
  final VoidCallback onMarkCompleted;
  final ValueChanged<CollectionTransactionType> onChangeTxType;
  final VoidCallback onRecordPayment;
  final VoidCallback onMarkSettled;
  final VoidCallback onOpenRecovery;

  const _CollectionRequestCard({
    required this.request,
    required this.internalAssignment,
    required this.schedule,
    required this.transaction,
    required this.collectionPhoto,
    required this.badgeTone,
    required this.isExpanded,
    required this.canOperate,
    required this.canManageAssignment,
    required this.canReceive,
    required this.onToggleExpand,
    required this.onAcceptOrg,
    required this.onAssignAndSchedule,
    required this.onReschedule,
    required this.onCancelAssignment,
    required this.onStartCollection,
    required this.onMarkCollected,
    required this.onReceiveAtFacility,
    required this.onMarkCompleted,
    required this.onChangeTxType,
    required this.onRecordPayment,
    required this.onMarkSettled,
    required this.onOpenRecovery,
  });

  @override
  Widget build(BuildContext context) {
    final isOpen = request.status == CollectionStatus.materialReported ||
        request.status == CollectionStatus.collectionRequested ||
        request.status == CollectionStatus.rejected;

    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    request.id,
                    style: AppTypography.eyebrow(color: AppColors.vermilion),
                  ),
                  GlStatusBadge(
                    label: request.materialCategory,
                    tone: GlBadgeTone.ivory,
                  ),
                  GlStatusBadge(label: request.status.label, tone: badgeTone),
                ],
              ),
              Text(
                '${(request.actualCollectedQuantity ?? request.estimatedQuantity).toStringAsFixed(0)} ${request.unit}',
                style: AppTypography.metric(fontSize: 22),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            request.materialTitle,
            style: AppTypography.subheading(fontSize: 20),
          ),
          const SizedBox(height: 4),
          Text(
            'Provider: ${request.sourceOrgName} • Pickup: ${request.pickupAddress} • Contact: ${request.contactInfo}',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          if (request.assignment != null || internalAssignment != null) ...[
            const SizedBox(height: 4),
            Text(
              'Collection Org: ${internalAssignment?.collectionOrgName ?? request.assignment?.partnerOrgName}'
              '${internalAssignment != null ? ' • Collector: ${internalAssignment!.collectorName}' : ''}',
              style: AppTypography.label(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (schedule != null) ...[
            const SizedBox(height: 2),
            Text(
              'Scheduled: ${schedule!.pickupDate.day}/${schedule!.pickupDate.month}/${schedule!.pickupDate.year} (${schedule!.timeSlot})'
              '${schedule!.rescheduledCount > 0 ? ' • Rescheduled ${schedule!.rescheduledCount}x' : ''}',
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 12.5),
            ),
          ],
          if (collectionPhoto != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              child: Image.memory(
                collectionPhoto!.bytes,
                height: 90,
                width: 150,
                fit: BoxFit.cover,
              ),
            ),
          ],
          if (transaction != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            CollectionTransactionPanel(
              transaction: transaction!,
              canManagePayments: canOperate && canManageAssignment,
              onChangeType: onChangeTxType,
              onRecordPayment: onRecordPayment,
              onMarkSettled: onMarkSettled,
            ),
          ],
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (canOperate && isOpen)
                GlButton(
                  key: Key('col_accept_org_${request.id}'),
                  label: 'Accept Collection',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onAcceptOrg,
                ),
              if (canManageAssignment &&
                  (request.status == CollectionStatus.acceptedByPartner ||
                      request.status == CollectionStatus.collectionAssigned))
                GlButton(
                  key: Key('col_assign_staff_${request.id}'),
                  label: 'Assign Collector & Schedule',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onAssignAndSchedule,
                ),
              if (canManageAssignment &&
                  request.status == CollectionStatus.pickupScheduled) ...[
                GlButton(
                  key: Key('col_reschedule_${request.id}'),
                  label: 'Reschedule',
                  variant: GlButtonVariant.outline,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onReschedule,
                ),
                GlButton(
                  key: Key('col_cancel_assign_${request.id}'),
                  label: 'Cancel Assignment',
                  variant: GlButtonVariant.outline,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onCancelAssignment,
                ),
                GlButton(
                  key: Key('col_start_${request.id}'),
                  label: 'Start Collection',
                  variant: GlButtonVariant.outline,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onStartCollection,
                ),
                GlButton(
                  key: Key('col_collect_${request.id}'),
                  label: 'Confirm Material Received',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onMarkCollected,
                ),
              ],
              if (canReceive && request.status == CollectionStatus.collected)
                GlButton(
                  key: Key('col_receive_${request.id}'),
                  label: 'Receive at Facility',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onReceiveAtFacility,
                ),
              if (canReceive &&
                  request.status == CollectionStatus.receivedAtFacility)
                GlButton(
                  key: Key('col_complete_${request.id}'),
                  label: 'Mark Collection Completed',
                  variant: GlButtonVariant.secondary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onMarkCompleted,
                ),
              if (request.linkedRecoveryBatchId != null)
                GlButton(
                  label: 'Batch ${request.linkedRecoveryBatchId}',
                  variant: GlButtonVariant.outline,
                  icon: Icons.recycling_rounded,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onOpenRecovery,
                ),
              GlButton(
                label: isExpanded ? 'Hide Timeline' : 'View Timeline',
                variant: GlButtonVariant.ghost,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                onPressed: onToggleExpand,
              ),
            ],
          ),
          if (isExpanded) ...[
            const SizedBox(height: AppTokens.spaceMd),
            const Divider(color: AppColors.borderSubtle),
            const SizedBox(height: AppTokens.spaceSm),
            Text(
              'CHAIN-OF-CUSTODY TIMELINE',
              style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 12),
            ),
            const SizedBox(height: 8),
            for (final h in request.history)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 8,
                      color: AppColors.vermilion,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${h.status.label} • ${h.actorOrgName} — ${h.note}',
                        style: AppTypography.body(color: AppColors.charcoal)
                            .copyWith(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}
