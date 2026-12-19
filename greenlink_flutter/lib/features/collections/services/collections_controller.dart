import 'package:flutter/foundation.dart';

import '../../demo/models/demo_persona.dart';
import '../data/collections_demo_data.dart';
import '../models/collection_models.dart';

/// Manages Demo Mode state for the Material Collection lifecycle.
class CollectionsController extends ChangeNotifier {
  final List<CollectionRequest> _requests =
      CollectionsDemoData.initialRequests();

  List<CollectionRequest> get requests => List.unmodifiable(_requests);

  bool canReportMaterial(DemoOrganisationContext org) {
    const allowed = {'material provider', 'verification'};
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  bool canAssignPartner(DemoOrganisationContext org) {
    const allowed = {'verification', 'compliance audit', 'segregation'};
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  bool canOperateCollection(DemoOrganisationContext org) {
    const allowed = {'collection', 'verification'};
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  bool canReceiveAtFacility(DemoOrganisationContext org) {
    const allowed = {'segregation', 'dismantling', 'recycling', 'verification'};
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  void createRequest({
    required String materialTitle,
    required String materialCategory,
    required String description,
    required double estimatedQuantity,
    required String unit,
    required DemoOrganisationContext sourceOrg,
    required String pickupAddress,
    required String contactInfo,
    required DateTime preferredPickupDate,
    bool requestPickupImmediately = true,
  }) {
    final now = DateTime.now();
    final initialStatus = requestPickupImmediately
        ? CollectionStatus.collectionRequested
        : CollectionStatus.materialReported;
    final req = CollectionRequest(
      id: 'COL-${4090 + _requests.length}',
      materialTitle: materialTitle,
      materialCategory: materialCategory,
      description: description,
      estimatedQuantity: estimatedQuantity,
      unit: unit,
      sourceOrgId: sourceOrg.id,
      sourceOrgName: sourceOrg.name,
      pickupAddress: pickupAddress,
      contactInfo: contactInfo,
      preferredPickupDate: preferredPickupDate,
      status: initialStatus,
      imageLabels: const ['Reported Lot'],
      history: [
        CollectionStatusHistory(
          status: CollectionStatus.materialReported,
          timestamp: now,
          actorOrgName: sourceOrg.name,
          note: 'Material reported in Demo Mode.',
        ),
        if (requestPickupImmediately)
          CollectionStatusHistory(
            status: CollectionStatus.collectionRequested,
            timestamp: now,
            actorOrgName: sourceOrg.name,
            note: 'Collection pickup requested.',
          ),
      ],
    );
    _requests.insert(0, req);
    notifyListeners();
  }

  void assignPartner({
    required String requestId,
    required String partnerOrgId,
    required String partnerOrgName,
    required String targetFacilityName,
    required String actorOrgName,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: CollectionStatus.collectionAssigned,
      assignment: CollectionAssignment(
        partnerOrgId: partnerOrgId,
        partnerOrgName: partnerOrgName,
        targetFacilityName: targetFacilityName,
        assignedAt: now,
      ),
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.collectionAssigned,
          timestamp: now,
          actorOrgName: actorOrgName,
          note: 'Assigned to $partnerOrgName ($targetFacilityName).',
        ),
      ],
    );
    notifyListeners();
  }

  void respondToAssignment({
    required String requestId,
    required bool accept,
    required String actorOrgName,
    String? note,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    final newStatus = accept
        ? CollectionStatus.acceptedByPartner
        : CollectionStatus.rejected;
    _requests[idx] = req.copyWith(
      status: newStatus,
      assignment: req.assignment?.copyWith(
        accepted: accept,
        responseNotes: note,
      ),
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: newStatus,
          timestamp: now,
          actorOrgName: actorOrgName,
          note: note?.isNotEmpty == true
              ? note!
              : (accept ? 'Assignment accepted.' : 'Assignment rejected.'),
        ),
      ],
    );
    notifyListeners();
  }

  void schedulePickup({
    required String requestId,
    required DateTime scheduledDate,
    required String actorOrgName,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: CollectionStatus.pickupScheduled,
      scheduledPickupDate: scheduledDate,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.pickupScheduled,
          timestamp: now,
          actorOrgName: actorOrgName,
          note:
              'Pickup scheduled for ${scheduledDate.day}/${scheduledDate.month}/${scheduledDate.year}.',
        ),
      ],
    );
    notifyListeners();
  }

  void markCollected({
    required String requestId,
    required double actualQuantity,
    required String actorOrgName,
    String? note,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: CollectionStatus.collected,
      actualCollectedQuantity: actualQuantity,
      notes: note ?? req.notes,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.collected,
          timestamp: now,
          actorOrgName: actorOrgName,
          note:
              'Collected ${actualQuantity.toStringAsFixed(0)} ${req.unit}. ${note ?? ''}'
                  .trim(),
        ),
      ],
    );
    notifyListeners();
  }

  void markReceivedAtFacility({
    required String requestId,
    required String actorOrgName,
    String? linkedBatchId,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: CollectionStatus.receivedAtFacility,
      linkedRecoveryBatchId: linkedBatchId ?? req.linkedRecoveryBatchId,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.receivedAtFacility,
          timestamp: now,
          actorOrgName: actorOrgName,
          note: 'Received at facility; logged for inspection.',
        ),
      ],
    );
    notifyListeners();
  }

  void markCompleted({
    required String requestId,
    required String actorOrgName,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: CollectionStatus.completed,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.completed,
          timestamp: now,
          actorOrgName: actorOrgName,
          note: 'Collection lifecycle completed.',
        ),
      ],
    );
    notifyListeners();
  }
}

final CollectionsController collectionsController = CollectionsController();

