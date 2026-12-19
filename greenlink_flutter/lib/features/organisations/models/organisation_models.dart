import 'package:flutter/material.dart';

/// All 10 supported GreenLink organisation capabilities.
/// Organisations can hold multiple capabilities simultaneously.
enum OrganisationCapability {
  materialProvider(
    label: 'Material Provider',
    description: 'Supplies discarded electronics, tyres, wood, glass, or auto parts.',
    operationalInfo: 'Schedules outbound pickups and logs batch manifests.',
    icon: Icons.inventory_2_outlined,
  ),
  collection(
    label: 'Collection',
    description: 'Operates first-mile pickup fleets and chain-of-custody transport.',
    operationalInfo: 'Accepts pickup assignments and records GPS handoffs.',
    icon: Icons.local_shipping_outlined,
  ),
  segregation(
    label: 'Segregation',
    description: 'Grades, weighs, and separates incoming batches into clean fractions.',
    operationalInfo: 'Routes repairable assets away from raw material recycling.',
    icon: Icons.hub_outlined,
  ),
  repair(
    label: 'Repair',
    description: 'Diagnoses and restores functional hardware components.',
    operationalInfo: 'Maintains bench diagnostics and component replacement queues.',
    icon: Icons.build_outlined,
  ),
  refurbishment(
    label: 'Refurbishment',
    description: 'Tests, certifies, and reconditions assemblies for reuse.',
    operationalInfo: 'Issues warranty-ready secondary hardware inventory.',
    icon: Icons.verified_outlined,
  ),
  dismantling(
    label: 'Dismantling',
    description: 'Safely disassembles complex equipment and isolates hazards.',
    operationalInfo: 'Extracts high-purity sub-assemblies and hazardous fractions.',
    icon: Icons.handyman_outlined,
  ),
  recycling(
    label: 'Recycling',
    description: 'Processes recovered streams into secondary raw materials.',
    operationalInfo: 'Records extraction yields and grade certifications.',
    icon: Icons.recycling_rounded,
  ),
  manufacturing(
    label: 'Manufacturing',
    description: 'Uses recovered feedstock in industrial production lines.',
    operationalInfo: 'Sources specification-verified secondary raw materials.',
    icon: Icons.precision_manufacturing_outlined,
  ),
  materialBuying(
    label: 'Material Buying',
    description: 'Procures verified recovered lots through the marketplace.',
    operationalInfo: 'Submits bulk RFQs and manages procurement contracts.',
    icon: Icons.shopping_bag_outlined,
  ),
  materialSelling(
    label: 'Material Selling',
    description: 'Publishes recovered lots and refurbished inventory for sale.',
    operationalInfo: 'Manages lot pricing, documentation, and buyer enquiries.',
    icon: Icons.storefront_outlined,
  );

  final String label;
  final String description;
  final String operationalInfo;
  final IconData icon;

  const OrganisationCapability({
    required this.label,
    required this.description,
    required this.operationalInfo,
    required this.icon,
  });
}

/// Simple member permission levels (separate from organisation capabilities).
enum OrganisationPermission {
  owner('Organisation Owner'),
  administrator('Organisation Administrator'),
  operationsManager('Operations Manager'),
  member('Member');

  final String label;
  const OrganisationPermission(this.label);
}

enum MembershipStatus {
  active('Active'),
  pendingInvite('Pending Invite');

  final String label;
  const MembershipStatus(this.label);
}

enum FacilityType {
  collectionCentre('Collection Centre'),
  segregationFacility('Segregation Facility'),
  repairCentre('Repair Centre'),
  refurbishmentCentre('Refurbishment Centre'),
  recyclingFacility('Recycling Facility'),
  manufacturingFacility('Manufacturing Facility'),
  warehouse('Warehouse');

  final String label;
  const FacilityType(this.label);
}

enum FacilityOperationalStatus {
  operational('Operational'),
  maintenance('Maintenance'),
  standby('Standby');

  final String label;
  const FacilityOperationalStatus(this.label);
}

enum VerificationStatus {
  notSubmitted('Not Submitted'),
  underReview('Under Review'),
  verified('Verified'),
  actionRequired('Action Required');

  final String label;
  const VerificationStatus(this.label);
}

class OrganisationProfileModel {
  final String id;
  final String name;
  final String initials;
  final String description;
  final String category;
  final VerificationStatus verificationStatus;
  final String email;
  final String phone;
  final String website;
  final String address;
  final String city;
  final String state;
  final String pinCode;
  final String registeredDate;

  const OrganisationProfileModel({
    required this.id,
    required this.name,
    required this.initials,
    required this.description,
    required this.category,
    required this.verificationStatus,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.registeredDate,
  });

  OrganisationProfileModel copyWith({
    String? name,
    String? initials,
    String? description,
    String? category,
    VerificationStatus? verificationStatus,
    String? email,
    String? phone,
    String? website,
    String? address,
    String? city,
    String? state,
    String? pinCode,
  }) {
    return OrganisationProfileModel(
      id: id,
      name: name ?? this.name,
      initials: initials ?? this.initials,
      description: description ?? this.description,
      category: category ?? this.category,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      registeredDate: registeredDate,
    );
  }
}

class OrganisationMemberModel {
  final String id;
  final String name;
  final String email;
  final MembershipStatus status;
  final OrganisationPermission permission;
  final String dateJoined;

  const OrganisationMemberModel({
    required this.id,
    required this.name,
    required this.email,
    required this.status,
    required this.permission,
    required this.dateJoined,
  });

  OrganisationMemberModel copyWith({
    OrganisationPermission? permission,
    MembershipStatus? status,
  }) {
    return OrganisationMemberModel(
      id: id,
      name: name,
      email: email,
      status: status ?? this.status,
      permission: permission ?? this.permission,
      dateJoined: dateJoined,
    );
  }
}

class OrganisationFacilityModel {
  final String id;
  final String name;
  final FacilityType type;
  final String address;
  final String contact;
  final List<OrganisationCapability> supportedCapabilities;
  final FacilityOperationalStatus status;

  const OrganisationFacilityModel({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.contact,
    required this.supportedCapabilities,
    required this.status,
  });

  OrganisationFacilityModel copyWith({
    String? name,
    FacilityType? type,
    String? address,
    String? contact,
    List<OrganisationCapability>? supportedCapabilities,
    FacilityOperationalStatus? status,
  }) {
    return OrganisationFacilityModel(
      id: id,
      name: name ?? this.name,
      type: type ?? this.type,
      address: address ?? this.address,
      contact: contact ?? this.contact,
      supportedCapabilities:
          supportedCapabilities ?? this.supportedCapabilities,
      status: status ?? this.status,
    );
  }
}

class VerificationDocumentItem {
  final String title;
  final String statusLabel;
  final bool isCompleted;

  const VerificationDocumentItem({
    required this.title,
    required this.statusLabel,
    required this.isCompleted,
  });
}

class OrganisationSettingsModel {
  final bool autoAcceptVerifiedPickups;
  final bool showInMapExplorer;
  final bool emailNotifications;
  final bool smsManifestAlerts;
  final bool weeklyTraceabilityDigest;

  const OrganisationSettingsModel({
    this.autoAcceptVerifiedPickups = false,
    this.showInMapExplorer = true,
    this.emailNotifications = true,
    this.smsManifestAlerts = true,
    this.weeklyTraceabilityDigest = true,
  });

  OrganisationSettingsModel copyWith({
    bool? autoAcceptVerifiedPickups,
    bool? showInMapExplorer,
    bool? emailNotifications,
    bool? smsManifestAlerts,
    bool? weeklyTraceabilityDigest,
  }) {
    return OrganisationSettingsModel(
      autoAcceptVerifiedPickups:
          autoAcceptVerifiedPickups ?? this.autoAcceptVerifiedPickups,
      showInMapExplorer: showInMapExplorer ?? this.showInMapExplorer,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      smsManifestAlerts: smsManifestAlerts ?? this.smsManifestAlerts,
      weeklyTraceabilityDigest:
          weeklyTraceabilityDigest ?? this.weeklyTraceabilityDigest,
    );
  }
}

