import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/auth_guard.dart';

/// Business logic for [Organisation], memberships, capabilities, materials,
/// locations, and admin verification.
abstract final class OrganisationService {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// Registers a new [Organisation] in `pending` verification status and adds
  /// the authenticated caller as its `owner`.
  static Future<Organisation> createOrganisation(
    Session session, {
    required String name,
    required OrganisationType organisationType,
    required String contactEmail,
    String? registrationNumber,
    String? description,
    String? contactPhone,
    String? website,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    final cleanName = _requireNonEmpty(name, 'name');
    final cleanEmail = _requireValidEmail(contactEmail);
    final cleanRegNum = _normalizeOptional(registrationNumber);

    if (cleanRegNum != null) {
      final duplicate = await Organisation.db.findFirstRow(
        session,
        where: (t) => t.registrationNumber.equals(cleanRegNum),
      );
      if (duplicate != null) {
        throw GreenLinkException(
          message:
              'An organisation with this registration number already exists.',
          code: ErrorCode.conflict,
        );
      }
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final org = await Organisation.db.insertRow(
        session,
        Organisation(
          name: cleanName,
          organisationType: organisationType,
          registrationNumber: cleanRegNum,
          description: _normalizeOptional(description),
          contactEmail: cleanEmail,
          contactPhone: _normalizeOptional(contactPhone),
          website: _normalizeOptional(website),
          verificationStatus: VerificationStatus.pending,
          createdById: caller.id!,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await OrganisationMember.db.insertRow(
        session,
        OrganisationMember(
          organisationId: org.id!,
          userProfileId: caller.id!,
          role: OrganisationRole.owner,
          isActive: true,
          joinedAt: now,
        ),
        transaction: transaction,
      );

      return org;
    });
  }

  /// Fetches an [Organisation] with its members, capabilities, materials, and
  /// locations. Non-members and non-admins can only view active, verified
  /// organisations.
  static Future<Organisation> getOrganisation(
    Session session,
    int organisationId,
  ) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    final org = await Organisation.db.findById(
      session,
      organisationId,
      include: Organisation.include(
        capabilities: OrganisationCapability.includeList(),
        materials: OrganisationMaterial.includeList(),
        locations: OrganisationLocation.includeList(),
      ),
    );
    if (org == null) {
      throw GreenLinkException(
        message: 'Organisation not found.',
        code: ErrorCode.notFound,
      );
    }

    final isAdmin = AuthGuard.isAdmin(session);
    if (!isAdmin) {
      final membership = await OrganisationMember.db.findFirstRow(
        session,
        where: (t) =>
            t.organisationId.equals(organisationId) &
            t.userProfileId.equals(caller.id!) &
            t.isActive.equals(true),
      );
      final isPubliclyVisible =
          org.isActive && org.verificationStatus == VerificationStatus.verified;
      if (membership == null && !isPubliclyVisible) {
        throw GreenLinkException(
          message: 'You do not have access to view this organisation.',
          code: ErrorCode.forbidden,
        );
      }
    }

    return org;
  }

  /// Lists all active organisations where the caller is an active member.
  static Future<List<Organisation>> listMyOrganisations(Session session) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    final memberships = await OrganisationMember.db.find(
      session,
      where: (t) =>
          t.userProfileId.equals(caller.id!) & t.isActive.equals(true),
    );
    if (memberships.isEmpty) return [];

    final orgIds = memberships.map((m) => m.organisationId).toSet();
    return Organisation.db.find(
      session,
      where: (t) => t.id.inSet(orgIds) & t.isActive.equals(true),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Lists active, verified organisations, optionally filtered by
  /// [organisationType].
  static Future<List<Organisation>> listVerifiedOrganisations(
    Session session, {
    OrganisationType? organisationType,
  }) async {
    await AuthGuard.requireActiveUserProfile(session);
    return Organisation.db.find(
      session,
      where: (t) {
        var expr =
            t.isActive.equals(true) &
            t.verificationStatus.equals(VerificationStatus.verified);
        if (organisationType != null) {
          expr = expr & t.organisationType.equals(organisationType);
        }
        return expr;
      },
      include: Organisation.include(
        capabilities: OrganisationCapability.includeList(
          where: (c) => c.isActive.equals(true),
        ),
        materials: OrganisationMaterial.includeList(
          where: (m) => m.isActive.equals(true),
        ),
        locations: OrganisationLocation.includeList(
          where: (l) => l.isActive.equals(true),
        ),
      ),
      orderBy: (t) => t.name,
    );
  }

  /// Adds a user to an organisation. Requires caller to be an active `owner`
  /// or `admin` of that organisation. Only an `owner` can assign `owner`.
  static Future<OrganisationMember> addMember(
    Session session, {
    required int organisationId,
    required int targetUserProfileId,
    OrganisationRole role = OrganisationRole.member,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    final callerMember = await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    if (role == OrganisationRole.owner &&
        callerMember.role != OrganisationRole.owner) {
      throw GreenLinkException(
        message: 'Only an organisation owner can assign the owner role.',
        code: ErrorCode.forbidden,
      );
    }

    final targetUser = await UserProfile.db.findById(
      session,
      targetUserProfileId,
    );
    if (targetUser == null || !targetUser.isActive) {
      throw GreenLinkException(
        message: 'Target user profile not found or inactive.',
        code: ErrorCode.notFound,
      );
    }

    final existing = await OrganisationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.userProfileId.equals(targetUserProfileId),
    );
    if (existing != null) {
      if (existing.isActive) {
        throw GreenLinkException(
          message: 'User is already an active member of this organisation.',
          code: ErrorCode.conflict,
        );
      }
      return OrganisationMember.db.updateRow(
        session,
        existing.copyWith(
          role: role,
          isActive: true,
          joinedAt: DateTime.now().toUtc(),
        ),
      );
    }

    return OrganisationMember.db.insertRow(
      session,
      OrganisationMember(
        organisationId: organisationId,
        userProfileId: targetUserProfileId,
        role: role,
        isActive: true,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Updates a member's role in an organisation. Prevents demoting the last
  /// active owner.
  static Future<OrganisationMember> updateMemberRole(
    Session session, {
    required int organisationId,
    required int targetUserProfileId,
    required OrganisationRole newRole,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    final callerMember = await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final targetMember = await OrganisationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.userProfileId.equals(targetUserProfileId) &
          t.isActive.equals(true),
    );
    if (targetMember == null) {
      throw GreenLinkException(
        message: 'Active organisation member not found.',
        code: ErrorCode.notFound,
      );
    }

    if ((targetMember.role == OrganisationRole.owner ||
            newRole == OrganisationRole.owner) &&
        callerMember.role != OrganisationRole.owner) {
      throw GreenLinkException(
        message: 'Only an organisation owner can modify owner roles.',
        code: ErrorCode.forbidden,
      );
    }

    if (targetMember.role == OrganisationRole.owner &&
        newRole != OrganisationRole.owner) {
      final ownerCount = await OrganisationMember.db.count(
        session,
        where: (t) =>
            t.organisationId.equals(organisationId) &
            t.role.equals(OrganisationRole.owner) &
            t.isActive.equals(true),
      );
      if (ownerCount <= 1) {
        throw GreenLinkException(
          message: 'Cannot demote the last active owner of an organisation.',
          code: ErrorCode.validationError,
        );
      }
    }

    return OrganisationMember.db.updateRow(
      session,
      targetMember.copyWith(role: newRole),
    );
  }

  /// Deactivates a member from an organisation. Prevents removing the last
  /// active owner.
  static Future<OrganisationMember> removeMember(
    Session session, {
    required int organisationId,
    required int targetUserProfileId,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    final callerMember = await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final targetMember = await OrganisationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.userProfileId.equals(targetUserProfileId) &
          t.isActive.equals(true),
    );
    if (targetMember == null) {
      throw GreenLinkException(
        message: 'Active organisation member not found.',
        code: ErrorCode.notFound,
      );
    }

    if (targetMember.role == OrganisationRole.owner &&
        callerMember.role != OrganisationRole.owner) {
      throw GreenLinkException(
        message: 'Only an organisation owner can remove another owner.',
        code: ErrorCode.forbidden,
      );
    }

    if (targetMember.role == OrganisationRole.owner) {
      final ownerCount = await OrganisationMember.db.count(
        session,
        where: (t) =>
            t.organisationId.equals(organisationId) &
            t.role.equals(OrganisationRole.owner) &
            t.isActive.equals(true),
      );
      if (ownerCount <= 1) {
        throw GreenLinkException(
          message: 'Cannot remove the last active owner of an organisation.',
          code: ErrorCode.validationError,
        );
      }
    }

    return OrganisationMember.db.updateRow(
      session,
      targetMember.copyWith(isActive: false),
    );
  }

  /// Assigns (or reactivates) a [CapabilityType] for an organisation.
  static Future<OrganisationCapability> assignCapability(
    Session session, {
    required int organisationId,
    required CapabilityType capability,
    String? notes,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final cleanNotes = _normalizeOptional(notes);
    final existing = await OrganisationCapability.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.capability.equals(capability),
    );
    if (existing != null) {
      return OrganisationCapability.db.updateRow(
        session,
        existing.copyWith(
          isActive: true,
          notes: cleanNotes ?? existing.notes,
        ),
      );
    }

    return OrganisationCapability.db.insertRow(
      session,
      OrganisationCapability(
        organisationId: organisationId,
        capability: capability,
        isActive: true,
        notes: cleanNotes,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Activates or deactivates an existing [OrganisationCapability].
  static Future<OrganisationCapability> setCapabilityActive(
    Session session, {
    required int organisationId,
    required CapabilityType capability,
    required bool isActive,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final existing = await OrganisationCapability.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.capability.equals(capability),
    );
    if (existing == null) {
      throw GreenLinkException(
        message: 'Capability assignment not found for this organisation.',
        code: ErrorCode.notFound,
      );
    }

    return OrganisationCapability.db.updateRow(
      session,
      existing.copyWith(isActive: isActive),
    );
  }

  /// Assigns (or reactivates) a supported [MaterialCategory] for an
  /// organisation.
  static Future<OrganisationMaterial> assignMaterial(
    Session session, {
    required int organisationId,
    required MaterialCategory materialCategory,
    String? notes,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final cleanNotes = _normalizeOptional(notes);
    final existing = await OrganisationMaterial.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.materialCategory.equals(materialCategory),
    );
    if (existing != null) {
      return OrganisationMaterial.db.updateRow(
        session,
        existing.copyWith(
          isActive: true,
          notes: cleanNotes ?? existing.notes,
        ),
      );
    }

    return OrganisationMaterial.db.insertRow(
      session,
      OrganisationMaterial(
        organisationId: organisationId,
        materialCategory: materialCategory,
        isActive: true,
        notes: cleanNotes,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Activates or deactivates an existing [OrganisationMaterial].
  static Future<OrganisationMaterial> setMaterialActive(
    Session session, {
    required int organisationId,
    required MaterialCategory materialCategory,
    required bool isActive,
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final existing = await OrganisationMaterial.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.materialCategory.equals(materialCategory),
    );
    if (existing == null) {
      throw GreenLinkException(
        message: 'Material assignment not found for this organisation.',
        code: ErrorCode.notFound,
      );
    }

    return OrganisationMaterial.db.updateRow(
      session,
      existing.copyWith(isActive: isActive),
    );
  }

  /// Adds a new [OrganisationLocation] to an organisation. If [isPrimary] is
  /// `true`, clears `isPrimary` on other locations of the same organisation.
  static Future<OrganisationLocation> addLocation(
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
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    await _requireActiveOrganisation(session, organisationId);
    await AuthGuard.requireOrganisationMember(
      session,
      organisationId: organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    _validateGeo(
      latitude: latitude,
      longitude: longitude,
      serviceRadiusKm: serviceRadiusKm,
    );

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      if (isPrimary) {
        await _clearPrimaryLocations(
          session,
          organisationId: organisationId,
          now: now,
          transaction: transaction,
        );
      }

      return OrganisationLocation.db.insertRow(
        session,
        OrganisationLocation(
          organisationId: organisationId,
          label: _requireNonEmpty(label, 'label'),
          locationType: locationType,
          addressLine1: _requireNonEmpty(addressLine1, 'addressLine1'),
          addressLine2: _normalizeOptional(addressLine2),
          city: _requireNonEmpty(city, 'city'),
          state: _requireNonEmpty(state, 'state'),
          postalCode: _requireNonEmpty(postalCode, 'postalCode'),
          country: _requireNonEmpty(country, 'country'),
          latitude: latitude,
          longitude: longitude,
          serviceRadiusKm: serviceRadiusKm,
          isPrimary: isPrimary,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  /// Updates an existing [OrganisationLocation].
  static Future<OrganisationLocation> updateLocation(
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
  }) async {
    final caller = await AuthGuard.requireActiveUserProfile(session);
    final existing = await OrganisationLocation.db.findById(
      session,
      locationId,
    );
    if (existing == null) {
      throw GreenLinkException(
        message: 'Organisation location not found.',
        code: ErrorCode.notFound,
      );
    }

    await _requireActiveOrganisation(session, existing.organisationId);
    await AuthGuard.requireOrganisationMember(
      session,
      organisationId: existing.organisationId,
      userProfileId: caller.id!,
      allowedRoles: {OrganisationRole.owner, OrganisationRole.admin},
    );

    final nextLat = latitude ?? existing.latitude;
    final nextLng = longitude ?? existing.longitude;
    final nextRadius = serviceRadiusKm ?? existing.serviceRadiusKm;
    _validateGeo(
      latitude: nextLat,
      longitude: nextLng,
      serviceRadiusKm: nextRadius,
    );

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      if (isPrimary == true && !existing.isPrimary) {
        await _clearPrimaryLocations(
          session,
          organisationId: existing.organisationId,
          now: now,
          transaction: transaction,
        );
      }

      return OrganisationLocation.db.updateRow(
        session,
        existing.copyWith(
          label: label == null
              ? existing.label
              : _requireNonEmpty(label, 'label'),
          locationType: locationType ?? existing.locationType,
          addressLine1: addressLine1 == null
              ? existing.addressLine1
              : _requireNonEmpty(addressLine1, 'addressLine1'),
          addressLine2: addressLine2 == null
              ? existing.addressLine2
              : _normalizeOptional(addressLine2),
          city: city == null ? existing.city : _requireNonEmpty(city, 'city'),
          state: state == null
              ? existing.state
              : _requireNonEmpty(state, 'state'),
          postalCode: postalCode == null
              ? existing.postalCode
              : _requireNonEmpty(postalCode, 'postalCode'),
          country: country == null
              ? existing.country
              : _requireNonEmpty(country, 'country'),
          latitude: nextLat,
          longitude: nextLng,
          serviceRadiusKm: nextRadius,
          isPrimary: isPrimary ?? existing.isPrimary,
          isActive: isActive ?? existing.isActive,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });
  }

  /// Lists active locations for an organisation.
  static Future<List<OrganisationLocation>> listLocations(
    Session session,
    int organisationId,
  ) async {
    await getOrganisation(session, organisationId);
    return OrganisationLocation.db.find(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) & t.isActive.equals(true),
      orderBy: (t) => t.isPrimary.desc(),
    );
  }

  /// Admin-only: lists organisations by verification status (defaults to
  /// `pending`).
  static Future<List<Organisation>> listOrganisationsForAdmin(
    Session session, {
    VerificationStatus status = VerificationStatus.pending,
  }) async {
    AuthGuard.requireAdminScope(session);
    return Organisation.db.find(
      session,
      where: (t) => t.verificationStatus.equals(status),
      orderBy: (t) => t.createdAt,
    );
  }

  /// Admin-only: verifies or rejects an [Organisation].
  static Future<Organisation> verifyOrganisation(
    Session session, {
    required int organisationId,
    required VerificationStatus decision,
    String? verificationNotes,
  }) async {
    AuthGuard.requireAdminScope(session);
    final adminProfile = await AuthGuard.requireActiveUserProfile(session);

    if (decision == VerificationStatus.pending) {
      throw GreenLinkException(
        message: 'Verification decision must be verified or rejected.',
        code: ErrorCode.validationError,
      );
    }

    final org = await Organisation.db.findById(session, organisationId);
    if (org == null) {
      throw GreenLinkException(
        message: 'Organisation not found.',
        code: ErrorCode.notFound,
      );
    }

    final now = DateTime.now().toUtc();
    return Organisation.db.updateRow(
      session,
      org.copyWith(
        verificationStatus: decision,
        verificationNotes: _normalizeOptional(verificationNotes),
        verifiedAt: now,
        verifiedById: adminProfile.id!,
        updatedAt: now,
      ),
    );
  }

  static Future<Organisation> _requireActiveOrganisation(
    Session session,
    int organisationId,
  ) async {
    final org = await Organisation.db.findById(session, organisationId);
    if (org == null || !org.isActive) {
      throw GreenLinkException(
        message: 'Organisation not found or inactive.',
        code: ErrorCode.notFound,
      );
    }
    return org;
  }

  static Future<void> _clearPrimaryLocations(
    Session session, {
    required int organisationId,
    required DateTime now,
    required Transaction transaction,
  }) async {
    final existingPrimaries = await OrganisationLocation.db.find(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) & t.isPrimary.equals(true),
      transaction: transaction,
    );
    for (final loc in existingPrimaries) {
      await OrganisationLocation.db.updateRow(
        session,
        loc.copyWith(isPrimary: false, updatedAt: now),
        transaction: transaction,
      );
    }
  }

  static String _requireNonEmpty(String value, String fieldName) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw GreenLinkException(
        message: '$fieldName must not be empty.',
        code: ErrorCode.validationError,
      );
    }
    return trimmed;
  }

  static String _requireValidEmail(String email) {
    final trimmed = email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(trimmed)) {
      throw GreenLinkException(
        message: 'Invalid contact email format.',
        code: ErrorCode.validationError,
      );
    }
    return trimmed;
  }

  static String? _normalizeOptional(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static void _validateGeo({
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
  }) {
    if ((latitude == null) != (longitude == null)) {
      throw GreenLinkException(
        message: 'Both latitude and longitude must be provided together.',
        code: ErrorCode.validationError,
      );
    }
    if (latitude != null && (latitude < -90 || latitude > 90)) {
      throw GreenLinkException(
        message: 'Latitude must be between -90 and 90.',
        code: ErrorCode.validationError,
      );
    }
    if (longitude != null && (longitude < -180 || longitude > 180)) {
      throw GreenLinkException(
        message: 'Longitude must be between -180 and 180.',
        code: ErrorCode.validationError,
      );
    }
    if (serviceRadiusKm != null && serviceRadiusKm <= 0) {
      throw GreenLinkException(
        message: 'serviceRadiusKm must be greater than zero.',
        code: ErrorCode.validationError,
      );
    }
  }
}
