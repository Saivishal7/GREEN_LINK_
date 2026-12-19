import 'package:flutter/foundation.dart';

import '../../demo/models/demo_persona.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../../rewards/models/rewards_models.dart';
import '../../rewards/services/green_points_controller.dart';
import '../data/recovery_demo_data.dart';
import '../models/recovery_models.dart';

/// Manages Demo Mode state for Facility Reception, Inspection, Branching
/// Recovery Paths, Multi-Output Tracking, and Marketplace Publishing.
class RecoveryController extends ChangeNotifier {
  final List<RecoveryBatch> _batches = RecoveryDemoData.initialBatches();

  List<RecoveryBatch> get batches => List.unmodifiable(_batches);

  bool canInspectOrSegregate(DemoOrganisationContext org) {
    const allowed = {'segregation', 'dismantling', 'recycling', 'verification'};
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  bool canProcessPath(DemoOrganisationContext org, RecoveryPath? path) {
    final caps = org.capabilities.map((c) => c.toLowerCase()).toSet();
    if (caps.contains('verification')) return true;
    return switch (path) {
      RecoveryPath.reuseRepair => caps.contains('repair'),
      RecoveryPath.refurbishment => caps.contains('refurbishment'),
      RecoveryPath.recycling =>
        caps.contains('dismantling') || caps.contains('recycling'),
      RecoveryPath.disposal =>
        caps.contains('segregation') ||
            caps.contains('dismantling') ||
            caps.contains('recycling'),
      null => canInspectOrSegregate(org),
    };
  }

  bool canPublishToMarketplace(DemoOrganisationContext org) {
    return marketplaceController.canCreateListings(org);
  }

  /// Creates a new recovery batch when a collection arrives at a facility.
  String receiveFromCollection({
    required String collectionId,
    required String originalMaterial,
    required String sourceOrganisation,
    required String collectionPartner,
    required String receivingFacility,
    required String processingOrganisation,
    required double receivedQuantity,
    required String unit,
  }) {
    final now = DateTime.now();
    final batchId = 'REC-${106 + _batches.length}';
    _batches.insert(
      0,
      RecoveryBatch(
        id: batchId,
        sourceCollectionId: collectionId,
        originalMaterial: originalMaterial,
        sourceOrganisation: sourceOrganisation,
        collectionPartner: collectionPartner,
        receivingFacility: receivingFacility,
        processingOrganisation: processingOrganisation,
        inputQuantity: receivedQuantity,
        processLossQuantity: 0,
        unit: unit,
        stage: RecoveryBatchStage.facilityReceived,
        createdAt: now,
        notes: 'Logged from collection $collectionId.',
        receipt: FacilityReceipt(
          receiptId: 'RCP-${910 + _batches.length}',
          facilityName: receivingFacility,
          receivingOrgName: processingOrganisation,
          receivedQuantity: receivedQuantity,
          unit: unit,
          receivedAt: now,
          notes: 'Intake weighed at facility dock.',
        ),
        operations: const [],
        outputs: const [],
      ),
    );
    notifyListeners();
    return batchId;
  }

  void recordInspectionAndPath({
    required String batchId,
    required String inspectorName,
    required String conditionSummary,
    required double contaminationPercent,
    required RecoveryPath selectedPath,
    required String operatorOrgName,
    String? notes,
  }) {
    final idx = _batches.indexWhere((b) => b.id == batchId);
    if (idx == -1) return;
    final batch = _batches[idx];
    final now = DateTime.now();

    final initialOpTitle = switch (selectedPath) {
      RecoveryPath.reuseRepair => 'Repair Assessment & Restoration',
      RecoveryPath.refurbishment => 'Refurbishment & Quality Testing',
      RecoveryPath.recycling => 'Dismantling & Material Separation',
      RecoveryPath.disposal => 'Non-Recoverable Disposal Manifest',
    };

    _batches[idx] = batch.copyWith(
      stage: RecoveryBatchStage.inProcessing,
      selectedPath: selectedPath,
      inspection: MaterialInspection(
        inspectorName: inspectorName,
        inspectedAt: now,
        conditionSummary: conditionSummary,
        contaminationPercent: contaminationPercent,
        recommendedPath: selectedPath,
        notes: notes ?? '',
      ),
      operations: [
        ...batch.operations,
        RecoveryOperation(
          id: 'OP-${DateTime.now().millisecondsSinceEpoch % 10000}',
          stageTitle: initialOpTitle,
          operatorOrgName: operatorOrgName,
          status: RecoveryOperationStatus.inProgress,
          updatedAt: now,
          notes: 'Path selected: ${selectedPath.label}.',
        ),
      ],
    );
    notifyListeners();
  }

  void advanceOperationStatus({
    required String batchId,
    required String operationId,
    required RecoveryOperationStatus nextStatus,
  }) {
    final idx = _batches.indexWhere((b) => b.id == batchId);
    if (idx == -1) return;
    final batch = _batches[idx];
    final now = DateTime.now();

    final updatedOps = [
      for (final op in batch.operations)
        if (op.id == operationId)
          op.copyWith(status: nextStatus, updatedAt: now)
        else
          op,
    ];

    final allDone = updatedOps.isNotEmpty &&
        updatedOps.every((o) => o.status == RecoveryOperationStatus.completed);

    _batches[idx] = batch.copyWith(
      operations: updatedOps,
      stage: allDone ? RecoveryBatchStage.completed : batch.stage,
    );
    notifyListeners();
  }

  void addRecoveredOutput({
    required String batchId,
    required RecoveredMaterialOutput output,
    double additionalLoss = 0,
  }) {
    final idx = _batches.indexWhere((b) => b.id == batchId);
    if (idx == -1) return;
    final batch = _batches[idx];
    _batches[idx] = batch.copyWith(
      outputs: [...batch.outputs, output],
      processLossQuantity: batch.processLossQuantity + additionalLoss,
      stage: RecoveryBatchStage.completed,
    );
    final scope = batch.sourceOrganisation.toLowerCase().contains('household')
        ? GreenWalletScope.household
        : GreenWalletScope.organisation;
    greenPointsController.awardMaterialRecovered(
      scope: scope,
      batchId: batch.id,
      outputName: output.materialName,
    );
    notifyListeners();
  }

  void linkOutputToMarketplaceListing({
    required String batchId,
    required String outputId,
    required MaterialListing listing,
  }) {
    marketplaceController.addListing(listing);
    final idx = _batches.indexWhere((b) => b.id == batchId);
    if (idx == -1) return;
    final batch = _batches[idx];
    _batches[idx] = batch.copyWith(
      outputs: [
        for (final o in batch.outputs)
          if (o.id == outputId)
            o.copyWith(marketplaceListingId: listing.id)
          else
            o,
      ],
    );
    notifyListeners();
  }
}

final RecoveryController recoveryController = RecoveryController();

