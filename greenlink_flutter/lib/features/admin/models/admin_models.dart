import '../../demo/models/demo_persona.dart';
import '../../organisations/models/organisation_models.dart';

enum MaterialBatchLifecycleStage {
  materialListing('Material Listing'),
  collectionAccepted('Collection Acceptance'),
  collectorAssigned('Collector Assignment'),
  collectionVerified('Collection Verification'),
  facilityReceipt('Facility Receipt'),
  segregation('Segregation'),
  recoveryOrRepair('Repair / Refurbishment / Recovery'),
  marketplaceListing('Marketplace Listing'),
  buyerTransaction('Buyer Transaction'),
  finalDestination('Final Destination');

  final String label;
  const MaterialBatchLifecycleStage(this.label);
}

enum MaterialBatchStatus {
  active('Active'),
  completed('Completed'),
  flagged('Flagged'),
  draft('Draft');

  final String label;
  const MaterialBatchStatus(this.label);
}

class MaterialPassportEvent {
  final MaterialBatchLifecycleStage stage;
  final bool isRecorded;
  final String? organisationName;
  final String? responsiblePerson;
  final DateTime? timestamp;
  final String? quantityChange;
  final String verificationStatus;
  final String? detailNote;

  const MaterialPassportEvent({
    required this.stage,
    required this.isRecorded,
    this.organisationName,
    this.responsiblePerson,
    this.timestamp,
    this.quantityChange,
    required this.verificationStatus,
    this.detailNote,
  });
}

class MaterialBatchRecord {
  final String batchId;
  final String listingId;
  final String materialType;
  final String materialName;
  final double originalQuantity;
  final double? currentQuantity;
  final String unit;
  final String? currentCustodian;
  final MaterialBatchLifecycleStage currentStage;
  final MaterialBatchStatus status;
  final DateTime createdAt;
  final List<MaterialPassportEvent> passportEvents;

  const MaterialBatchRecord({
    required this.batchId,
    required this.listingId,
    required this.materialType,
    required this.materialName,
    required this.originalQuantity,
    this.currentQuantity,
    required this.unit,
    this.currentCustodian,
    required this.currentStage,
    required this.status,
    required this.createdAt,
    required this.passportEvents,
  });
}

class AdminTransactionRecord {
  final String reference;
  final String batchId;
  final String? listingId;
  final String transactionType;
  final String participatingOrgs;
  final String quantityLabel;
  final double? amountInr;
  final DateTime date;
  final String statusLabel;

  const AdminTransactionRecord({
    required this.reference,
    required this.batchId,
    this.listingId,
    required this.transactionType,
    required this.participatingOrgs,
    required this.quantityLabel,
    this.amountInr,
    required this.date,
    required this.statusLabel,
  });
}

enum InvestigationCategory {
  duplicateBatchTransaction('Duplicate Batch Transaction'),
  quantityMismatch('Quantity Mismatch'),
  missingCustodyConfirmation('Missing Custody Confirmation'),
  unusualQuantityModification('Unusual Quantity Modification'),
  delayedProcessing('Delayed Processing');

  final String label;
  const InvestigationCategory(this.label);
}

enum InvestigationSeverity {
  low('Low'),
  medium('Medium'),
  high('High'),
  critical('Critical');

  final String label;
  const InvestigationSeverity(this.label);
}

enum InvestigationStatus {
  open('Open'),
  underInvestigation('Under Investigation'),
  resolved('Resolved'),
  dismissed('Dismissed');

  final String label;
  const InvestigationStatus(this.label);
}

class InvestigationAlert {
  final String id;
  final InvestigationCategory category;
  final InvestigationSeverity severity;
  final String batchId;
  final String description;
  final DateTime detectedAt;
  final InvestigationStatus status;

  const InvestigationAlert({
    required this.id,
    required this.category,
    required this.severity,
    required this.batchId,
    required this.description,
    required this.detectedAt,
    required this.status,
  });

  InvestigationAlert copyWith({InvestigationStatus? status}) {
    return InvestigationAlert(
      id: id,
      category: category,
      severity: severity,
      batchId: batchId,
      description: description,
      detectedAt: detectedAt,
      status: status ?? this.status,
    );
  }
}

class AdminOrgVerificationItem {
  final DemoStakeholderPerspective perspective;
  final String orgId;
  final String organisationName;
  final String city;
  final List<String> capabilities;
  final VerificationStatus status;

  const AdminOrgVerificationItem({
    required this.perspective,
    required this.orgId,
    required this.organisationName,
    required this.city,
    required this.capabilities,
    required this.status,
  });

  AdminOrgVerificationItem copyWith({VerificationStatus? status}) {
    return AdminOrgVerificationItem(
      perspective: perspective,
      orgId: orgId,
      organisationName: organisationName,
      city: city,
      capabilities: capabilities,
      status: status ?? this.status,
    );
  }
}

class AdminAuditEntry {
  final String id;
  final DateTime timestamp;
  final String actor;
  final String action;
  final String targetId;
  final String summary;

  const AdminAuditEntry({
    required this.id,
    required this.timestamp,
    required this.actor,
    required this.action,
    required this.targetId,
    required this.summary,
  });
}

