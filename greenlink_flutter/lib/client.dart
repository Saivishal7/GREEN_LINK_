import 'dart:async';

import 'package:greenlink_client/greenlink_client.dart';

import 'core/network/serverpod_client_manager.dart';

/// Shared Serverpod client managed by [serverpodClientManager].
Client get client => serverpodClientManager.client;

/// Initializes the singleton Serverpod client, preserving
/// [FlutterConnectivityMonitor] and [FlutterAuthSessionManager].
Future<void> initializeClient() => serverpodClientManager.initialize();
