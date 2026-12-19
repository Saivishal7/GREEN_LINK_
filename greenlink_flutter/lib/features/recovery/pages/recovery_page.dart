import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../../marketplace/widgets/listing_form_dialog.dart';
import '../models/recovery_models.dart';
import '../services/recovery_controller.dart';
import '../widgets/recovery_dialogs.dart';

/// Material Recovery & Branching Processing workflow page (/recovery).
class RecoveryPage extends StatefulWidget {
  const RecoveryPage({super.key});

  @override
  State<RecoveryPage> createState() => _RecoveryPageState();
}

class _RecoveryPageState extends State<RecoveryPage> {
  RecoveryPath? _pathFilter;

  Future<void> _openInspectDialog(RecoveryBatch batch) async {
    final res = await InspectAndRouteDialog.show(context);
    if (res == null) return;
    recoveryController.recordInspectionAndPath(
      batchId: batch.id,
      inspectorName: res.inspectorName,
      conditionSummary: res.conditionSummary,
      contaminationPercent: res.contaminationPercent,
      selectedPath: res.selectedPath,
      operatorOrgName: demoSessionController.activeOrganisation.name,
      notes: res.notes,
    );
  }

  Future<void> _openAddOutputDialog(RecoveryBatch batch) async {
    final res = await AddOutputDialog.show(
      context,
      defaultUnit: batch.unit,
    );
    if (res == null) return;
    recoveryController.addRecoveredOutput(
      batchId: batch.id,
      output: res.output,
      additionalLoss: res.loss,
    );
  }

  Future<void> _publishOutputToMarketplace(
    RecoveryBatch batch,
    RecoveredMaterialOutput output,
  ) async {
    final org = demoSessionController.activeOrganisation;
    final prepopulated = MaterialListing(
      id: 'MAT-${DateTime.now().millisecondsSinceEpoch % 10000}',
      name: output.materialName,
      category: output.category,
      description:
          'Recovered from batch ${batch.id} (${batch.originalMaterial}). Path: ${batch.selectedPath?.label ?? 'Recovery'}.',
      quantity: output.quantity,
      unit: output.unit,
      grade: output.grade,
      purityPercent: output.purityPercent,
      processingStatus: batch.selectedPath == RecoveryPath.refurbishment ||
              batch.selectedPath == RecoveryPath.reuseRepair
          ? ProcessingStatus.testedAndGraded
          : ProcessingStatus.refined,
      sourceMaterialInfo:
          '${batch.originalMaterial} • Source: ${batch.sourceOrganisation}',
      recoveryMethod:
          '${batch.selectedPath?.label ?? 'Recovery'} @ ${batch.receivingFacility}',
      sellerOrgId: org.id,
      sellerOrgName: org.name,
      location: MaterialLocation(
        facilityName: batch.receivingFacility,
        address: 'Facility Bay, ${org.city}',
        city: org.city.split(',').first.trim(),
        state: org.city.contains(',') ? org.city.split(',').last.trim() : 'IN',
        pinCode: '560100',
        latitude: 12.9716,
        longitude: 77.5946,
      ),
      indicativePricePerUnitInr: output.indicativePricePerUnitInr > 0
          ? output.indicativePricePerUnitInr
          : 100,
      listingDate: DateTime.now(),
      status: ListingStatus.published,
      galleryLabels: const ['Recovered Batch', 'Quality Log'],
      certifications: ['Batch ${batch.id} Traceable'],
    );

    final confirmedListing = await ListingFormDialog.show(
      context,
      activeOrg: org,
      existing: prepopulated,
    );

    if (confirmedListing != null) {
      recoveryController.linkOutputToMarketplaceListing(
        batchId: batch.id,
        outputId: output.id,
        listing: confirmedListing,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Demo Mode: Output published to Marketplace as ${confirmedListing.id} (${confirmedListing.status.label}).',
          ),
        ),
      );
    }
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
        recoveryController,
      ]),
      builder: (context, _) {
        final org = demoSessionController.activeOrganisation;
        final batches = recoveryController.batches;
        final filtered = _pathFilter == null
            ? batches
            : batches.where((b) => b.selectedPath == _pathFilter).toList();

        final awaitingInspection = batches
            .where((b) => b.stage == RecoveryBatchStage.facilityReceived)
            .length;
        final inProcessing = batches
            .where((b) => b.stage == RecoveryBatchStage.inProcessing)
            .length;
        final completed = batches
            .where((b) => b.stage == RecoveryBatchStage.completed)
            .length;
        final totalOutputs = batches.fold<int>(
          0,
          (sum, b) =>
              sum + b.outputs.where((o) => !o.isNonRecoverableResidue).length,
        );

        final canInspect = recoveryController.canInspectOrSegregate(org);
        final canPublish = recoveryController.canPublishToMarketplace(org);

        return SingleChildScrollView(
          child: ResponsiveContainer(
            padding: EdgeInsets.all(pagePad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlSectionHeader(
                  eyebrow: 'Material Recovery • Branching Lifecycle',
                  badgeTone: GlBadgeTone.rose,
                  title: 'Facility Reception, Recovery & Output Traceability',
                  subtitle:
                      'Inspect incoming batches, route into Repair, Refurbishment, Recycling, or Disposal, and publish recovered outputs to the Marketplace.',
                ),
                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  spacing: AppTokens.spaceMd,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    _RecMetricTile('Total Batches', '${batches.length}'),
                    _RecMetricTile('Awaiting Inspection', '$awaitingInspection'),
                    _RecMetricTile('In Processing', '$inProcessing'),
                    _RecMetricTile('Completed', '$completed'),
                    _RecMetricTile('Recoverable Outputs', '$totalOutputs'),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ChoiceChip(
                      label: const Text('All Paths'),
                      selected: _pathFilter == null,
                      selectedColor: AppColors.charcoal,
                      backgroundColor: AppColors.white,
                      labelStyle: AppTypography.label(
                        fontSize: 12,
                        color: _pathFilter == null
                            ? AppColors.white
                            : AppColors.charcoal,
                      ),
                      side: const BorderSide(color: AppColors.charcoal),
                      onSelected: (_) => setState(() => _pathFilter = null),
                    ),
                    for (final p in RecoveryPath.values)
                      ChoiceChip(
                        label: Text(p.label),
                        selected: _pathFilter == p,
                        selectedColor: AppColors.charcoal,
                        backgroundColor: AppColors.white,
                        labelStyle: AppTypography.label(
                          fontSize: 12,
                          color: _pathFilter == p
                              ? AppColors.white
                              : AppColors.charcoal,
                        ),
                        side: const BorderSide(color: AppColors.charcoal),
                        onSelected: (_) => setState(() => _pathFilter = p),
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                for (int i = 0; i < filtered.length; i++) ...[
                  _RecoveryBatchCard(
                    batch: filtered[i],
                    canInspect: canInspect,
                    canProcess: recoveryController.canProcessPath(
                      org,
                      filtered[i].selectedPath,
                    ),
                    canPublish: canPublish,
                    onInspectAndRoute: () => _openInspectDialog(filtered[i]),
                    onAdvanceOp: (op) {
                      final next = switch (op.status) {
                        RecoveryOperationStatus.pending =>
                          RecoveryOperationStatus.inProgress,
                        RecoveryOperationStatus.inProgress =>
                          RecoveryOperationStatus.qualityCheck,
                        RecoveryOperationStatus.qualityCheck =>
                          RecoveryOperationStatus.completed,
                        RecoveryOperationStatus.completed =>
                          RecoveryOperationStatus.completed,
                      };
                      recoveryController.advanceOperationStatus(
                        batchId: filtered[i].id,
                        operationId: op.id,
                        nextStatus: next,
                      );
                    },
                    onAddOutput: () => _openAddOutputDialog(filtered[i]),
                    onPublishOutput: (out) =>
                        _publishOutputToMarketplace(filtered[i], out),
                    onViewListing: (listingId) =>
                        context.go('/marketplace/$listingId'),
                  ),
                  if (i < filtered.length - 1)
                    const SizedBox(height: AppTokens.spaceLg),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RecMetricTile extends StatelessWidget {
  final String label;
  final String value;

  const _RecMetricTile(this.label, this.value);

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

class _RecoveryBatchCard extends StatelessWidget {
  final RecoveryBatch batch;
  final bool canInspect;
  final bool canProcess;
  final bool canPublish;
  final VoidCallback onInspectAndRoute;
  final ValueChanged<RecoveryOperation> onAdvanceOp;
  final VoidCallback onAddOutput;
  final ValueChanged<RecoveredMaterialOutput> onPublishOutput;
  final ValueChanged<String> onViewListing;

  const _RecoveryBatchCard({
    required this.batch,
    required this.canInspect,
    required this.canProcess,
    required this.canPublish,
    required this.onInspectAndRoute,
    required this.onAdvanceOp,
    required this.onAddOutput,
    required this.onPublishOutput,
    required this.onViewListing,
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
                    batch.id,
                    style: AppTypography.eyebrow(color: AppColors.vermilion),
                  ),
                  if (batch.sourceCollectionId != null)
                    GlStatusBadge(
                      label: 'From ${batch.sourceCollectionId}',
                      tone: GlBadgeTone.ivory,
                    ),
                  GlStatusBadge(
                    label: batch.stage.label,
                    tone: batch.stage == RecoveryBatchStage.completed
                        ? GlBadgeTone.mustard
                        : GlBadgeTone.blush,
                  ),
                  if (batch.selectedPath != null)
                    GlStatusBadge(
                      label: batch.selectedPath!.label,
                      tone: GlBadgeTone.charcoal,
                    ),
                ],
              ),
              Text(
                'Input: ${batch.inputQuantity.toStringAsFixed(0)} ${batch.unit}',
                style: AppTypography.metric(fontSize: 20),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            batch.originalMaterial,
            style: AppTypography.subheading(fontSize: 22),
          ),
          const SizedBox(height: 4),
          Text(
            'Source: ${batch.sourceOrganisation} • Partner: ${batch.collectionPartner} • Facility: ${batch.receivingFacility}',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          // Mass balance strip
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.ivory,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Wrap(
              spacing: AppTokens.spaceXl,
              runSpacing: 8,
              children: [
                _MassStat(
                  'INPUT',
                  '${batch.inputQuantity.toStringAsFixed(0)} ${batch.unit}',
                ),
                _MassStat(
                  'RECOVERABLE OUTPUT',
                  '${batch.totalRecoverableOutput.toStringAsFixed(0)} ${batch.unit}',
                ),
                _MassStat(
                  'RESIDUE',
                  '${batch.totalResidueOutput.toStringAsFixed(0)} ${batch.unit}',
                ),
                _MassStat(
                  'PROCESS LOSS',
                  '${batch.processLossQuantity.toStringAsFixed(0)} ${batch.unit}',
                ),
              ],
            ),
          ),
          if (batch.inspection != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            Text(
              'INSPECTION: ${batch.inspection!.conditionSummary} (Contamination: ${batch.inspection!.contaminationPercent.toStringAsFixed(1)}%)',
              style: AppTypography.body(color: AppColors.charcoal)
                  .copyWith(fontSize: 13),
            ),
          ],
          if (batch.operations.isNotEmpty) ...[
            const SizedBox(height: AppTokens.spaceMd),
            Text(
              'RECOVERY OPERATIONS',
              style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 10),
            ),
            const SizedBox(height: 6),
            for (final op in batch.operations)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Text(
                      '${op.stageTitle} • ${op.operatorOrgName}',
                      style: AppTypography.label(fontSize: 13),
                    ),
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        GlStatusBadge(
                          label: op.status.label,
                          tone: op.status == RecoveryOperationStatus.completed
                              ? GlBadgeTone.mustard
                              : GlBadgeTone.ivory,
                        ),
                        if (canProcess &&
                            op.status != RecoveryOperationStatus.completed)
                          GlButton(
                            label: 'Advance',
                            variant: GlButtonVariant.outline,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            onPressed: () => onAdvanceOp(op),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
          if (batch.outputs.isNotEmpty) ...[
            const SizedBox(height: AppTokens.spaceMd),
            const Divider(color: AppColors.borderSubtle),
            const SizedBox(height: AppTokens.spaceSm),
            Text(
              'RECOVERED OUTPUTS & MARKETPLACE LINKS (${batch.outputs.length})',
              style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 10),
            ),
            const SizedBox(height: 8),
            for (final out in batch.outputs)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.borderSubtle),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            out.materialName,
                            style: AppTypography.label(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${out.quantity.toStringAsFixed(0)} ${out.unit} • ${out.grade}${out.purityPercent != null ? ' • ${out.purityPercent!.toStringAsFixed(1)}%' : ''}',
                            style: AppTypography.body(
                              color: AppColors.charcoalMuted,
                            ).copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                      if (out.isNonRecoverableResidue)
                        const GlStatusBadge(
                          label: 'Non-Recoverable Residue',
                          tone: GlBadgeTone.vermilion,
                        )
                      else if (out.marketplaceListingId != null)
                        GlButton(
                          label: 'View Lot ${out.marketplaceListingId}',
                          variant: GlButtonVariant.outline,
                          icon: Icons.storefront_outlined,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          onPressed: () =>
                              onViewListing(out.marketplaceListingId!),
                        )
                      else if (canPublish)
                        GlButton(
                          key: Key('publish_output_${out.id}'),
                          label: 'Publish to Marketplace',
                          icon: Icons.publish_outlined,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          onPressed: () => onPublishOutput(out),
                        ),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: AppTokens.spaceSm),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (canInspect &&
                  batch.stage == RecoveryBatchStage.facilityReceived)
                GlButton(
                  key: Key('rec_inspect_${batch.id}'),
                  label: 'Inspect & Select Path',
                  onPressed: onInspectAndRoute,
                ),
              if (canProcess && batch.selectedPath != null)
                GlButton(
                  key: Key('rec_add_output_${batch.id}'),
                  label: 'Add Recovered Output',
                  variant: GlButtonVariant.outline,
                  icon: Icons.add,
                  iconTrailing: false,
                  onPressed: onAddOutput,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MassStat extends StatelessWidget {
  final String label;
  final String value;

  const _MassStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 9),
        ),
        Text(value, style: AppTypography.label(fontSize: 14)),
      ],
    );
  }
}

