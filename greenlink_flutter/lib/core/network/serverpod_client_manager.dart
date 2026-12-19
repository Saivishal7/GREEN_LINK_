import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:greenlink_client/greenlink_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../data/app_error.dart';

/// Connection state of the centralized Serverpod client.
enum BackendConnectionStatus {
  uninitialized,
  connecting,
  connected,
  unavailable,
}

/// Centralizes Serverpod [Client] initialization, lifecycle, and health checks.
///
/// Guarantees a single [Client] instance while preserving
/// [FlutterConnectivityMonitor] and [FlutterAuthSessionManager].
class ServerpodClientManager extends ChangeNotifier {
  Client? _client;
  String? _resolvedServerUrl;
  BackendConnectionStatus _status = BackendConnectionStatus.uninitialized;
  AppError? _lastError;
  Future<void>? _initFuture;

  BackendConnectionStatus get status => _status;
  AppError? get lastError => _lastError;
  String? get serverUrl => _resolvedServerUrl;
  bool get isInitialized => _client != null;

  Client get client {
    final instance = _client;
    if (instance == null) {
      throw StateError(
        'ServerpodClientManager has not been initialized. Call initialize() first.',
      );
    }
    return instance;
  }

  Client? get clientOrNull => _client;

  /// Initializes the singleton [Client] if not already created.
  Future<void> initialize({
    String? customServerUrl,
    bool verifyConnectivity = false,
    bool initializeAuth = true,
  }) async {
    if (_client != null) {
      if (verifyConnectivity) {
        await checkHealth();
      }
      return;
    }

    if (_initFuture != null) {
      return _initFuture;
    }

    _initFuture = _performInitialize(
      customServerUrl: customServerUrl,
      verifyConnectivity: verifyConnectivity,
      initializeAuth: initializeAuth,
    );

    try {
      await _initFuture;
    } finally {
      _initFuture = null;
    }
  }

  Future<void> _performInitialize({
    String? customServerUrl,
    required bool verifyConnectivity,
    required bool initializeAuth,
  }) async {
    _status = BackendConnectionStatus.connecting;
    _lastError = null;
    notifyListeners();

    try {
      final url = customServerUrl ?? await getServerUrl();
      _resolvedServerUrl = url;
      _client = Client(url)
        ..connectivityMonitor = FlutterConnectivityMonitor()
        ..authSessionManager = FlutterAuthSessionManager();

      if (initializeAuth) {
        unawaited(
          _client!.auth.initialize().catchError((Object _) => false),
        );
      }

      if (verifyConnectivity) {
        await checkHealth();
      } else {
        _status = BackendConnectionStatus.connected;
        notifyListeners();
      }
    } catch (e) {
      _status = BackendConnectionStatus.unavailable;
      _lastError = AppError.fromException(e);
      notifyListeners();
    }
  }

  /// Checks live backend reachability using the baseline greeting endpoint.
  /// Returns `false` and records a graceful [AppError] when unavailable.
  Future<bool> checkHealth({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    if (_client == null) {
      await initialize(verifyConnectivity: false);
    }
    final activeClient = _client;
    if (activeClient == null) {
      _status = BackendConnectionStatus.unavailable;
      _lastError ??= AppError.network('Client failed to initialize.');
      notifyListeners();
      return false;
    }

    _status = BackendConnectionStatus.connecting;
    _lastError = null;
    notifyListeners();

    try {
      await activeClient.greeting.hello('greenlink').timeout(timeout);
      _status = BackendConnectionStatus.connected;
      _lastError = null;
      notifyListeners();
      return true;
    } catch (e) {
      _status = BackendConnectionStatus.unavailable;
      _lastError = AppError.fromException(e);
      notifyListeners();
      return false;
    }
  }

  /// Attempts to re-verify connectivity with the Serverpod backend.
  Future<bool> reconnect() => checkHealth();
}

/// Shared application Serverpod client manager.
final ServerpodClientManager serverpodClientManager = ServerpodClientManager();

