import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/collections/services/collections_controller.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/household/widgets/quick_report_flow.dart';
import 'package:greenlink/features/map_explorer/services/location_utils.dart';
import 'package:greenlink/features/map_explorer/services/map_config.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';
import 'package:greenlink/theme/app_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    MapConfig.useFallbackPreview = true;
  });

  tearDownAll(() {
    MapConfig.useFallbackPreview = false;
  });

  group('Phase 2 Household Mobile Experience (390x844)', () {
    testWidgets(
        'renders Household Home and submits frictionless report without optional fields',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.household,
      );
      appRouter.go(AppRoutes.dashboard);
      await tester.pumpWidget(const GreenLinkApp());
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('household_home_view')), findsOneWidget);
      expect(find.text('Hello, Ananya'), findsOneWidget);

      final beforeCount = collectionsController.requests.length;

      await tester.tap(find.byKey(const Key('household_report_cta')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('household_quick_report_dialog')),
        findsOneWidget,
      );

      // Verify Paper is in the material dropdown, select Paper & enter quantity without optional fields
      await tester.tap(find.byKey(const Key('hh_material_dropdown')));
      await tester.pumpAndSettle();
      expect(find.text('Paper').last, findsOneWidget);
      await tester.tap(find.text('Paper').last);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('hh_qty_field')), '4');

      final submitBtn = find.byKey(const Key('hh_report_submit_btn'));
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(collectionsController.requests.length, beforeCount + 1);
      expect(find.text('Household Paper (4 kg)'), findsWidgets);
      expect(tester.takeException(), isNull);

      // Also verify /collections Report Material button opens simplified Household dialog
      await tester.tap(find.byKey(const Key('mobile_nav_collections')));
      await tester.pumpAndSettle();
      final colReportBtn = find.byKey(const Key('col_report_material_button'));
      await tester.ensureVisible(colReportBtn);
      await tester.tap(colReportBtn);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('household_quick_report_dialog')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('col_report_desc')), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'transfers current location & manual map pin into submitted CollectionRequest',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.household,
      );

      // 1. Permission granted -> current location transferred
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: QuickReportFlowDialog(
              currentLocationFetcher: () async =>
                  const GeolocationResult.success(
                GeoPoint(
                  latitude: 12.9784,
                  longitude: 77.6408,
                  label: 'Indiranagar',
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('hh_use_current_location_btn')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('hh_location_coords_badge')), findsOneWidget);

      // Open map picker, adjust pin manually, and confirm
      final pickMapBtn = find.byKey(const Key('hh_pick_map_btn'));
      await tester.ensureVisible(pickMapBtn);
      await tester.tap(pickMapBtn);
      await tester.pumpAndSettle();
      final map = find.byKey(const Key('gl_location_fallback_map'));
      await tester.ensureVisible(map);
      await tester.tapAt(tester.getTopLeft(map) + const Offset(40, 40));
      await tester.pumpAndSettle();

      final confirmBtn = find.byKey(const Key('gl_location_confirm_btn'));
      await tester.ensureVisible(confirmBtn);
      await tester.tap(confirmBtn);
      await tester.pumpAndSettle();

      final submitBtn = find.byKey(const Key('hh_report_submit_btn'));
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      final latest = collectionsController.requests.first;
      expect(latest.pickupAddress, contains(','));
      expect(latest.pickupAddress, isNot('Pickup location not specified'));
    });

    testWidgets(
        'handles denied location permission gracefully and still allows submission',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.household,
      );

      final beforeCount = collectionsController.requests.length;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: QuickReportFlowDialog(
              currentLocationFetcher: () async =>
                  const GeolocationResult.failure(
                'Location permission was denied.',
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('hh_use_current_location_btn')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('hh_location_notice')), findsOneWidget);

      final submitBtn = find.byKey(const Key('hh_report_submit_btn'));
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(collectionsController.requests.length, beforeCount + 1);
      expect(tester.takeException(), isNull);
    });
  });
}
