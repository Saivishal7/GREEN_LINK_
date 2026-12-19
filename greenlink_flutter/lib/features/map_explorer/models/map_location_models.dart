import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../collections/models/collection_models.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../../organisations/models/organisation_models.dart';

/// Distinct visual marker categories for the GreenLink operational map.
enum MapMarkerKind {
  collectionPoint(
    label: 'Collection Point',
    icon: Icons.local_shipping_outlined,
    color: AppColors.vermilion,
    hexColor: '#E43D12',
  ),
  processingFacility(
    label: 'Segregation / Processing',
    icon: Icons.hub_outlined,
    color: AppColors.rose,
    hexColor: '#D6536D',
  ),
  recyclingCentre(
    label: 'Recycling Centre',
    icon: Icons.recycling_rounded,
    color: AppColors.charcoal,
    hexColor: '#242321',
  ),
  repairRefurbCentre(
    label: 'Repair / Refurb Centre',
    icon: Icons.build_outlined,
    color: AppColors.blush,
    hexColor: '#FFA2B6',
  ),
  warehouse(
    label: 'Warehouse',
    icon: Icons.warehouse_outlined,
    color: AppColors.charcoalMuted,
    hexColor: '#5B5854',
  ),
  materialListing(
    label: 'Available Material',
    icon: Icons.storefront_outlined,
    color: AppColors.mustard,
    hexColor: '#EFB11D',
  );

  final String label;
  final IconData icon;
  final Color color;
  final String hexColor;

  const MapMarkerKind({
    required this.label,
    required this.icon,
    required this.color,
    required this.hexColor,
  });
}

/// Unified presentation model aggregating facilities, collection pickups, and
/// marketplace material locations without duplicating underlying business data.
class MapExplorerItem {
  final String id;
  final MapMarkerKind kind;
  final String title;
  final String organisationId;
  final String organisationName;
  final String address;
  final String city;
  final String state;
  final String pinCode;
  final double latitude;
  final double longitude;
  final String contactInfo;
  final String operatingStatus;
  final List<String> capabilities;
  final List<String> services;
  final FacilityType? facilityType;
  final MaterialListing? materialListing;
  final CollectionRequest? collectionRequest;
  final String? recentActivitySummary;
  final bool isCurrentDemoOrg;

  const MapExplorerItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.organisationId,
    required this.organisationName,
    required this.address,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.latitude,
    required this.longitude,
    required this.contactInfo,
    required this.operatingStatus,
    required this.capabilities,
    required this.services,
    this.facilityType,
    this.materialListing,
    this.collectionRequest,
    this.recentActivitySummary,
    this.isCurrentDemoOrg = false,
  });

  String get shortLocation => '$city, $state ($pinCode)';
}

