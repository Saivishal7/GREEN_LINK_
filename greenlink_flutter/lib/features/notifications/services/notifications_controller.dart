import 'package:flutter/foundation.dart';

import '../../demo/models/demo_persona.dart';
import '../data/notifications_demo_data.dart';
import '../models/notification_models.dart';

/// Manages deterministic Demo Mode notifications with per-perspective filtering,
/// read/unread toggling, deletion, and bulk actions.
class NotificationsController extends ChangeNotifier {
  final List<AppNotificationItem> _items =
      List<AppNotificationItem>.of(NotificationsDemoData.initialNotifications);

  List<AppNotificationItem> notificationsFor(
    DemoStakeholderPerspective perspective,
  ) {
    return _items.where((item) => item.appliesTo(perspective)).toList();
  }

  int unreadCountFor(DemoStakeholderPerspective perspective) {
    return _items
        .where((item) => item.appliesTo(perspective) && item.isUnread)
        .length;
  }

  AppNotificationItem? findById(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  void markAsRead(String id) {
    final idx = _items.indexWhere((n) => n.id == id);
    if (idx == -1 || !_items[idx].isUnread) return;
    _items[idx] = _items[idx].copyWith(isUnread: false);
    notifyListeners();
  }

  void toggleRead(String id) {
    final idx = _items.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    _items[idx] = _items[idx].copyWith(isUnread: !_items[idx].isUnread);
    notifyListeners();
  }

  void markAllAsRead(DemoStakeholderPerspective perspective) {
    var changed = false;
    for (var i = 0; i < _items.length; i++) {
      if (_items[i].appliesTo(perspective) && _items[i].isUnread) {
        _items[i] = _items[i].copyWith(isUnread: false);
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  void deleteNotification(String id) {
    final before = _items.length;
    _items.removeWhere((n) => n.id == id);
    if (_items.length != before) notifyListeners();
  }

  void clearAllFor(DemoStakeholderPerspective perspective) {
    final before = _items.length;
    _items.removeWhere((n) => n.appliesTo(perspective));
    if (_items.length != before) notifyListeners();
  }

  void restoreDemoNotifications() {
    _items
      ..clear()
      ..addAll(NotificationsDemoData.initialNotifications);
    notifyListeners();
  }
}

/// Shared application instance for notification state.
final NotificationsController notificationsController = NotificationsController();

