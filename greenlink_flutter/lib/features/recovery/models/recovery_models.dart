import '../../marketplace/models/marketplace_models.dart';

/// Branching recovery paths after facility reception, inspection & segregation.
enum RecoveryPath {
  reuseRepair('Reuse / Repair'),
  refurbishment('Refurbishment'),
  recycling('Recycling'),
  disposal('Responsible Disposal');

  final String label;
  const RecoveryPath(this.label);
}

enum RecoveryBatchStage {
  facilityReceived('Facility Received'),
  inspected('Inspection Complete'),
  segregated('Segregated'),
  conditionAssessed('Condition Assessed'),
  inProcessing('Recovery In Progress'),
  completed('Recovery Completed');

  final String label;
  const RecoveryBatchStage(this.label);
}

enum RecoveryOperationStatus {
  pending('Pending'),
  inProgress('In Progress'),
  qualityCheck('Quality Check'),
  completed('Completed');

  final String label;
  const RecoveryOperationStatus(this.label);
}

class FacilityReceipt {
  final String receiptId;
  final String facilityName;
  final String receivingOrgName;
  final double receivedQuantity;
  final String unit;
  final DateTime receivedAt;
  final String notes;

  const FacilityReceipt({
    required this.receiptId,
    required this.facilityName,
    required this.receivingOrgName,
    required this.receivedQuantity,
    required this.unit,
    required this.receivedAt,
    required this.notes,
  });
}

class MaterialInspection {
  final String inspectorName;
  final DateTime inspectedAt;
  final String conditionSummary;
  final double contaminationPercent;
  final RecoveryPath recommendedPath;
  final String notes;

  const MaterialInspection({
    required this.inspectorName,
    required this.inspectedAt,
    required this.conditionSummary,
    required this.contaminationPercent,
    required this.recommendedPath,
    required this.notes,
  });
}

class RecoveryOperation {
  final String id;
  final String stageTitle;
  final String operatorOrgName;
  final RecoveryOperationStatus status;
  final DateTime updatedAt;
  final String notes;

  const RecoveryOperation({
    required this.id,
    required this.stageTitle,
    required this.operatorOrgName,
    required this.status,
    required this.updatedAt,
    required this.notes,
  });

  RecoveryOperation copyWith({
    RecoveryOperationStatus? status,
    DateTime? updatedAt,
    String? notes,
  }) {
    return RecoveryOperation(
      id: id,
      stageTitle: stageTitle,
      operatorOrgName: operatorOrgName,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
      notes: notes ?? this.notes,
    );
  }
}

/// Output fraction or restored unit produced by a [RecoveryBatch].
class RecoveredMaterialOutput {
  final String id;
  final String materialName;
  final MaterialCategory category;
  final double quantity;
  final String unit;
  final String grade;
  final double? purityPercent;
  final int indicativePricePerUnitInr;
  final bool isNonRecoverableResidue;
  final String? marketplaceListingId;

  const RecoveredMaterialOutput({
    required this.id,
    required this.materialName,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.grade,
    this.purityPercent,
    required this.indicativePricePerUnitInr,
    this.isNonRecoverableResidue = false,
    this.marketplaceListingId,
  });

  RecoveredMaterialOutput copyWith({String? marketplaceListingId}) {
    return RecoveredMaterialOutput(
      id: id,
      materialName: materialName,
      category: category,
      quantity: quantity,
      unit: unit,
      grade: grade,
      purityPercent: purityPercent,
      indicativePricePerUnitInr: indicativePricePerUnitInr,
      isNonRecoverableResidue: isNonRecoverableResidue,
      marketplaceListingId: marketplaceListingId ?? this.marketplaceListingId,
    );
  }
}

class RecoveryBatch {
  final String id;
  final String? sourceCollectionId;
  final String originalMaterial;
  final String sourceOrganisation;
  final String collectionPartner;
  final String receivingFacility;
  final String processingOrganisation;
  final double inputQuantity;
  final double processLossQuantity;
  final String unit;
  final RecoveryBatchStage stage;
  final RecoveryPath? selectedPath;
  final FacilityReceipt receipt;
  final MaterialInspection? inspection;
  final List<RecoveryOperation> operations;
  final List<RecoveredMaterialOutput> outputs;
  final DateTime createdAt;
  final String notes;

  const RecoveryBatch({
    required this.id,
    this.sourceCollectionId,
    required this.originalMaterial,
    required this.sourceOrganisation,
    required this.collectionPartner,
    required this.receivingFacility,
    required this.processingOrganisation,
    required this.inputQuantity,
    required this.processLossQuantity,
    required this.unit,
    required this.stage,
    this.selectedPath,
    required this.receipt,
    this.inspection,
    required this.operations,
    required this.outputs,
    required this.createdAt,
    required this.notes,
  });

  double get totalRecoverableOutput => outputs
      .where((o) => !o.isNonRecoverableResidue)
      .fold(0, (sum, o) => sum + o.quantity);

  double get totalResidueOutput => outputs
      .where((o) => o.isNonRecoverableResidue)
      .fold(0, (sum, o) => sum + o.quantity);

  RecoveryBatch copyWith({
    double? processLossQuantity,
    RecoveryBatchStage? stage,
    RecoveryPath? selectedPath,
    MaterialInspection? inspection,
    List<RecoveryOperation>? operations,
    List<RecoveredMaterialOutput>? outputs,
    String? notes,
  }) {
    return RecoveryBatch(
      id: id,
      sourceCollectionId: sourceCollectionId,
      originalMaterial: originalMaterial,
      sourceOrganisation: sourceOrganisation,
      collectionPartner: collectionPartner,
      receivingFacility: receivingFacility,
      processingOrganisation: processingOrganisation,
      inputQuantity: inputQuantity,
      processLossQuantity: processLossQuantity ?? this.processLossQuantity,
      unit: unit,
      stage: stage ?? this.stage,
      selectedPath: selectedPath ?? this.selectedPath,
      receipt: receipt,
      inspection: inspection ?? this.inspection,
      operations: operations ?? this.operations,
      outputs: outputs ?? this.outputs,
      createdAt: createdAt,
      notes: notes ?? this.notes,
    );
  }
}

