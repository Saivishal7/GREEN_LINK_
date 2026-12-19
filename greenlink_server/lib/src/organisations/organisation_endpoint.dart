import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'organisation_service.dart';

/// Endpoint for organisation registration, membership, capabilities,
/// materials, and locations.
class OrganisationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new [Organisation] in `pending` status with the caller as owner.
  Future<Organisation> createOrganisation(
    Session session, {
    required String name,
    required OrganisationType organisationType,
    required String contactEmail,
    String? registrationNumber,
    String? description,
    String? contactPhone,
    String? website,
  }) {
    return OrganisationService.createOrganisation(
      session,
      name: name,
      organisationType: organisationType,
      contactEmail: contactEmail,
      registrationNumber: registrationNumber,
      description: description,
      contactPhone: contactPhone,
      website: website,
    );
  }

  /// Gets an organisation with its capabilities, materials, and locations.
  Future<Organisation> getOrganisation(Session session, int organisationId) {
    return OrganisationService.getOrganisation(session, organisationId);
  }

  /// Lists organisations where the caller is an active member.
  Future<List<Organisation>> listMyOrganisations(Session session) {
    return OrganisationService.listMyOrganisations(session);
  }

  /// Lists verified, active organisations for discovery.
  Future<List<Organisation>> listVerifiedOrganisations(
    Session session, {
    OrganisationType? organisationType,
  }) {
    return OrganisationService.listVerifiedOrganisations(
      session,
      organisationType: organisationType,
    );
  }

  /// Adds a member to an organisation.
  Future<OrganisationMember> addMember(
    Session session, {
    required int organisationId,
    required int targetUserProfileId,
    OrganisationRole role = OrganisationRole.member,
  }) {
    return OrganisationService.addMember(
      session,
      organisationId: organisationId,
      targetUserProfileId: targetUserProfileId,
      role: role,
    );
  }

  /// Updates an existing member's role.
  Future<OrganisationMember> updateMemberRole(
    Session session, {
    required int organisationId,
    required int targetUserProfileId,
    required OrganisationRole newRole,
  }) {
    return OrganisationService.updateMemberRole(
      session,
      organisationId: organisationId,
      targetUserProfileId: targetUserProfileId,
      newRole: newRole,
    );
  }

  /// Deactivates a member from an organisation.
  Future<OrganisationMember> removeMember(
    Session session, {
    required int organisationId,
    required int targetUserProfileId,
  }) {
    return OrganisationService.removeMember(
      session,
      organisationId: organisationId,
      targetUserProfileId: targetUserProfileId,
    );
  }

  /// Assigns or reactivates a capability for an organisation.
  Future<OrganisationCapability> assignCapability(
    Session session, {
    required int organisationId,
    required CapabilityType capability,
    String? notes,
  }) {
    return OrganisationService.assignCapability(
      session,
      organisationId: organisationId,
      capability: capability,
      notes: notes,
    );
  }

  /// Activates or deactivates an organisation capability.
  Future<OrganisationCapability> setCapabilityActive(
    Session session, {
    required int organisationId,
    required CapabilityType capability,
    required bool isActive,
  }) {
    return OrganisationService.setCapabilityActive(
      session,
      organisationId: organisationId,
      capability: capability,
      isActive: isActive,
    );
  }

  /// Assigns or reactivates a supported material category for an organisation.
  Future<OrganisationMaterial> assignMaterial(
    Session session, {
    required int organisationId,
    required MaterialCategory materialCategory,
    String? notes,
  }) {
    return OrganisationService.assignMaterial(
      session,
      organisationId: organisationId,
      materialCategory: materialCategory,
      notes: notes,
    );
  }

  /// Activates or deactivates a supported material category.
  Future<OrganisationMaterial> setMaterialActive(
    Session session, {
    required int organisationId,
    required MaterialCategory materialCategory,
    required bool isActive,
  }) {
    return OrganisationService.setMaterialActive(
      session,
      organisationId: organisationId,
      materialCategory: materialCategory,
      isActive: isActive,
    );
  }

  /// Adds a physical location to an organisation.
  Future<OrganisationLocation> addLocation(
    Session session, {
    required int organisationId,
    required String label,
    required LocationType locationType,
    required String addressLine1,
    String? addressLine2,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    bool isPrimary = false,
  }) {
    return OrganisationService.addLocation(
      session,
      organisationId: organisationId,
      label: label,
      locationType: locationType,
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      city: city,
      state: state,
      postalCode: postalCode,
      country: country,
      latitude: latitude,
      longitude: longitude,
      serviceRadiusKm: serviceRadiusKm,
      isPrimary: isPrimary,
    );
  }

  /// Updates an existing organisation location.
  Future<OrganisationLocation> updateLocation(
    Session session, {
    required int locationId,
    String? label,
    LocationType? locationType,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    bool? isPrimary,
    bool? isActive,
  }) {
    return OrganisationService.updateLocation(
      session,
      locationId: locationId,
      label: label,
      locationType: locationType,
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      city: city,
      state: state,
      postalCode: postalCode,
      country: country,
      latitude: latitude,
      longitude: longitude,
      serviceRadiusKm: serviceRadiusKm,
      isPrimary: isPrimary,
      isActive: isActive,
    );
  }

  /// Lists active locations for an organisation.
  Future<List<OrganisationLocation>> listLocations(
    Session session,
    int organisationId,
  ) {
    return OrganisationService.listLocations(session, organisationId);
  }
}
