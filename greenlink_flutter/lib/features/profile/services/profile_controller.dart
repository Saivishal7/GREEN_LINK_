import 'package:flutter/foundation.dart';

import '../../demo/models/demo_persona.dart';
import '../data/profile_demo_data.dart';
import '../models/profile_models.dart';

/// Manages Demo Mode personal profile, preferences, and simulated security state.
///
/// Kept separate from Serverpod authentication and organisation-level settings.
class ProfileController extends ChangeNotifier {
  final Map<DemoStakeholderPerspective, UserProfileModel> _profiles =
      Map<DemoStakeholderPerspective, UserProfileModel>.of(
    ProfileDemoData.profilesByPerspective,
  );

  final List<DemoSecuritySession> _sessions =
      List<DemoSecuritySession>.of(ProfileDemoData.defaultSessions);

  String _lastPasswordUpdatedLabel = '18 days ago (Demo)';

  UserProfileModel profileFor(DemoStakeholderPerspective perspective) =>
      _profiles[perspective]!;

  List<DemoSecuritySession> get sessions => List.unmodifiable(_sessions);

  String get lastPasswordUpdatedLabel => _lastPasswordUpdatedLabel;

  void updateProfile(
    DemoStakeholderPerspective perspective, {
    required String fullName,
    required String email,
    required String phone,
    required String designation,
  }) {
    final current = _profiles[perspective]!;
    _profiles[perspective] = current.copyWith(
      fullName: fullName.trim(),
      email: email.trim(),
      phone: phone.trim(),
      designation: designation.trim(),
    );
    notifyListeners();
  }

  void updatePreferences(
    DemoStakeholderPerspective perspective,
    UserProfileModel updated,
  ) {
    _profiles[perspective] = updated;
    notifyListeners();
  }

  void simulatePasswordChange() {
    _lastPasswordUpdatedLabel = 'Just now (Simulated in Demo Mode)';
    notifyListeners();
  }

  void revokeSession(String sessionId) {
    _sessions.removeWhere((s) => s.id == sessionId && !s.isCurrent);
    notifyListeners();
  }
}

/// Shared application instance for profile state.
final ProfileController profileController = ProfileController();

