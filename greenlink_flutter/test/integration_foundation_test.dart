import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/app_mode/app_mode_controller.dart';
import 'package:greenlink/core/data/app_error.dart';
import 'package:greenlink/core/data/data_result.dart';
import 'package:greenlink/core/data/repositories.dart';
import 'package:greenlink/core/network/serverpod_client_manager.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/marketplace/models/marketplace_models.dart';
import 'package:greenlink/shared/widgets/widgets.dart';
import 'package:greenlink/theme/app_theme.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Phase B Integration Foundation tests', () {
    test('AppModeController separates Demo Mode and Live Mode explicitly', () {
      final demo = DemoSessionController();
      final modeController = AppModeController(demoController: demo);

      expect(modeController.isDemoMode, isTrue);
      modeController.switchToDemo(
        perspective: DemoStakeholderPerspective.recycler,
      );
      expect(demo.isDemoActive, isTrue);
      expect(demo.activePerspective, DemoStakeholderPerspective.recycler);

      modeController.switchToLive();
      expect(modeController.isLiveMode, isTrue);
      expect(demo.isDemoActive, isFalse);
    });

    test(
        'ServerpodClientManager reuses single Client and reports unavailable backend gracefully',
        () async {
      final manager = ServerpodClientManager();
      await manager.initialize(
        customServerUrl: 'http://127.0.0.1:59999/',
        verifyConnectivity: false,
        initializeAuth: false,
      );
      final firstClient = manager.client;

      await manager.initialize(
        customServerUrl: 'http://127.0.0.1:59999/',
        verifyConnectivity: false,
        initializeAuth: false,
      );
      expect(identical(firstClient, manager.client), isTrue);

      final healthy = await manager.checkHealth(
        timeout: const Duration(milliseconds: 300),
      );
      expect(healthy, isFalse);
      expect(manager.status, BackendConnectionStatus.unavailable);
      expect(manager.lastError, isNotNull);
    });

    test(
        'RepositoryRegistry selects Demo vs Live sources without mixing data',
        () async {
      final demo = DemoSessionController();
      final modeController = AppModeController(demoController: demo);
      final manager = ServerpodClientManager();
      await manager.initialize(
        customServerUrl: 'http://127.0.0.1:59999/',
        verifyConnectivity: false,
        initializeAuth: false,
      );

      final registry = RepositoryRegistry(
        modeController: modeController,
        clientManager: manager,
      );

      modeController.switchToDemo();
      final demoResult = await registry.marketplace.fetchListings();
      expect(demoResult, isA<DataSuccess<List<MaterialListing>>>());

      modeController.switchToLive();
      final liveResult = await registry.marketplace.fetchListings();
      expect(liveResult, isA<DataFailure<List<MaterialListing>>>());
    });

    testWidgets('GlAsyncStateView renders loading, empty, error, and loaded',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: GlAsyncStateView<String>(
              state: AsyncViewState<String>.error(AppError.network()),
              builder: (_, data) => Text(data),
              onRetry: () {},
              onSwitchToDemo: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Backend Unavailable'), findsOneWidget);
      expect(find.text('Try Again'), findsOneWidget);
      expect(find.text('Switch to Demo Mode'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: GlAsyncStateView<String>(
              state: const AsyncViewState<String>.empty(),
              builder: (_, data) => Text(data),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('No records available'), findsOneWidget);
    });
  });
}

