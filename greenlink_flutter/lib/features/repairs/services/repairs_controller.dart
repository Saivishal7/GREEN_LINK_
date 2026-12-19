import 'package:flutter/foundation.dart';

import '../../../shared/widgets/gl_image_picker_field.dart';
import '../data/repairs_demo_data.dart';
import '../models/repair_models.dart';

/// Demo state controller for Household Repair Service Requests.
///
/// Clearly labelled demo data until Serverpod repair endpoints are connected.
class RepairsController extends ChangeNotifier {
  final List<RepairRequest> _requests = RepairsDemoData.initialRequests();

  List<RepairRequest> get requests => List.unmodifiable(_requests);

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
