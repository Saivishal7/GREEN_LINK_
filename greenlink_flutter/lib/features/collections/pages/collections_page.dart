import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../../recovery/services/recovery_controller.dart';
import '../data/collections_demo_data.dart';
import '../models/collection_models.dart';
import '../services/collections_controller.dart';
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
        content: Text('Demo Mode: Collection request "${res.title}" created.'),
      ),
    );
  }

  Future<void> _assignPartner(CollectionRequest req) async {
    final partners = CollectionsDemoData.collectionPartners;
    var selected = partners.first;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Assign Collection Partner',
                    style: AppTypography.subheading(fontSize: 20),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  DropdownButtonFormField<({String id, String name, String facility})>(
                    initialValue: selected,
                    isExpanded: true,
                    items: [
                      for (final p in partners)
                        DropdownMenuItem(value: p, child: Text(p.name)),
                    ],
                    onChanged: (v) {
                      if (v != null) setDialogState(() => selected = v);
                    },
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GlButton(
                        label: 'Cancel',
                        variant: GlButtonVariant.outline,
                        onPressed: () => Navigator.of(ctx).pop(false),
                      ),
                      const SizedBox(width: 8),
                      GlButton(
                        key: const Key('col_assign_confirm'),
                        label: 'Assign',
                        onPressed: () => Navigator.of(ctx).pop(true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (confirmed == true) {
      collectionsController.assignPartner(
        requestId: req.id,
        partnerOrgId: selected.id,
        partnerOrgName: selected.name,
        targetFacilityName: selected.facility,
        actorOrgName: demoSessionController.activeOrganisation.name,
      );
    }
  }

  Future<void> _recordCollected(CollectionRequest req) async {
    final result = await showDialog<({double qty, String note})>(
      context: context,
      builder: (_) => _RecordCollectedDialog(
        initialQty: req.estimatedQuantity,
        unit: req.unit,
      ),
    );
    if (result != null) {
      collectionsController.markCollected(
        requestId: req.id,
        actualQuantity: result.qty,
        actorOrgName: demoSessionController.activeOrganisation.name,
        note: result.note,
      );
    }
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
          'Demo Mode: Received at facility and created Recovery Batch $batchId.',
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
        final filtered = _statusFilter == null
            ? all
            : all.where((r) => r.status == _statusFilter).toList();

        final pendingAssignments = all
            .where(
              (r) =>
                  r.status == CollectionStatus.materialReported ||
                  r.status == CollectionStatus.collectionRequested ||
                  r.status == CollectionStatus.collectionAssigned,
            )
            .length;
        final scheduled = all
            .where((r) => r.status == CollectionStatus.pickupScheduled)
            .length;
        final inProgress = all
            .where(
              (r) =>
                  r.status == CollectionStatus.acceptedByPartner ||
                  r.status == CollectionStatus.collected ||
                  r.status == CollectionStatus.receivedAtFacility,
            )
            .length;
        final completed =
            all.where((r) => r.status == CollectionStatus.completed).length;

        final canReport = collectionsController.canReportMaterial(org);
        final canAssign = collectionsController.canAssignPartner(org);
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
                        eyebrow: 'Collection Management • Simulated Workflow',
                        badgeTone: GlBadgeTone.vermilion,
                        title: 'Material Reporting & Collection Coordination',
                        subtitle:
                            'Track material intake from initial reporting through partner assignment, pickup scheduling, and facility reception.',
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
                // Summary metrics
                Wrap(
                  spacing: AppTokens.spaceMd,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    _ColMetricTile('Total Requests', '${all.length}'),
                    _ColMetricTile('Pending Assignment', '$pendingAssignments'),
                    _ColMetricTile('Scheduled Pickups', '$scheduled'),
                    _ColMetricTile('In Progress', '$inProgress'),
                    _ColMetricTile('Completed', '$completed'),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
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
                    badgeTone: _toneFor(filtered[i].status),
                    isExpanded: _expandedRequestId == filtered[i].id,
                    canAssign: canAssign,
                    canOperate: canOperate,
                    canReceive: canReceive,
                    onToggleExpand: () => setState(() {
                      _expandedRequestId = _expandedRequestId == filtered[i].id
                          ? null
                          : filtered[i].id;
                    }),
                    onAssignPartner: () => _assignPartner(filtered[i]),
                    onAccept: () => collectionsController.respondToAssignment(
                      requestId: filtered[i].id,
                      accept: true,
                      actorOrgName: org.name,
                    ),
                    onReject: () => collectionsController.respondToAssignment(
                      requestId: reqId(filtered[i]),
                      accept: false,
                      actorOrgName: org.name,
                    ),
                    onSchedule: () => collectionsController.schedulePickup(
                      requestId: filtered[i].id,
                      scheduledDate:
                          DateTime.now().add(const Duration(days: 1)),
                      actorOrgName: org.name,
                    ),
                    onMarkCollected: () => _recordCollected(filtered[i]),
                    onReceiveAtFacility: () => _receiveAtFacility(filtered[i]),
                    onMarkCompleted: () => collectionsController.markCompleted(
                      requestId: filtered[i].id,
                      actorOrgName: org.name,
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

  String reqId(CollectionRequest r) => r.id;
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
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: 4),
          Text(value, style: AppTypography.metric(fontSize: 28)),
        ],
      ),
    );
  }
}

class _CollectionRequestCard extends StatelessWidget {
  final CollectionRequest request;
  final GlBadgeTone badgeTone;
  final bool isExpanded;
  final bool canAssign;
  final bool canOperate;
  final bool canReceive;
  final VoidCallback onToggleExpand;
  final VoidCallback onAssignPartner;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onSchedule;
  final VoidCallback onMarkCollected;
  final VoidCallback onReceiveAtFacility;
  final VoidCallback onMarkCompleted;
  final VoidCallback onOpenRecovery;

  const _CollectionRequestCard({
    required this.request,
    required this.badgeTone,
    required this.isExpanded,
    required this.canAssign,
    required this.canOperate,
    required this.canReceive,
    required this.onToggleExpand,
    required this.onAssignPartner,
    required this.onAccept,
    required this.onReject,
    required this.onSchedule,
    required this.onMarkCollected,
    required this.onReceiveAtFacility,
    required this.onMarkCompleted,
    required this.onOpenRecovery,
  });

  @override
  Widget build(BuildContext context) {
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
                  GlStatusBadge(label: request.materialCategory, tone: GlBadgeTone.ivory),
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
            'Source: ${request.sourceOrgName} • Pickup: ${request.pickupAddress}',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          if (request.assignment != null) ...[
            const SizedBox(height: 4),
            Text(
              'Partner: ${request.assignment!.partnerOrgName}${request.assignment!.targetFacilityName != null ? ' → ${request.assignment!.targetFacilityName}' : ''}',
              style: AppTypography.label(fontSize: 13),
            ),
          ],
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (canAssign &&
                  (request.status == CollectionStatus.materialReported ||
                      request.status == CollectionStatus.collectionRequested ||
                      request.status == CollectionStatus.rejected))
                GlButton(
                  key: Key('col_assign_${request.id}'),
                  label: 'Assign Partner',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onAssignPartner,
                ),
              if (canOperate &&
                  request.status == CollectionStatus.collectionAssigned) ...[
                GlButton(
                  key: Key('col_accept_${request.id}'),
                  label: 'Accept Assignment',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onAccept,
                ),
                GlButton(
                  label: 'Reject',
                  variant: GlButtonVariant.outline,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onReject,
                ),
              ],
              if (canOperate &&
                  request.status == CollectionStatus.acceptedByPartner)
                GlButton(
                  key: Key('col_schedule_${request.id}'),
                  label: 'Schedule Pickup',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onSchedule,
                ),
              if (canOperate &&
                  request.status == CollectionStatus.pickupScheduled)
                GlButton(
                  key: Key('col_collect_${request.id}'),
                  label: 'Mark Collected',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  onPressed: onMarkCollected,
                ),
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
                  label: 'Complete Collection',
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
                  .copyWith(fontSize: 10),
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

class _RecordCollectedDialog extends StatefulWidget {
  final double initialQty;
  final String unit;

  const _RecordCollectedDialog({
    required this.initialQty,
    required this.unit,
  });

  @override
  State<_RecordCollectedDialog> createState() => _RecordCollectedDialogState();
}

class _RecordCollectedDialogState extends State<_RecordCollectedDialog> {
  late final TextEditingController _qtyCtrl;
  final _noteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _qtyCtrl = TextEditingController(
      text: widget.initialQty.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Record Collected Quantity',
                style: AppTypography.subheading(fontSize: 20),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('col_actual_qty_field'),
                controller: _qtyCtrl,
                label: 'Actual Collected (${widget.unit})',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                controller: _noteCtrl,
                label: 'Collection Notes (Optional)',
                maxLines: 2,
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                runSpacing: 8,
                children: [
                  GlButton(
                    label: 'Cancel',
                    variant: GlButtonVariant.outline,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  GlButton(
                    key: const Key('col_mark_collected_confirm'),
                    label: 'Confirm Collected',
                    onPressed: () {
                      final qty = double.tryParse(_qtyCtrl.text.trim()) ??
                          widget.initialQty;
                      Navigator.of(context).pop((
                        qty: qty,
                        note: _noteCtrl.text.trim(),
                      ));
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

