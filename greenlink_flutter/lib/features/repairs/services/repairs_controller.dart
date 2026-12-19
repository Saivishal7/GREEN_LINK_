import 'package:flutter/foundation.dart';

import '../../../shared/widgets/gl_image_picker_field.dart';
import '../../demo/models/demo_persona.dart';
import '../data/repairs_demo_data.dart';
import '../models/repair_models.dart';

/// Demo state controller for Household Repair Service Requests.
///
/// Clearly labelled demo data until Serverpod repair endpoints are connected.
class RepairsController extends ChangeNotifier {
  final List<RepairRequest> _requests = RepairsDemoData.initialRequests();

  List<RepairRequest> get requests => List.unmodifiable(_requests);

  bool canHandleRepairs(DemoOrganisationContext org) {
    const allowed = {'repair', 'refurbishment', 'verification'};
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  /// Requests open to any repair organisation (unassigned & awaiting pickup/triage).
  List<RepairRequest> availableRequestsForPartner() {
    return _requests
        .where(
          (r) =>
              r.assignedRepairOrgId == null &&
              (r.status == RepairRequestStatus.submitted ||
                  r.status == RepairRequestStatus.awaitingAssignment),
        )
        .toList();
  }

  /// Requests owned by [orgId].
  List<RepairRequest> assignedRequestsForPartner(String orgId) {
    return _requests.where((r) => r.assignedRepairOrgId == orgId).toList();
  }

  bool acceptRequestByPartner({
    required String requestId,
    required DemoOrganisationContext org,
  }) {
    if (!canHandleRepairs(org)) return false;
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    if (req.assignedRepairOrgId != null && req.assignedRepairOrgId != org.id) {
      return false;
    }

    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: RepairRequestStatus.repairPartnerAssigned,
      assignedRepairOrgId: org.id,
      assignedRepairOrgName: org.name,
      history: [
        ...req.history,
        RepairStatusHistory(
          status: RepairRequestStatus.repairPartnerAssigned,
          timestamp: now,
          actorName: org.name,
          note: 'Accepted by repair partner ${org.name}.',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  bool provideQuotation({
    required String requestId,
    required DemoOrganisationContext org,
    required int amountInr,
    required String summary,
    required int estimatedDays,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    if (req.assignedRepairOrgId != org.id) return false;

    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: RepairRequestStatus.quotationProvided,
      quotation: RepairQuotation(
        amountInr: amountInr,
        summary: summary.trim(),
        estimatedDays: estimatedDays,
        providedByOrgName: org.name,
      ),
      history: [
        ...req.history,
        RepairStatusHistory(
          status: RepairRequestStatus.quotationProvided,
          timestamp: now,
          actorName: org.name,
          note: 'Quotation ₹$amountInr provided ($estimatedDays day(s)).',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  bool advancePartnerRepairStatus({
    required String requestId,
    required DemoOrganisationContext org,
    required RepairRequestStatus nextStatus,
    String? note,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return false;
    final req = _requests[idx];
    if (req.assignedRepairOrgId != org.id) return false;

    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: nextStatus,
      history: [
        ...req.history,
        RepairStatusHistory(
          status: nextStatus,
          timestamp: now,
          actorName: org.name,
          note: note ?? 'Status updated to ${nextStatus.label}.',
        ),
      ],
    );
    notifyListeners();
    return true;
  }

  String createRepairRequest({
    required RepairItemCategory itemCategory,
    required String itemName,
    String description = '',
    required String problemNeeded,
    GlPickedImage? photo,
    required String serviceAddress,
    required DateTime preferredServiceDate,
    required String contactDetails,
    String customerName = 'Indiranagar Household',
  }) {
    final now = DateTime.now();
    final id = 'REP-${302 + _requests.length}';
    final req = RepairRequest(
      id: id,
      itemCategory: itemCategory,
      itemName: itemName.trim(),
      description: description.trim(),
      problemNeeded: problemNeeded.trim(),
      photo: photo,
      serviceAddress: serviceAddress.trim(),
      preferredServiceDate: preferredServiceDate,
      contactDetails: contactDetails.trim(),
      status: RepairRequestStatus.submitted,
      createdAt: now,
      history: [
        RepairStatusHistory(
          status: RepairRequestStatus.submitted,
          timestamp: now,
          actorName: customerName,
          note: 'Repair service request submitted (Demo).',
        ),
      ],
    );
    _requests.insert(0, req);
    notifyListeners();
    return id;
  }

  void updateStatus({
    required String requestId,
    required RepairRequestStatus nextStatus,
    required String actorName,
    String? assignedRepairOrgName,
    RepairQuotation? quotation,
    String? note,
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final now = DateTime.now();
    _requests[idx] = req.copyWith(
      status: nextStatus,
      assignedRepairOrgName: assignedRepairOrgName,
      quotation: quotation,
      history: [
        ...req.history,
        RepairStatusHistory(
          status: nextStatus,
          timestamp: now,
          actorName: actorName,
          note: note ?? 'Status updated to ${nextStatus.label}.',
        ),
      ],
    );
    notifyListeners();
  }

  void respondToQuotation({
    required String requestId,
    required bool accept,
    String customerName = 'Indiranagar Household',
  }) {
    final idx = _requests.indexWhere((r) => r.id == requestId);
    if (idx == -1) return;
    final req = _requests[idx];
    final quote = req.quotation;
    if (quote == null) return;

    final nextStatus = accept
        ? RepairRequestStatus.approvedByCustomer
        : RepairRequestStatus.cancelled;
    final now = DateTime.now();

    _requests[idx] = req.copyWith(
      status: nextStatus,
      quotation: quote.copyWith(accepted: accept),
      history: [
        ...req.history,
        RepairStatusHistory(
          status: nextStatus,
          timestamp: now,
          actorName: customerName,
          note: accept
              ? 'Customer accepted quotation ₹${quote.amountInr}.'
              : 'Customer rejected quotation ₹${quote.amountInr}; request cancelled.',
        ),
      ],
    );
    notifyListeners();
  }
}

final RepairsController repairsController = RepairsController();

