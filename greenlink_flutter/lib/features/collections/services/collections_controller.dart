import 'package:flutter/foundation.dart';

import '../../../shared/widgets/gl_image_picker_field.dart';
import '../../demo/models/demo_persona.dart';
import '../../rewards/models/rewards_models.dart';
import '../../rewards/services/green_points_controller.dart';
import '../data/collections_demo_data.dart';
import '../data/collections_pricing_config.dart';
import '../models/collection_models.dart';
import '../models/collection_operations_models.dart';

/// Manages Demo Mode state for the Material Collection lifecycle, internal
/// collector assignments, schedules, and collection pricing/payments.
class CollectionsController extends ChangeNotifier {
  final List<CollectionRequest> _requests =
      CollectionsDemoData.initialRequests();

  final Map<String, InternalCollectorAssignment> _internalAssignments = {};
  final Map<String, CollectionSchedule> _schedules = {};
  final Map<String, CollectionTransaction> _transactions = {};
  final Map<String, GlPickedImage> _collectionPhotos = {};

  CollectionsController() {
    _seedInitialOperations();
  }

  void _seedInitialOperations() {
    for (final req in _requests) {
      final rule = CollectionsPricingConfig.ruleForCategory(req.materialCategory);
      final verified = req.actualCollectedQuantity;
      final effectiveQty = verified ?? 0;
      final gross = verified != null ? effectiveQty * rule.ratePerUnitInr : 0.0;
      final payable = verified == null
          ? 0.0
          : (rule.defaultTransactionType ==
                  CollectionTransactionType.collectorPaysProvider
              ? (gross - rule.serviceChargeInr).clamp(0.0, double.infinity)
              : rule.serviceChargeInr + gross);

      _transactions[req.id] = CollectionTransaction(
        id: 'CTRN-${req.id.replaceAll('COL-', '')}',
        collectionRequestId: req.id,
        transactionType: rule.defaultTransactionType,
        estimatedQuantity: req.estimatedQuantity,
        verifiedQuantity: verified,
        unit: req.unit,
        ratePerUnitInr: rule.ratePerUnitInr,
        grossMaterialValueInr: gross,
        serviceChargeInr: rule.serviceChargeInr,
        finalPayableAmountInr: payable,
        paidAmountInr: req.status == CollectionStatus.completed ? payable : 0,
        paymentStatus: verified == null
            ? CollectionPaymentStatus.awaitingCalculation
            : (req.status == CollectionStatus.completed
                ? CollectionPaymentStatus.paid
                : CollectionPaymentStatus.paymentPending),
        payments: const [],
      );

      if (req.assignment != null) {
        final staff = CollectionsPricingConfig.staffForOrganisation(
          req.assignment!.partnerOrgId,
        );
        final collector = staff.first;
        _internalAssignments[req.id] = InternalCollectorAssignment(
          collectionRequestId: req.id,
          collectionOrgId: req.assignment!.partnerOrgId,
          collectionOrgName: req.assignment!.partnerOrgName,
          collectorId: collector.id,
          collectorName: collector.name,
          assignedByMemberName: 'Operations Manager',
          assignedAt: req.assignment!.assignedAt,
        );
      }

      if (req.scheduledPickupDate != null) {
        _schedules[req.id] = CollectionSchedule(
          collectionRequestId: req.id,
          pickupDate: req.scheduledPickupDate!,
          timeSlot: '10:00 AM – 12:00 PM',
        );
      }
    }
  }

  List<CollectionRequest> get requests => List.unmodifiable(_requests);

  InternalCollectorAssignment? internalAssignmentFor(String requestId) =>
      _internalAssignments[requestId];

  CollectionSchedule? scheduleFor(String requestId) => _schedules[requestId];

  CollectionTransaction? transactionFor(String requestId) =>
      _transactions[requestId];

  GlPickedImage? collectionPhotoFor(String requestId) =>
      _collectionPhotos[requestId];

  List<CollectionStaffMember> staffForOrg(String orgId) =>
      CollectionsPricingConfig.staffForOrganisation(orgId);

  bool canReportMaterial(DemoOrganisationContext org) {
    const allowed = {'material provider', 'verification'};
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

  /// Checks whether [org] is authorised to manage internal collector
  /// assignments and schedules for [requestId].
  bool canManageCollectionAssignment(
    String requestId,
    DemoOrganisationContext org,
  ) {
    if (!canOperateCollection(org)) return false;
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    final owningOrgId =
        _internalAssignments[requestId]?.collectionOrgId ??
            req.assignment?.partnerOrgId;
    if (owningOrgId == null) return true;
    // Platform verification/admin or the owning collection org can manage it;
    // unrelated collection organisations cannot modify another org's assignment.
    if (org.capabilities.any((c) => c.toLowerCase() == 'verification')) {
      return true;
    }
    return owningOrgId == org.id;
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
    final id = 'COL-${4090 + _requests.length}';
    final req = CollectionRequest(
      id: id,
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
          note: 'Material reported (Demo).',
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

    final rule = CollectionsPricingConfig.ruleForCategory(materialCategory);
    _transactions[id] = CollectionTransaction(
      id: 'CTRN-${id.replaceAll('COL-', '')}',
      collectionRequestId: id,
      transactionType: rule.defaultTransactionType,
      estimatedQuantity: estimatedQuantity,
      unit: unit,
      ratePerUnitInr: rule.ratePerUnitInr,
      grossMaterialValueInr: 0,
      serviceChargeInr: rule.serviceChargeInr,
      finalPayableAmountInr: 0,
      paidAmountInr: 0,
      paymentStatus: CollectionPaymentStatus.awaitingCalculation,
      payments: const [],
    );
    notifyListeners();
  }

  /// A collection organisation accepts/claims an available collection request
  /// directly — no external partner assignment step required.
  bool acceptRequestByOrg({
    required String requestId,
    required DemoOrganisationContext org,
    String? targetFacilityName,
  }) {
    if (!canOperateCollection(org)) return false;
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    if (req.assignment != null && req.assignment!.partnerOrgId != org.id) {
      return false;
    }

    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: CollectionStatus.acceptedByPartner,
      assignment: CollectionAssignment(
        partnerOrgId: org.id,
        partnerOrgName: org.name,
        targetFacilityName: targetFacilityName ?? '${org.name} Hub',
        assignedAt: now,
        accepted: true,
        responseNotes: 'Accepted by ${org.name}.',
      ),
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.acceptedByPartner,
          timestamp: now,
          actorOrgName: org.name,
          note: 'Accepted by collection organisation ${org.name}.',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  /// Assigns an internal staff collector belonging to [actingOrg].
  /// Returns false if [actingOrg] is not authorised or does not own this job.
  bool assignInternalCollector({
    required String requestId,
    required DemoOrganisationContext actingOrg,
    required CollectionStaffMember collector,
    required String assignedByMemberName,
    String? instructions,
  }) {
    if (!canManageCollectionAssignment(requestId, actingOrg)) return false;
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    final now = DateTime.now();

    // Ensure the collection org is recorded if request was open
    final assignment = req.assignment ??
        CollectionAssignment(
          partnerOrgId: actingOrg.id,
          partnerOrgName: actingOrg.name,
          targetFacilityName: '${actingOrg.name} Hub',
          assignedAt: now,
          accepted: true,
        );

    _internalAssignments[requestId] = InternalCollectorAssignment(
      collectionRequestId: requestId,
      collectionOrgId: assignment.partnerOrgId,
      collectionOrgName: assignment.partnerOrgName,
      collectorId: collector.id,
      collectorName: collector.name,
      assignedByMemberName: assignedByMemberName,
      assignedAt: now,
      instructions: instructions,
    );

    _requests[idx] = req.copyWith(
      status: req.status == CollectionStatus.collectionRequested ||
              req.status == CollectionStatus.materialReported
          ? CollectionStatus.acceptedByPartner
          : req.status,
      assignment: assignment,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.collectionAssigned,
          timestamp: now,
          actorOrgName: actingOrg.name,
          note:
              'Internal collector ${collector.name} assigned by $assignedByMemberName.',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  /// Sets or reschedules the pickup date, time slot, and instructions.
  bool scheduleCollection({
    required String requestId,
    required DemoOrganisationContext actingOrg,
    required DateTime pickupDate,
    required String timeSlot,
    String? instructions,
  }) {
    if (!canManageCollectionAssignment(requestId, actingOrg)) return false;
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    final existing = _schedules[requestId];
    final now = DateTime.now();

    _schedules[requestId] = CollectionSchedule(
      collectionRequestId: requestId,
      pickupDate: pickupDate,
      timeSlot: timeSlot,
      instructions: instructions,
      rescheduledCount: existing == null ? 0 : existing.rescheduledCount + 1,
    );

    _requests[idx] = req.copyWith(
      status: CollectionStatus.pickupScheduled,
      scheduledPickupDate: pickupDate,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.pickupScheduled,
          timestamp: now,
          actorOrgName: actingOrg.name,
          note: existing == null
              ? 'Pickup scheduled for ${pickupDate.day}/${pickupDate.month}/${pickupDate.year} ($timeSlot).'
              : 'Pickup rescheduled to ${pickupDate.day}/${pickupDate.month}/${pickupDate.year} ($timeSlot).',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  bool cancelCollectorAssignment({
    required String requestId,
    required DemoOrganisationContext actingOrg,
    String? reason,
  }) {
    if (!canManageCollectionAssignment(requestId, actingOrg)) return false;
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    final now = DateTime.now();

    _internalAssignments.remove(requestId);
    _schedules.remove(requestId);
    _requests[idx] = req.copyWith(
      status: CollectionStatus.collectionRequested,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.rejected,
          timestamp: now,
          actorOrgName: actingOrg.name,
          note: reason?.isNotEmpty == true
              ? 'Assignment cancelled: $reason'
              : 'Collector assignment cancelled.',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  void startCollection({
    required String requestId,
    required String actorOrgName,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: req.status,
          timestamp: now,
          actorOrgName: actorOrgName,
          note: 'Collector started pickup / en route to provider.',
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
    _schedules[requestId] = CollectionSchedule(
      collectionRequestId: requestId,
      pickupDate: scheduledDate,
      timeSlot: '10:00 AM – 12:00 PM',
    );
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
    String? discrepancyNote,
    GlPickedImage? photo,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();

    if (photo != null) {
      _collectionPhotos[requestId] = photo;
    }

    final combinedNote = [
      'Verified & collected ${actualQuantity.toStringAsFixed(1)} ${req.unit} (est. ${req.estimatedQuantity.toStringAsFixed(1)} ${req.unit}).',
      if (discrepancyNote != null && discrepancyNote.trim().isNotEmpty)
        'Discrepancy: ${discrepancyNote.trim()}',
      if (note != null && note.trim().isNotEmpty) note.trim(),
    ].join(' ');

    _requests[idx] = req.copyWith(
      status: CollectionStatus.collected,
      actualCollectedQuantity: actualQuantity,
      notes: combinedNote,
      history: [
        ...req.history,
        CollectionStatusHistory(
          status: CollectionStatus.collected,
          timestamp: now,
          actorOrgName: actorOrgName,
          note: combinedNote,
        ),
      ],
    );

    _recalculateTransaction(requestId: requestId, verifiedQty: actualQuantity);
    notifyListeners();
  }

  void _recalculateTransaction({
    required String requestId,
    required double verifiedQty,
    CollectionTransactionType? overrideType,
  }) {
    final existing = _transactions[requestId];
    if (existing == null) return;
    final txType = overrideType ?? existing.transactionType;
    final gross = verifiedQty * existing.ratePerUnitInr;
    final finalAmount = txType == CollectionTransactionType.collectorPaysProvider
        ? (gross - existing.serviceChargeInr).clamp(0.0, double.infinity)
        : existing.serviceChargeInr + gross;

    final nextPaymentStatus = existing.paidAmountInr >= finalAmount && finalAmount > 0
        ? CollectionPaymentStatus.paid
        : (existing.paidAmountInr > 0
            ? CollectionPaymentStatus.partiallyPaid
            : CollectionPaymentStatus.paymentPending);

    _transactions[requestId] = existing.copyWith(
      transactionType: txType,
      verifiedQuantity: verifiedQty,
      grossMaterialValueInr: gross,
      finalPayableAmountInr: finalAmount,
      paymentStatus: nextPaymentStatus,
    );
  }

  void setTransactionType({
    required String requestId,
    required CollectionTransactionType type,
  }) {
    final existing = _transactions[requestId];
    if (existing == null) return;
    if (existing.verifiedQuantity != null) {
      _recalculateTransaction(
        requestId: requestId,
        verifiedQty: existing.verifiedQuantity!,
        overrideType: type,
      );
    } else {
      _transactions[requestId] = existing.copyWith(transactionType: type);
    }
    notifyListeners();
  }

  void recordPayment({
    required String requestId,
    required CollectionPaymentMethod method,
    required double amountInr,
    required String recordedBy,
    String note = '',
  }) {
    final existing = _transactions[requestId];
    if (existing == null || amountInr <= 0) return;

    final now = DateTime.now();
    final record = CollectionPaymentRecord(
      id: 'PAY-${now.microsecondsSinceEpoch % 100000}',
      transactionId: existing.id,
      method: method,
      amountInr: amountInr,
      paidAt: now,
      recordedBy: recordedBy,
      note: note,
    );

    final newPaid = existing.paidAmountInr + amountInr;
    final nextStatus = newPaid >= existing.finalPayableAmountInr
        ? CollectionPaymentStatus.paid
        : CollectionPaymentStatus.partiallyPaid;

    _transactions[requestId] = existing.copyWith(
      paidAmountInr: newPaid,
      paymentStatus: nextStatus,
      payments: [...existing.payments, record],
    );
    notifyListeners();
  }

  void markPaymentSettled({
    required String requestId,
    required String actorName,
  }) {
    final existing = _transactions[requestId];
    if (existing == null) return;
    final remaining = existing.outstandingBalanceInr;
    final updatedPayments = [...existing.payments];
    if (remaining > 0) {
      updatedPayments.add(
        CollectionPaymentRecord(
          id: 'PAY-${DateTime.now().microsecondsSinceEpoch % 100000}',
          transactionId: existing.id,
          method: CollectionPaymentMethod.bankTransfer,
          amountInr: remaining,
          paidAt: DateTime.now(),
          recordedBy: actorName,
          note: 'Final settlement confirmed (Demo).',
        ),
      );
    }
    _transactions[requestId] = existing.copyWith(
      paidAmountInr: existing.finalPayableAmountInr,
      paymentStatus: CollectionPaymentStatus.paid,
      payments: updatedPayments,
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
    greenPointsController.awardCollectionVerified(
      scope: req.sourceOrgId == 'org-demo-household'
          ? GreenWalletScope.household
          : GreenWalletScope.organisation,
      requestId: req.id,
      materialTitle: req.materialTitle,
      materialCategory: req.materialCategory,
      quantity: req.actualCollectedQuantity ?? req.estimatedQuantity,
      unit: req.unit,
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
    // Note: Payment is NEVER auto-settled on collection completion.
    greenPointsController.awardCollectionVerified(
      scope: req.sourceOrgId == 'org-demo-household'
          ? GreenWalletScope.household
          : GreenWalletScope.organisation,
      requestId: req.id,
      materialTitle: req.materialTitle,
      materialCategory: req.materialCategory,
      quantity: req.actualCollectedQuantity ?? req.estimatedQuantity,
      unit: req.unit,
    );
    notifyListeners();
  }
}

final CollectionsController collectionsController = CollectionsController();
