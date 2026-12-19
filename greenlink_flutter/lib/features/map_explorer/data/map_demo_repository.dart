import '../../collections/models/collection_models.dart';
import '../../collections/services/collections_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../../organisations/models/organisation_models.dart';
import '../models/map_location_models.dart';

/// Builds unified [MapExplorerItem] records by reusing existing Marketplace
/// [MaterialLocation], [CollectionsController] pickup requests, and simulated
/// multi-organisation facility hubs.
abstract final class MapDemoRepository {
  static List<MapExplorerItem> buildAllItems(
    DemoOrganisationContext activeOrg,
  ) {
    final items = <MapExplorerItem>[];

    // 1. Multi-organisation facility hubs (aligned with DemoPersonasData)
    final facilityHubs = [
      MapExplorerItem(
        id: 'MAP-FAC-1',
        kind: MapMarkerKind.collectionPoint,
        title: 'Apex Tech Campus — Material Intake Dock',
        organisationId: 'org-demo-provider',
        organisationName: 'Apex Tech Campus Bengaluru',
        address: 'Plot 42, Electronic City Phase II',
        city: 'Bengaluru',
        state: 'KA',
        pinCode: '560100',
        latitude: 12.8452,
        longitude: 77.6602,
        contactInfo: '+91 80 4120 9800',
        operatingStatus: 'Operational',
        capabilities: const ['Material Provider'],
        services: const ['E-Waste Staging', 'Palletised Dock Dispatch'],
        facilityType: FacilityType.collectionCentre,
        recentActivitySummary: '3 active pickup requests scheduled.',
        isCurrentDemoOrg: activeOrg.id == 'org-demo-provider',
      ),
      MapExplorerItem(
        id: 'MAP-FAC-2',
        kind: MapMarkerKind.collectionPoint,
        title: 'Vanguard Reverse Logistics — Hyderabad Fleet Hub',
        organisationId: 'org-demo-collector',
        organisationName: 'Vanguard Reverse Logistics',
        address: 'Survey 45, Jeedimetla Industrial Area',
        city: 'Hyderabad',
        state: 'TS',
        pinCode: '500055',
        latitude: 17.5169,
        longitude: 78.4426,
        contactInfo: '+91 40 2309 7700',
        operatingStatus: 'Operational',
        capabilities: const ['Collection', 'Segregation'],
        services: const ['GPS Custody Fleet', 'A-Frame Glass & Tyre Haulage'],
        facilityType: FacilityType.collectionCentre,
        recentActivitySummary: '5 assigned pickups in active transit.',
        isCurrentDemoOrg: activeOrg.id == 'org-demo-collector',
      ),
      MapExplorerItem(
        id: 'MAP-FAC-3',
        kind: MapMarkerKind.processingFacility,
        title: 'Meridian Sorting & Assay Hub',
        organisationId: 'org-demo-segregator',
        organisationName: 'Meridian Sorting & Assay Hub',
        address: 'Sector 7, Chakan MIDC',
        city: 'Pune',
        state: 'MH',
        pinCode: '410501',
        latitude: 18.7606,
        longitude: 73.8636,
        contactInfo: '+91 20 6610 4400',
        operatingStatus: 'Operational',
        capabilities: const ['Segregation', 'Dismantling'],
        services: const ['Weighbridge Intake', 'Optical Glass & PCB Sorting'],
        facilityType: FacilityType.segregationFacility,
        recentActivitySummary: 'Batch REC-105 awaiting intake inspection.',
        isCurrentDemoOrg: activeOrg.id == 'org-demo-segregator',
      ),
      MapExplorerItem(
        id: 'MAP-FAC-4',
        kind: MapMarkerKind.repairRefurbCentre,
        title: 'CircuitRestore Labs — Diagnostics & Refurb Centre',
        organisationId: 'org-demo-repair',
        organisationName: 'CircuitRestore Labs',
        address: 'Plot 8, Ambattur Industrial Estate',
        city: 'Chennai',
        state: 'TN',
        pinCode: '600058',
        latitude: 13.0982,
        longitude: 80.1612,
        contactInfo: '+91 44 2625 3300',
        operatingStatus: 'Operational',
        capabilities: const ['Repair', 'Refurbishment', 'Material Buyer'],
        services: const ['Laptop Bench Repair', 'PSU Load-Bank Testing'],
        facilityType: FacilityType.refurbishmentCentre,
        recentActivitySummary: '40 laptop units in active repair (REC-102).',
        isCurrentDemoOrg: activeOrg.id == 'org-demo-repair',
      ),
      MapExplorerItem(
        id: 'MAP-FAC-5',
        kind: MapMarkerKind.recyclingCentre,
        title: 'TerraCore Metals & Polymers — Recovery Plant',
        organisationId: 'org-demo-recycler',
        organisationName: 'TerraCore Metals & Polymers',
        address: 'Plot 14, GIDC Vatva Phase III',
        city: 'Ahmedabad',
        state: 'GJ',
        pinCode: '382445',
        latitude: 22.9562,
        longitude: 72.6345,
        contactInfo: '+91 79 2589 1122',
        operatingStatus: 'Operational',
        capabilities: const ['Dismantling', 'Recycling', 'Material Seller'],
        services: const [
          'Hydrometallurgical Copper Recovery',
          'ABS Granulation',
        ],
        facilityType: FacilityType.recyclingFacility,
        recentActivitySummary: 'Batch REC-101 produced 4 recoverable fractions.',
        isCurrentDemoOrg: activeOrg.id == 'org-demo-recycler',
      ),
      MapExplorerItem(
        id: 'MAP-FAC-6',
        kind: MapMarkerKind.warehouse,
        title: 'Kinetix Industrial — Feedstock Receiving Warehouse',
        organisationId: 'org-demo-buyer',
        organisationName: 'Kinetix Industrial Manufacturing',
        address: 'Plot 31, SIDCO Industrial Estate',
        city: 'Coimbatore',
        state: 'TN',
        pinCode: '641021',
        latitude: 10.9601,
        longitude: 76.9688,
        contactInfo: '+91 422 400 1122',
        operatingStatus: 'Operational',
        capabilities: const ['Manufacturing', 'Material Buyer'],
        services: const ['Bulk Cullet & Crumb Rubber Intake', 'RFQ Desk'],
        facilityType: FacilityType.warehouse,
        recentActivitySummary: '2 active procurement RFQs.',
        isCurrentDemoOrg: activeOrg.id == 'org-demo-buyer',
      ),
    ];
    items.addAll(facilityHubs);

    // 2. Reuse live Marketplace MaterialLocation records
    for (final listing in marketplaceController.listings) {
      if (listing.status == ListingStatus.unavailable) continue;
      items.add(
        MapExplorerItem(
          id: 'MAP-${listing.id}',
          kind: MapMarkerKind.materialListing,
          title: listing.name,
          organisationId: listing.sellerOrgId,
          organisationName: listing.sellerOrgName,
          address: listing.location.address,
          city: listing.location.city,
          state: listing.location.state,
          pinCode: listing.location.pinCode,
          latitude: listing.location.latitude,
          longitude: listing.location.longitude,
          contactInfo: 'Via GreenLink Marketplace',
          operatingStatus: listing.status.label,
          capabilities: const ['Material Seller'],
          services: [listing.category.label, listing.processingStatus.label],
          materialListing: listing,
          recentActivitySummary:
              '${listing.quantity.toStringAsFixed(0)} ${listing.unit} • ₹${listing.indicativePricePerUnitInr}/${listing.unit}',
          isCurrentDemoOrg: activeOrg.id == listing.sellerOrgId,
        ),
      );
    }

    // 3. Reuse active CollectionRequest pickup locations
    for (final req in collectionsController.requests) {
      if (req.status == CollectionStatus.completed) continue;
      final coords = _coordsForAddress(req.pickupAddress);
      items.add(
        MapExplorerItem(
          id: 'MAP-${req.id}',
          kind: MapMarkerKind.collectionPoint,
          title: '${req.id}: ${req.materialTitle}',
          organisationId: req.sourceOrgId,
          organisationName: req.sourceOrgName,
          address: req.pickupAddress,
          city: coords.city,
          state: coords.state,
          pinCode: coords.pin,
          latitude: coords.lat,
          longitude: coords.lng,
          contactInfo: req.contactInfo,
          operatingStatus: req.status.label,
          capabilities: const ['Material Provider', 'Collection'],
          services: [req.materialCategory],
          collectionRequest: req,
          recentActivitySummary:
              req.assignment?.partnerOrgName ?? 'Awaiting partner assignment',
          isCurrentDemoOrg: activeOrg.id == req.sourceOrgId ||
              activeOrg.id == req.assignment?.partnerOrgId,
        ),
      );
    }

    return items;
  }

  static ({double lat, double lng, String city, String state, String pin})
      _coordsForAddress(String address) {
    final lower = address.toLowerCase();
    if (lower.contains('pune')) {
      return (lat: 18.5913, lng: 73.7389, city: 'Pune', state: 'MH', pin: '411057');
    }
    if (lower.contains('hyderabad')) {
      return (
        lat: 17.4948,
        lng: 78.4016,
        city: 'Hyderabad',
        state: 'TS',
        pin: '500055',
      );
    }
    return (
      lat: 12.8458,
      lng: 77.6612,
      city: 'Bengaluru',
      state: 'KA',
      pin: '560100',
    );
  }
}

