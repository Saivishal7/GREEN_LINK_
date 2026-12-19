import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/map_explorer/services/location_utils.dart';
import 'package:greenlink/features/map_explorer/services/map_config.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    MapConfig.useFallbackPreview = true;
  });

  tearDownAll(() {
    MapConfig.useFallbackPreview = false;
  });

  setUp(() {
    demoSessionController.enterDemo(
      perspective: DemoStakeholderPerspective.manufacturerBuyer,
    );
  });

  Future<void> pumpMap(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(AppRoutes.landing);
    appRouter.go(AppRoutes.mapExplorer);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Map Explorer tests', () {
    test('LocationUtils calculates accurate Haversine distance & formats units',
        () {
      // Bengaluru (12.9716, 77.5946) to Chennai (13.0827, 80.2707) ~ 290 km
      final km = LocationUtils.haversineDistanceKm(
        12.9716,
        77.5946,
        13.0827,
        80.2707,
      );
      expect(km, inInclusiveRange(285.0, 295.0));
      expect(LocationUtils.formatDistanceKm(0.45), '450 m');
      expect(LocationUtils.formatDistanceKm(4.26), '4.3 km');
      expect(LocationUtils.formatDistanceKm(km), '290 km');
      expect(
        MapConfig.openFreeMapStyleUrl,
        'https://tiles.openfreemap.org/styles/positron',
      );
    });

    testWidgets(
        'renders map surface, selects markers, picks coordinates, and toggles list view',
        (tester) async {
      await pumpMap(tester, const Size(1440, 900));

      expect(
        find.text('Partner, Facility & Material Discovery'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('map_fallback_canvas')), findsOneWidget);
      expect(find.byKey(const Key('map_detail_panel')), findsOneWidget);
      expect(find.byKey(const Key('map_fit_markers_btn')), findsOneWidget);

      // Tap empty map area to pick coordinates and show Straight-Line Distance
      final mapCanvas = find.byKey(const Key('map_fallback_canvas'));
      await tester.ensureVisible(mapCanvas);
      await tester.tapAt(tester.getTopLeft(mapCanvas) + const Offset(24, 24));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('map_picked_point_bar')), findsOneWidget);
      expect(find.text('Straight-Line Distance'), findsOneWidget);

      // Select a facility marker
      final facMarker = find.byKey(const Key('map_marker_MAP-FAC-3'));
      await tester.ensureVisible(facMarker);
      await tester.tap(facMarker);
      await tester.pumpAndSettle();

      expect(find.text('Meridian Sorting & Assay Hub'), findsWidgets);

      // Toggle to List View
      final listToggle = find.byKey(const Key('list_view_toggle'));
      await tester.ensureVisible(listToggle);
      await tester.tap(listToggle);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('map_fallback_canvas')), findsNothing);
      expect(
        find.byKey(const Key('map_list_item_MAP-FAC-3')),
        findsOneWidget,
      );

      // Search by city / PIN
      await tester.enterText(
        find.byKey(const Key('map_search_field')),
        '382445',
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('map_list_item_MAP-FAC-5')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('map_list_item_MAP-FAC-3')),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('navigates to Marketplace listing from material marker',
        (tester) async {
      await pumpMap(tester, const Size(1440, 900));

      await tester.tap(find.byKey(const Key('list_view_toggle')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('map_search_field')),
        'Copper Cathode',
      );
      await tester.pumpAndSettle();

      final listItem = find.byKey(const Key('map_list_item_MAP-MAT-101'));
      await tester.ensureVisible(listItem);
      await tester.tap(listItem);
      await tester.pumpAndSettle();

      final openListing = find.byKey(const Key('map_open_listing_button'));
      await tester.ensureVisible(openListing);
      await tester.tap(openListing);
      await tester.pumpAndSettle();

      expect(
        find.text('QUALITY, PROVENANCE & CERTIFICATIONS'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on tablet (800x1024)',
        (tester) async {
      await pumpMap(tester, const Size(800, 1024));
      expect(find.byKey(const Key('map_fallback_canvas')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on mobile (390x844)',
        (tester) async {
      await pumpMap(tester, const Size(390, 844));
      expect(find.byKey(const Key('map_fallback_canvas')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

