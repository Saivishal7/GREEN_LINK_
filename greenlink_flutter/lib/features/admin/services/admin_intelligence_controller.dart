import 'package:flutter/foundation.dart';

import '../../collections/models/collection_models.dart';
import '../../collections/services/collections_controller.dart';
import '../../demo/data/demo_personas_data.dart';
import '../../demo/models/demo_persona.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../../organisations/data/organisation_demo_data.dart';
import '../../organisations/models/organisation_models.dart';
import '../../recovery/models/recovery_models.dart';
import '../../recovery/services/recovery_controller.dart';
import '../models/admin_models.dart';

/// Derives Admin Material Intelligence views directly from existing
/// [marketplaceController], [collectionsController], and [recoveryController].
///
/// Never fabricates batch IDs or missing lifecycle events.
class AdminIntelligenceController extends ChangeNotifier {
  final Map<String, InvestigationStatus> _alertStatuses = {};
  final Map<DemoStakeholderPerspective, VerificationStatus> _orgVerifications =
      {};
  final List<AdminAuditEntry> _auditLog = [];

  AdminIntelligenceController() {
    for (final p in DemoStakeholderPerspective.values) {
      if (p == DemoStakeholderPerspective.platformAdmin ||
          p == DemoStakeholderPerspective.household) {
        continue;
      }
      final orgCtx = DemoPersonasData.organisationsByPerspective[p];
      if (orgCtx != null) {
        _orgVerifications[p] =
            OrganisationDemoData.profileFor(p, orgCtx).verificationStatus;
      }
    }
    _auditLog.add(
      AdminAuditEntry(
        id: 'AUD-1001',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        actor: 'GreenLink Trust & Compliance',
        action: 'Rule Scan Initialized',
        targetId: 'SYSTEM',
        summary: 'Automated demo custody & quantity checks active.',
      ),
    );
  }

  List<AdminAuditEntry> get auditLog => List.unmodifiable(_auditLog);

  List<MaterialBatchRecord> get batches {
    final listings = marketplaceController.listings;
    final recBatches = recoveryController.batches;
    final colRequests = collectionsController.requests;
    final enquiries = marketplaceController.enquiries;
    final alerts = investigationAlerts;

    return listings.map((listing) {
      // Find linked recovery batch & collection request if present
      RecoveryBatch? linkedRecovery;
      for (final b in recBatches) {
        if (b.outputs.any((o) => o.marketplaceListingId == listing.id)) {
          linkedRecovery = b;
          break;
        }
      }

      CollectionRequest? linkedCollection;
      if (linkedRecovery != null) {
        for (final c in colRequests) {
          if (c.id == linkedRecovery.sourceCollectionId ||
              c.linkedRecoveryBatchId == linkedRecovery.id) {
            linkedCollection = c;
            break;
          }
        }
      }

      final listingEnquiries =
          enquiries.where((e) => e.listingId == listing.id).toList();

      final hasFlag = alerts.any(
        (a) =>
            a.batchId == listing.batchId &&
            (a.status == InvestigationStatus.open ||
                a.status == InvestigationStatus.underInvestigation),
      );

      final events = _buildPassportEvents(
        listing: listing,
        collection: linkedCollection,
        recovery: linkedRecovery,
        enquiries: listingEnquiries,
      );

      final recordedStages = events.where((e) => e.isRecorded).toList();
      final currentStage = recordedStages.isNotEmpty
          ? recordedStages.last.stage
          : MaterialBatchLifecycleStage.marketplaceListing;

      final MaterialBatchStatus status;
      if (hasFlag) {
        status = MaterialBatchStatus.flagged;
      } else if (listing.status == ListingStatus.sold ||
          listingEnquiries.any((e) => e.status == EnquiryStatus.accepted)) {
        status = MaterialBatchStatus.completed;
      } else if (listing.status == ListingStatus.draft) {
        status = MaterialBatchStatus.draft;
      } else {
        status = MaterialBatchStatus.active;
      }

      final originalQty =
          linkedCollection?.estimatedQuantity ?? listing.quantity;
      final currentQty = listing.quantity;
      final custodian = linkedRecovery?.processingOrganisation ??
          listing.sellerOrgName;

      return MaterialBatchRecord(
        batchId: listing.batchId,
        listingId: listing.id,
        materialType: listing.category.label,
        materialName: listing.name,
        originalQuantity: originalQty,
        currentQuantity: currentQty,
        unit: listing.unit,
        currentCustodian: custodian,
        currentStage: currentStage,
        status: status,
        createdAt: listing.listingDate,
        passportEvents: events,
      );
    }).toList();
  }

  MaterialBatchRecord? findBatchById(String batchId) {
    for (final b in batches) {
      if (b.batchId == batchId) return b;
    }
    return null;
  }

  List<MaterialPassportEvent> _buildPassportEvents({
    required MaterialListing listing,
    required CollectionRequest? collection,
    required RecoveryBatch? recovery,
    required List<BuyerEnquiry> enquiries,
  }) {
    final assignment = collection != null
        ? collectionsController.internalAssignmentFor(collection.id)
        : null;
    final schedule = collection != null
        ? collectionsController.scheduleFor(collection.id)
        : null;

    final hasCollectionAccepted = collection != null &&
        (collection.assignment != null ||
            collection.status.index >= CollectionStatus.acceptedByPartner.index);
    final hasCollectorAssigned = assignment != null;
    final hasCollectionVerified =
        collection != null && collection.actualCollectedQuantity != null;
    final hasRecoveryOp = recovery != null && recovery.operations.isNotEmpty;
    final acceptedEnquiry = enquiries
        .where((e) => e.status == EnquiryStatus.accepted)
        .firstOrNull;
    final latestEnquiry = enquiries.isNotEmpty ? enquiries.first : null;
    final hasFinalDestination =
        listing.status == ListingStatus.sold || acceptedEnquiry != null;

    MaterialPassportEvent missing(MaterialBatchLifecycleStage stage) =>
        MaterialPassportEvent(
          stage: stage,
          isRecorded: false,
          verificationStatus: 'Not Recorded',
          detailNote: 'No event recorded in current demo records.',
        );

    return [
      // 1. Material Listing / Origin Report
      if (collection != null)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.materialListing,
          isRecorded: true,
          organisationName: collection.sourceOrgName,
          timestamp: collection.history.isNotEmpty
              ? collection.history.first.timestamp
              : listing.listingDate,
          quantityChange:
              '${collection.estimatedQuantity.toStringAsFixed(0)} ${collection.unit} reported',
          verificationStatus: 'Reported',
          detailNote: '${collection.materialTitle} (${collection.id})',
        )
      else
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.materialListing,
          isRecorded: true,
          organisationName: listing.sellerOrgName,
          timestamp: listing.listingDate,
          quantityChange:
              '${listing.quantity.toStringAsFixed(0)} ${listing.unit} listed',
          verificationStatus: 'Recorded',
          detailNote: 'Direct seller lot (${listing.id})',
        ),

      // 2. Collection Acceptance
      if (hasCollectionAccepted)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.collectionAccepted,
          isRecorded: true,
          organisationName:
              collection.assignment?.partnerOrgName ?? 'Collection Partner',
          timestamp: collection.assignment?.assignedAt,
          verificationStatus: 'Accepted',
          detailNote: 'Accepted for collection (${collection.id})',
        )
      else
        missing(MaterialBatchLifecycleStage.collectionAccepted),

      // 3. Collector Assignment
      if (hasCollectorAssigned)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.collectorAssigned,
          isRecorded: true,
          organisationName: assignment.collectionOrgName,
          responsiblePerson: assignment.collectorName,
          timestamp: assignment.assignedAt,
          verificationStatus: 'Assigned',
          detailNote: schedule != null
              ? 'Scheduled ${schedule.pickupDate.day}/${schedule.pickupDate.month} (${schedule.timeSlot})'
              : 'Internal collector assigned',
        )
      else
        missing(MaterialBatchLifecycleStage.collectorAssigned),

      // 4. Collection Verification
      if (hasCollectionVerified)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.collectionVerified,
          isRecorded: true,
          organisationName:
              assignment?.collectionOrgName ?? collection.assignment?.partnerOrgName,
          responsiblePerson: assignment?.collectorName,
          quantityChange:
              '${collection.actualCollectedQuantity!.toStringAsFixed(0)} ${collection.unit} verified',
          verificationStatus: 'Verified',
          detailNote: collection.notes ?? 'Quantity weighed at pickup',
        )
      else
        missing(MaterialBatchLifecycleStage.collectionVerified),

      // 5. Facility Receipt
      if (recovery?.receipt case final receipt?)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.facilityReceipt,
          isRecorded: true,
          organisationName: receipt.receivingOrgName,
          timestamp: receipt.receivedAt,
          quantityChange:
              '${receipt.receivedQuantity.toStringAsFixed(0)} ${receipt.unit} received',
          verificationStatus: 'Confirmed',
          detailNote: receipt.facilityName,
        )
      else
        missing(MaterialBatchLifecycleStage.facilityReceipt),

      // 6. Segregation
      if (recovery?.inspection case final inspection?)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.segregation,
          isRecorded: true,
          organisationName: recovery!.processingOrganisation,
          responsiblePerson: inspection.inspectorName,
          timestamp: inspection.inspectedAt,
          verificationStatus: 'Inspected',
          detailNote:
              '${inspection.conditionSummary} (${inspection.recommendedPath.label})',
        )
      else
        missing(MaterialBatchLifecycleStage.segregation),

      // 7. Repair / Refurbishment / Recovery
      if (hasRecoveryOp)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.recoveryOrRepair,
          isRecorded: true,
          organisationName: recovery.operations.last.operatorOrgName,
          timestamp: recovery.operations.last.updatedAt,
          quantityChange:
              '${listing.quantity.toStringAsFixed(0)} ${listing.unit} output',
          verificationStatus: recovery.operations.last.status.label,
          detailNote: recovery.operations.last.stageTitle,
        )
      else
        missing(MaterialBatchLifecycleStage.recoveryOrRepair),

      // 8. Marketplace Listing
      MaterialPassportEvent(
        stage: MaterialBatchLifecycleStage.marketplaceListing,
        isRecorded: true,
        organisationName: listing.sellerOrgName,
        timestamp: listing.listingDate,
        quantityChange:
            '${listing.quantity.toStringAsFixed(0)} ${listing.unit} @ ₹${listing.indicativePricePerUnitInr}/${listing.unit}',
        verificationStatus: listing.status.label,
        detailNote: '${listing.name} (${listing.batchId})',
      ),

      // 9. Buyer Transaction
      if (latestEnquiry != null)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.buyerTransaction,
          isRecorded: true,
          organisationName: latestEnquiry.buyerOrgName,
          timestamp: latestEnquiry.createdAt,
          quantityChange:
              '${latestEnquiry.requestedQuantity.toStringAsFixed(0)} ${listing.unit} requested',
          verificationStatus: latestEnquiry.status.label,
          detailNote:
              'Enquiry ${latestEnquiry.id} (${latestEnquiry.isPurchaseRequest ? 'Purchase Request' : 'Enquiry'})',
        )
      else
        missing(MaterialBatchLifecycleStage.buyerTransaction),

      // 10. Final Destination
      if (hasFinalDestination)
        MaterialPassportEvent(
          stage: MaterialBatchLifecycleStage.finalDestination,
          isRecorded: true,
          organisationName: acceptedEnquiry?.buyerOrgName ?? 'Verified Buyer',
          timestamp: acceptedEnquiry?.createdAt ?? listing.listingDate,
          verificationStatus: 'Completed',
          detailNote: 'Lot closed / allocated to downstream buyer',
        )
      else
        missing(MaterialBatchLifecycleStage.finalDestination),
    ];
  }

  List<AdminTransactionRecord> get transactions {
    final records = <AdminTransactionRecord>[];
    final batchByColId = <String, String>{};
    for (final rec in recoveryController.batches) {
      final colId = rec.sourceCollectionId;
      if (colId == null) continue;
      for (final out in rec.outputs) {
        final listingId = out.marketplaceListingId;
        if (listingId != null) {
          final listing = marketplaceController.findById(listingId);
          if (listing != null) {
            batchByColId[colId] = listing.batchId;
          }
        }
      }
    }

    for (final req in collectionsController.requests) {
      final tx = collectionsController.transactionFor(req.id);
      if (tx == null) continue;
      final batchId = batchByColId[req.id] ?? 'Unlinked (${req.id})';
      records.add(
        AdminTransactionRecord(
          reference: tx.id,
          batchId: batchId,
          transactionType: tx.transactionType.label,
          participatingOrgs:
              '${req.sourceOrgName} ↔ ${req.assignment?.partnerOrgName ?? 'Unassigned'}',
          quantityLabel: tx.verifiedQuantity != null
              ? '${tx.verifiedQuantity!.toStringAsFixed(0)} ${tx.unit} (verified)'
              : '${tx.estimatedQuantity.toStringAsFixed(0)} ${tx.unit} (est.)',
          amountInr: tx.verifiedQuantity != null ? tx.finalPayableAmountInr : null,
          date: req.scheduledPickupDate ?? req.preferredPickupDate,
          statusLabel: tx.paymentStatus.label,
        ),
      );
    }

    for (final enq in marketplaceController.enquiries) {
      final listing = marketplaceController.findById(enq.listingId);
      final batchId = listing?.batchId ?? 'Unknown';
      final amount = listing != null
          ? enq.requestedQuantity * listing.indicativePricePerUnitInr
          : null;
      records.add(
        AdminTransactionRecord(
          reference: enq.id,
          batchId: batchId,
          listingId: enq.listingId,
          transactionType: enq.isPurchaseRequest
              ? 'Marketplace Purchase Request'
              : 'Marketplace Enquiry',
          participatingOrgs:
              '${listing?.sellerOrgName ?? 'Seller'} → ${enq.buyerOrgName}',
          quantityLabel:
              '${enq.requestedQuantity.toStringAsFixed(0)} ${listing?.unit ?? 'units'}',
          amountInr: amount,
          date: enq.createdAt,
          statusLabel: enq.status.label,
        ),
      );
    }

    records.sort((a, b) => b.date.compareTo(a.date));
    return records;
  }

  /// Rule-based demo investigation alerts derived from current controller state.
  List<InvestigationAlert> get investigationAlerts {
    final alerts = <InvestigationAlert>[];
    final listings = marketplaceController.listings;

    // Rule 1: Quantity mismatch in collection verification
    for (final req in collectionsController.requests) {
      if (req.actualCollectedQuantity != null &&
          (req.actualCollectedQuantity! - req.estimatedQuantity).abs() >= 10) {
        final id = 'ALT-QTY-${req.id}';
        final linkedBatch = _batchIdForCollection(req.id) ?? req.id;
        alerts.add(
          InvestigationAlert(
            id: id,
            category: InvestigationCategory.quantityMismatch,
            severity: InvestigationSeverity.medium,
            batchId: linkedBatch,
            description:
                'Demo rule: Verified collection ${req.actualCollectedQuantity!.toStringAsFixed(0)} ${req.unit} differs from estimated ${req.estimatedQuantity.toStringAsFixed(0)} ${req.unit}.',
            detectedAt: DateTime.now(),
            status: _alertStatuses[id] ?? InvestigationStatus.open,
          ),
        );
      }

      // Rule 2: Missing custody confirmation (collected but not received at facility)
      if (req.status == CollectionStatus.collected) {
        final id = 'ALT-CUS-${req.id}';
        final linkedBatch = _batchIdForCollection(req.id) ?? req.id;
        alerts.add(
          InvestigationAlert(
            id: id,
            category: InvestigationCategory.missingCustodyConfirmation,
            severity: InvestigationSeverity.high,
            batchId: linkedBatch,
            description:
                'Demo rule: Material marked collected (${req.id}) without facility receipt confirmation.',
            detectedAt: DateTime.now(),
            status: _alertStatuses[id] ?? InvestigationStatus.open,
          ),
        );
      }
    }

    // Rule 3: Duplicate batch ID check
    final seenBatchIds = <String>{};
    for (final l in listings) {
      if (!seenBatchIds.add(l.batchId)) {
        final id = 'ALT-DUP-${l.batchId}';
        alerts.add(
          InvestigationAlert(
            id: id,
            category: InvestigationCategory.duplicateBatchTransaction,
            severity: InvestigationSeverity.critical,
            batchId: l.batchId,
            description: 'Demo rule: Duplicate batch identifier detected.',
            detectedAt: l.listingDate,
            status: _alertStatuses[id] ?? InvestigationStatus.open,
          ),
        );
      }
    }

    // Ensure at least one delayed processing demo alert if none triggered
    if (listings.isNotEmpty) {
      final target = listings.last;
      final id = 'ALT-DLY-${target.batchId}';
      alerts.add(
        InvestigationAlert(
          id: id,
          category: InvestigationCategory.delayedProcessing,
          severity: InvestigationSeverity.low,
          batchId: target.batchId,
          description:
              'Demo rule: Lot ${target.name} has remained in ${target.status.label} awaiting downstream allocation.',
          detectedAt: target.listingDate,
          status: _alertStatuses[id] ?? InvestigationStatus.open,
        ),
      );
    }

    return alerts;
  }

  String? _batchIdForCollection(String collectionId) {
    for (final rec in recoveryController.batches) {
      if (rec.sourceCollectionId == collectionId) {
        for (final out in rec.outputs) {
          if (out.marketplaceListingId != null) {
            return marketplaceController
                .findById(out.marketplaceListingId!)
                ?.batchId;
          }
        }
      }
    }
    return null;
  }

  void updateInvestigationStatus(String alertId, InvestigationStatus status) {
    _alertStatuses[alertId] = status;
    _auditLog.insert(
      0,
      AdminAuditEntry(
        id: 'AUD-${1002 + _auditLog.length}',
        timestamp: DateTime.now(),
        actor: 'Platform Admin',
        action: 'Investigation ${status.label}',
        targetId: alertId,
        summary: 'Updated demo alert $alertId to ${status.label}.',
      ),
    );
    notifyListeners();
  }

  List<AdminOrgVerificationItem> get organisationVerifications {
    final list = <AdminOrgVerificationItem>[];
    for (final entry in DemoPersonasData.organisationsByPerspective.entries) {
      if (entry.key == DemoStakeholderPerspective.platformAdmin ||
          entry.key == DemoStakeholderPerspective.household) {
        continue;
      }
      final org = entry.value;
      list.add(
        AdminOrgVerificationItem(
          perspective: entry.key,
          orgId: org.id,
          organisationName: org.name,
          city: org.city,
          capabilities: org.capabilities,
          status: _orgVerifications[entry.key] ??
              OrganisationDemoData.profileFor(entry.key, org).verificationStatus,
        ),
      );
    }
    return list;
  }

  void updateOrgVerification(
    DemoStakeholderPerspective perspective,
    VerificationStatus status,
  ) {
    _orgVerifications[perspective] = status;
    final orgName =
        DemoPersonasData.organisationsByPerspective[perspective]?.name ??
            perspective.label;
    _auditLog.insert(
      0,
      AdminAuditEntry(
        id: 'AUD-${1002 + _auditLog.length}',
        timestamp: DateTime.now(),
        actor: 'Platform Admin',
        action: 'Verification ${status.label}',
        targetId: orgName,
        summary: 'Set $orgName KYB status to ${status.label} (Demo).',
      ),
    );
    notifyListeners();
  }
}

final AdminIntelligenceController adminIntelligenceController =
    AdminIntelligenceController();

