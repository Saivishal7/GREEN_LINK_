import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/auth_guard.dart';

/// Business logic for [UserProfile] management.
abstract final class UserProfileService {
  static const Set<String> _allowedPreferredModes = {
    'individual',
    'organisation',
  };

  /// Creates a [UserProfile] linked to the authenticated [AuthUser].
  static Future<UserProfile> createProfile(
    Session session, {
    String? phone,
    String? preferredMode,
  }) async {
    final authUserId = AuthGuard.requireAuthUserId(session);
    final normalizedPhone = _normalizeOptional(phone);
    final normalizedMode = _validatePreferredMode(preferredMode);

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      throw GreenLinkException(
        message: 'User profile already exists for this account.',
        code: ErrorCode.conflict,
      );
    }

    final now = DateTime.now().toUtc();
    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        phone: normalizedPhone,
        preferredMode: normalizedMode,
        isActive: true,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Fetches the authenticated user's [UserProfile].
  static Future<UserProfile> getMyProfile(Session session) async {
    return AuthGuard.requireActiveUserProfile(session);
  }

  /// Updates the authenticated user's [UserProfile].
  static Future<UserProfile> updateMyProfile(
    Session session, {
    String? phone,
    String? preferredMode,
  }) async {
    final profile = await AuthGuard.requireActiveUserProfile(session);
    final normalizedPhone = phone == null
        ? profile.phone
        : _normalizeOptional(phone);
    final normalizedMode = preferredMode == null
        ? profile.preferredMode
        : _validatePreferredMode(preferredMode);

    return UserProfile.db.updateRow(
      session,
      profile.copyWith(
        phone: normalizedPhone,
        preferredMode: normalizedMode,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  static String? _normalizeOptional(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String? _validatePreferredMode(String? mode) {
    final normalized = _normalizeOptional(mode);
    if (normalized == null) return null;
    if (!_allowedPreferredModes.contains(normalized)) {
      throw GreenLinkException(
        message:
            'Invalid preferredMode. Allowed values: individual, organisation.',
        code: ErrorCode.validationError,
      );
    }
    return normalized;
  }
}
