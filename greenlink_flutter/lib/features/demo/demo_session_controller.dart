import 'package:flutter/foundation.dart';

import 'data/demo_personas_data.dart';
import 'models/demo_persona.dart';

/// Manages Demo Mode state independently of Serverpod authentication.
///
/// Allows jury members and evaluators to explore GreenLink across all
/// stakeholder perspectives without registering or logging in.
class DemoSessionController extends ChangeNotifier {
  bool _isDemoActive = false;
  DemoStakeholderPerspective _activePerspective =
      DemoStakeholderPerspective.materialProvider;
  bool _notificationsRead = false;

  bool get isDemoActive => _isDemoActive;

  DemoStakeholderPerspective get activePerspective => _activePerspective;

  DemoOrganisationContext get activeOrganisation =>
      DemoPersonasData.organisationsByPerspective[_activePerspective]!;

  List<DemoNotificationItem> get notifications =>
      DemoPersonasData.defaultNotifications;

  int get unreadCount => _notificationsRead
      ? 0
      : notifications.where((n) => n.isUnread).length;

  /// Activates Demo Mode with a sensible default or specified perspective.
  void enterDemo({
    DemoStakeholderPerspective perspective =
        DemoStakeholderPerspective.materialProvider,
  }) {
    _isDemoActive = true;
    _activePerspective = perspective;
    _notificationsRead = false;
    notifyListeners();
  }

  /// Switches the active stakeholder perspective and updates organisation context.
  void switchPerspective(DemoStakeholderPerspective perspective) {
    if (_activePerspective == perspective && _isDemoActive) return;
    _isDemoActive = true;
    _activePerspective = perspective;
    notifyListeners();
  }

  void markAllNotificationsRead() {
    if (_notificationsRead) return;
    _notificationsRead = true;
    notifyListeners();
  }

  /// Exits Demo Mode and resets to the default state.
  void exitDemo() {
    if (!_isDemoActive) return;
    _isDemoActive = false;
    _activePerspective = DemoStakeholderPerspective.materialProvider;
    _notificationsRead = false;
    notifyListeners();
  }
}

/// Shared application instance for Demo Mode state.
final DemoSessionController demoSessionController = DemoSessionController();

