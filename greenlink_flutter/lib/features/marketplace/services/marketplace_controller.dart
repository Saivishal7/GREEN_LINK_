import 'package:flutter/foundation.dart';

import '../../demo/models/demo_persona.dart';
import '../data/marketplace_demo_data.dart';
import '../models/marketplace_models.dart';

/// Manages Demo Mode state for the B2B Material Marketplace (Step 7).
///
/// Enforces capability-aware actions without treating capabilities as mutually
/// exclusive user roles.
class MarketplaceController extends ChangeNotifier {
  final List<MaterialListing> _listings = MarketplaceDemoData.initialListings();
  final List<BuyerEnquiry> _enquiries = MarketplaceDemoData.initialEnquiries();
  final Set<String> _savedListingIds = {'MAT-101'};
  int _nextBatchSequence = 143;

  MarketplaceController() {
    final year = DateTime.now().year;
    for (var i = 0; i < _listings.length; i++) {
      if (_listings[i].batchId.isEmpty) {
        final seq = (101 + i).toString().padLeft(6, '0');
        _listings[i] = _listings[i].copyWith(batchId: 'GL-BATCH-$year-$seq');
      }
    }
  }

  /// Generates a unique physical material batch identifier (e.g. GL-BATCH-2026-000143).
  String generateBatchId() {
    final year = DateTime.now().year;
    while (true) {
      final candidate =
          'GL-BATCH-$year-${_nextBatchSequence.toString().padLeft(6, '0')}';
      _nextBatchSequence++;
      if (!_listings.any((l) => l.batchId == candidate)) {
        return candidate;
      }
    }
  }

  List<MaterialListing> get listings => List.unmodifiable(_listings);
  List<BuyerEnquiry> get enquiries => List.unmodifiable(_enquiries);
  Set<String> get savedListingIds => Set.unmodifiable(_savedListingIds);

  bool isSaved(String listingId) => _savedListingIds.contains(listingId);

  MaterialListing? findById(String id) {
    for (final item in _listings) {
      if (item.id == id) return item;
    }
    return null;
  }

  /// Organisations with seller/supply capabilities can create & manage listings.
  bool canCreateListings(DemoOrganisationContext org) {
    const allowed = {
      'material provider',
      'recycler',
      'material seller',
      'segregation',
      'repair',
      'refurbishment',
      'dismantling',
    };
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  /// Organisations with buyer/procurement/processing capabilities can send enquiries.
  bool canSendEnquiries(DemoOrganisationContext org) {
    const allowed = {
      'material buyer',
      'manufacturing',
      'recycler',
      'refurbishment',
      'repair',
      'dismantling',
    };
    return org.capabilities.any((c) => allowed.contains(c.toLowerCase()));
  }

  void toggleSaved(String listingId) {
    if (_savedListingIds.contains(listingId)) {
      _savedListingIds.remove(listingId);
    } else {
      _savedListingIds.add(listingId);
    }
    notifyListeners();
  }

  void addListing(MaterialListing listing) {
    final withBatch = listing.batchId.trim().isEmpty
        ? listing.copyWith(batchId: generateBatchId())
        : listing;
    _listings.insert(0, withBatch);
    notifyListeners();
  }

  void updateListing(MaterialListing updated) {
    final idx = _listings.indexWhere((l) => l.id == updated.id);
    if (idx != -1) {
      final existingBatchId = _listings[idx].batchId;
      _listings[idx] = updated.batchId.trim().isEmpty
          ? updated.copyWith(batchId: existingBatchId)
          : updated;
      notifyListeners();
    }
  }

  void updateListingStatus(String id, ListingStatus status) {
    final idx = _listings.indexWhere((l) => l.id == id);
    if (idx != -1) {
      _listings[idx] = _listings[idx].copyWith(status: status);
      notifyListeners();
    }
  }

  void submitEnquiry(BuyerEnquiry enquiry) {
    _enquiries.insert(0, enquiry);
    notifyListeners();
  }

  void updateEnquiryStatus(String enquiryId, EnquiryStatus status) {
    final idx = _enquiries.indexWhere((e) => e.id == enquiryId);
    if (idx != -1) {
      _enquiries[idx] = _enquiries[idx].copyWith(status: status);
      notifyListeners();
    }
  }
}

final MarketplaceController marketplaceController = MarketplaceController();

