import 'package:flutter/foundation.dart';

import '../../features/demo/demo_session_controller.dart';
import '../../features/demo/models/demo_persona.dart';

/// Explicit application operating mode.
///
/// Demo Mode and Live Mode are kept strictly separate so mock data is never
/// silently mixed with persistent Serverpod backend data.
enum AppMode {
  demo('Demo Mode'),
  live('Live Mode');

  final String label;
  const AppMode(this.label);
}

/// Central controller governing whether GreenLink operates in Demo Mode
/// (deterministic local mock data) or Live Mode (Serverpod backend).
class AppModeController extends ChangeNotifier {
  final DemoSessionController _demoController;
  AppMode _mode = AppMode.demo;

  AppModeController({DemoSessionController? demoController})
      : _demoController = demoController ?? demoSessionController;

  AppMode get mode => _mode;

  bool get isDemoMode => _mode == AppMode.demo;

  bool get isLiveMode => _mode == AppMode.live;

  /// Explicitly switches to Demo Mode and preserves/activates demo persona state.
  void switchToDemo({
    DemoStakeholderPerspective? perspective,
  }) {
    final targetPerspective = perspective ?? _demoController.activePerspective;
    _mode = AppMode.demo;
    _demoController.enterDemo(perspective: targetPerspective);
    notifyListeners();
  }

  /// Explicitly switches to Live Mode and clears active Demo Mode state
  /// so demonstration data never leaks into live workflows.
  void switchToLive() {
    if (_mode == AppMode.live) return;
    _mode = AppMode.live;
    _demoController.exitDemo();
    notifyListeners();
  }
}

/// Shared application mode controller instance.
final AppModeController appModeController = AppModeController();

