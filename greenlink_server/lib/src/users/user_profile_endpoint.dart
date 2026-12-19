import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'user_profile_service.dart';

/// Endpoint for managing the authenticated user's GreenLink profile.
class UserProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates the caller's [UserProfile] linked to their Serverpod auth user.
  Future<UserProfile> createProfile(
    Session session, {
    String? phone,
    String? preferredMode,
  }) {
    return UserProfileService.createProfile(
      session,
      phone: phone,
      preferredMode: preferredMode,
    );
  }

  /// Returns the caller's [UserProfile].
  Future<UserProfile> getMyProfile(Session session) {
    return UserProfileService.getMyProfile(session);
  }

  /// Updates the caller's [UserProfile] contact/UI preference fields.
  Future<UserProfile> updateMyProfile(
    Session session, {
    String? phone,
    String? preferredMode,
  }) {
    return UserProfileService.updateMyProfile(
      session,
      phone: phone,
      preferredMode: preferredMode,
    );
  }
}
