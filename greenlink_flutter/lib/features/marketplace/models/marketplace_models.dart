import 'package:flutter/material.dart';

/// Material categories supported in the GreenLink B2B marketplace.
enum MaterialCategory {
  ferrousMetals('Ferrous Metals', Icons.precision_manufacturing_outlined, true),
  nonFerrousMetals('Non-Ferrous Metals', Icons.bolt_outlined, true),
  plastics('Plastics', Icons.layers_outlined, true),
  electronicComponents('Electronic Components', Icons.memory_rounded, false),
  preciousMetals('Precious Metals', Icons.diamond_outlined, true),
  glass('Glass', Icons.window_outlined, true),
  paperAndCardboard('Paper & Cardboard', Icons.description_outlined, false),
  batteries('Batteries', Icons.battery_charging_full_rounded, false),
  otherRecovered('Other Recovered Materials', Icons.category_outlined, false);

  final String label;
  final IconData icon;
  final bool supportsPurityPercent;

  const MaterialCategory(
    this.label,
    this.icon,
    this.supportsPurityPercent,
  );
}

enum ListingStatus {
  draft('Draft'),
  pendingReview('Pending Review'),
  published('Published'),
  reserved('Reserved'),
  sold('Sold'),
  unavailable('Unavailable');

  final String label;
  const ListingStatus(this.label);
}

enum ProcessingStatus {
  sorted('Sorted'),
  shredded('Shredded'),
  granulated('Granulated'),
  refined('Refined'),
  testedAndGraded('Tested & Graded'),
  dismantled('Dismantled');

  final String label;
  const ProcessingStatus(this.label);
}

enum MarketplaceSortOption {
  recentlyListed('Recently Listed'),
  priceLowToHigh('Price: Low to High'),
  priceHighToLow('Price: High to Low'),
  quantityAvailable('Quantity Available');

  final String label;
  const MarketplaceSortOption(this.label);
}

enum EnquiryStatus {
  pending('Pending'),
  accepted('Accepted'),
  rejected('Rejected'),
  negotiation('Negotiation'),
  completed('Completed');

  final String label;
  const EnquiryStatus(this.label);
}

/// Structured location ready for future Maps integration (Step 9).
class MaterialLocation {
  final String facilityName;
  final String address;
  final String city;
  final String state;
  final String pinCode;
  final double latitude;
  final double longitude;

  const MaterialLocation({
    required this.facilityName,
    required this.address,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.latitude,
    required this.longitude,
  });

  String get shortLabel => '$city, $state';
}

class MaterialListing {
  final String id;
  final String batchId;
  final String name;
  final MaterialCategory category;
  final String description;
  final double quantity;
  final String unit;
  final String grade;
  final double? purityPercent;
  final ProcessingStatus processingStatus;
  final String sourceMaterialInfo;
  final String recoveryMethod;
  final String sellerOrgId;
  final String sellerOrgName;
  final MaterialLocation location;
  final int indicativePricePerUnitInr;
  final DateTime listingDate;
  final ListingStatus status;
  final List<String> galleryLabels;
  final List<String> certifications;

  const MaterialListing({
    required this.id,
    this.batchId = '',
    required this.name,
    required this.category,
    required this.description,
    required this.quantity,
    required this.unit,
    required this.grade,
    this.purityPercent,
    required this.processingStatus,
    required this.sourceMaterialInfo,
    required this.recoveryMethod,
    required this.sellerOrgId,
    required this.sellerOrgName,
    required this.location,
    required this.indicativePricePerUnitInr,
    required this.listingDate,
    required this.status,
    required this.galleryLabels,
    required this.certifications,
  });

  MaterialListing copyWith({
    String? batchId,
    String? name,
    MaterialCategory? category,
    String? description,
    double? quantity,
    String? unit,
    String? grade,
    double? purityPercent,
    bool clearPurity = false,
    ProcessingStatus? processingStatus,
    String? sourceMaterialInfo,
    String? recoveryMethod,
    MaterialLocation? location,
    int? indicativePricePerUnitInr,
    ListingStatus? status,
    List<String>? certifications,
  }) {
    return MaterialListing(
      id: id,
      batchId: batchId ?? this.batchId,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      grade: grade ?? this.grade,
      purityPercent: clearPurity ? null : (purityPercent ?? this.purityPercent),
      processingStatus: processingStatus ?? this.processingStatus,
      sourceMaterialInfo: sourceMaterialInfo ?? this.sourceMaterialInfo,
      recoveryMethod: recoveryMethod ?? this.recoveryMethod,
      sellerOrgId: sellerOrgId,
      sellerOrgName: sellerOrgName,
      location: location ?? this.location,
      indicativePricePerUnitInr:
          indicativePricePerUnitInr ?? this.indicativePricePerUnitInr,
      listingDate: listingDate,
      status: status ?? this.status,
      galleryLabels: galleryLabels,
      certifications: certifications ?? this.certifications,
    );
  }
}

class BuyerEnquiry {
  final String id;
  final String listingId;
  final String listingName;
  final String sellerOrgName;
  final String buyerOrgName;
  final String contactInfo;
  final double requestedQuantity;
  final String unit;
  final String message;
  final int indicativePricePerUnitInr;
  final bool isPurchaseRequest;
  final EnquiryStatus status;
  final DateTime createdAt;

  const BuyerEnquiry({
    required this.id,
    required this.listingId,
    required this.listingName,
    required this.sellerOrgName,
    required this.buyerOrgName,
    required this.contactInfo,
    required this.requestedQuantity,
    required this.unit,
    required this.message,
    required this.indicativePricePerUnitInr,
    required this.isPurchaseRequest,
    required this.status,
    required this.createdAt,
  });

  BuyerEnquiry copyWith({EnquiryStatus? status}) {
    return BuyerEnquiry(
      id: id,
      listingId: listingId,
      listingName: listingName,
      sellerOrgName: sellerOrgName,
      buyerOrgName: buyerOrgName,
      contactInfo: contactInfo,
      requestedQuantity: requestedQuantity,
      unit: unit,
      message: message,
      indicativePricePerUnitInr: indicativePricePerUnitInr,
      isPurchaseRequest: isPurchaseRequest,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}

