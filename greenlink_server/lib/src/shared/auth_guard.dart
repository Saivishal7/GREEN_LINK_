import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../generated/protocol.dart';

/// Server-side authentication and authorization helpers for GreenLink.
abstract final class AuthGuard {
  /// Returns the authenticated [UuidValue] or throws [GreenLinkException].
  static UuidValue requireAuthUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw GreenLinkException(
        message: 'Authentication required.',
        code: ErrorCode.unauthorized,
      );
    }
    return authInfo.authUserId;
  }

  /// Resolves the caller's active [UserProfile] from `session.authenticated`.
  static Future<UserProfile> requireActiveUserProfile(Session session) async {
    final authUserId = requireAuthUserId(session);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw GreenLinkException(
        message: 'User profile not found. Create a user profile first.',
        code: ErrorCode.notFound,
      );
    }
    if (!profile.isActive) {
      throw GreenLinkException(
        message: 'User profile is inactive.',
        code: ErrorCode.forbidden,
      );
    }
    return profile;
  }

  /// Ensures the authenticated user holds [Scope.admin].
  static void requireAdminScope(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw GreenLinkException(
        message: 'Authentication required.',
        code: ErrorCode.unauthorized,
      );
    }
    if (!authInfo.scopes.contains(Scope.admin)) {
      throw GreenLinkException(
        message: 'Administrator privileges required.',
        code: ErrorCode.forbidden,
      );
    }
  }

  /// Returns `true` if the authenticated user holds [Scope.admin].
  static bool isAdmin(Session session) {
    return session.authenticated?.scopes.contains(Scope.admin) ?? false;
  }

  /// Ensures the caller is an active member of [organisationId] with one of
  /// [allowedRoles].
  static Future<OrganisationMember> requireOrganisationMember(
    Session session, {
    required int organisationId,
    required int userProfileId,
    Set<OrganisationRole> allowedRoles = const {
      OrganisationRole.owner,
      OrganisationRole.admin,
      OrganisationRole.member,
    },
  }) async {
    final member = await OrganisationMember.db.findFirstRow(
      session,
      where: (t) =>
          t.organisationId.equals(organisationId) &
          t.userProfileId.equals(userProfileId) &
          t.isActive.equals(true),
    );
    if (member == null) {
      throw GreenLinkException(
        message: 'You are not an active member of this organisation.',
        code: ErrorCode.forbidden,
      );
    }
    if (!allowedRoles.contains(member.role)) {
      throw GreenLinkException(
        message: 'Insufficient organisation role for this action.',
        code: ErrorCode.forbidden,
      );
    }
    return member;
  }
}
