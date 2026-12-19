/// Lifecycle statuses for the GreenLink material collection workflow.
enum CollectionStatus {
  materialReported('Material Reported'),
  collectionRequested('Collection Requested'),
  collectionAssigned('Collection Assigned'),
  acceptedByPartner('Accepted by Partner'),
  pickupScheduled('Pickup Scheduled'),
  collected('Collected'),
  receivedAtFacility('Received at Facility'),
  completed('Completed'),
  rejected('Assignment Rejected');

  final String label;
  const CollectionStatus(this.label);
}

class CollectionAssignment {
  final String partnerOrgId;
  final String partnerOrgName;
  final String? targetFacilityName;
  final DateTime assignedAt;
  final bool? accepted;
  final String? responseNotes;

  const CollectionAssignment({
    required this.partnerOrgId,
    required this.partnerOrgName,
    this.targetFacilityName,
    required this.assignedAt,
    this.accepted,
    this.responseNotes,
  });

  CollectionAssignment copyWith({
    String? targetFacilityName,
    bool? accepted,
    String? responseNotes,
  }) {
    return CollectionAssignment(
      partnerOrgId: partnerOrgId,
      partnerOrgName: partnerOrgName,
      targetFacilityName: targetFacilityName ?? this.targetFacilityName,
      assignedAt: assignedAt,
      accepted: accepted ?? this.accepted,
      responseNotes: responseNotes ?? this.responseNotes,
    );
  }
}

class CollectionStatusHistory {
  final CollectionStatus status;
  final DateTime timestamp;
  final String actorOrgName;
  final String note;

  const CollectionStatusHistory({
    required this.status,
    required this.timestamp,
    required this.actorOrgName,
    required this.note,
  });
}

class CollectionRequest {
  final String id;
  final String materialTitle;
  final String materialCategory;
  final String description;
  final double estimatedQuantity;
  final double? actualCollectedQuantity;
  final String unit;
  final String sourceOrgId;
  final String sourceOrgName;
  final String pickupAddress;
  final String contactInfo;
  final DateTime preferredPickupDate;
  final DateTime? scheduledPickupDate;
  final CollectionStatus status;
  final CollectionAssignment? assignment;
  final List<CollectionStatusHistory> history;
  final List<String> imageLabels;
  final String? notes;
  final String? linkedRecoveryBatchId;

  const CollectionRequest({
    required this.id,
    required this.materialTitle,
    required this.materialCategory,
    required this.description,
    required this.estimatedQuantity,
    this.actualCollectedQuantity,
    required this.unit,
    required this.sourceOrgId,
    required this.sourceOrgName,
    required this.pickupAddress,
    required this.contactInfo,
    required this.preferredPickupDate,
    this.scheduledPickupDate,
    required this.status,
    this.assignment,
    required this.history,
    required this.imageLabels,
    this.notes,
    this.linkedRecoveryBatchId,
  });

  CollectionRequest copyWith({
    double? actualCollectedQuantity,
    DateTime? scheduledPickupDate,
    CollectionStatus? status,
    CollectionAssignment? assignment,
    List<CollectionStatusHistory>? history,
    String? notes,
    String? linkedRecoveryBatchId,
  }) {
    return CollectionRequest(
      id: id,
      materialTitle: materialTitle,
      materialCategory: materialCategory,
      description: description,
      estimatedQuantity: estimatedQuantity,
      actualCollectedQuantity:
          actualCollectedQuantity ?? this.actualCollectedQuantity,
      unit: unit,
      sourceOrgId: sourceOrgId,
      sourceOrgName: sourceOrgName,
      pickupAddress: pickupAddress,
      contactInfo: contactInfo,
      preferredPickupDate: preferredPickupDate,
      scheduledPickupDate: scheduledPickupDate ?? this.scheduledPickupDate,
      status: status ?? this.status,
      assignment: assignment ?? this.assignment,
      history: history ?? this.history,
      imageLabels: imageLabels,
      notes: notes ?? this.notes,
      linkedRecoveryBatchId:
          linkedRecoveryBatchId ?? this.linkedRecoveryBatchId,
    );
  }
}

