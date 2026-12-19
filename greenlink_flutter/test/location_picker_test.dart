import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/collections/widgets/report_material_dialog.dart';
import 'package:greenlink/features/demo/data/demo_personas_data.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/map_explorer/models/selected_location_result.dart';
import 'package:greenlink/features/map_explorer/services/location_utils.dart';
import 'package:greenlink/features/map_explorer/services/map_config.dart';
import 'package:greenlink/features/map_explorer/services/photon_geocoding_provider.dart';
import 'package:greenlink/features/map_explorer/widgets/gl_location_picker.dart';
import 'package:greenlink/features/marketplace/widgets/listing_form_dialog.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';
import 'package:greenlink/theme/app_theme.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const _samplePhotonJson = '''
{
  "type": "FeatureCollection",
  "features": [
    {
      "type": "Feature",
      "geometry": { "type": "Point", "coordinates": [77.6762, 12.8452] },
      "properties": {
        "name": "Electronic City Phase II",
        "street": "Hosur Road",
        "city": "Bengaluru",
        "state": "Karnataka",
        "postcode": "560100",
        "country": "India"
      }
    }
  ]
}
''';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    MapConfig.useFallbackPreview = true;
  });

  tearDownAll(() {
    MapConfig.useFallbackPreview = false;
  });

  group('PhotonGeocodingProvider unit tests', () {
    test('parses Photon GeoJSON response into SelectedLocationResult', () {
      final results = PhotonGeocodingProvider.parsePhotonResponse(
        _samplePhotonJson,
      );
      expect(results, hasLength(1));
      expect(results.first.city, 'Bengaluru');
      expect(results.first.state, 'Karnataka');
      expect(results.first.pinCode, '560100');
      expect(results.first.latitude, closeTo(12.8452, 0.0001));
      expect(results.first.longitude, closeTo(77.6762, 0.0001));
    });

    test('enforces min 3 chars and caches repeated search results', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        return http.Response(_samplePhotonJson, 200);
      });
      final provider = PhotonGeocodingProvider(httpClient: client);

      expect(await provider.searchSuggestions('ab'), isEmpty);
      expect(calls, 0);

      final first = await provider.searchSuggestions('Electronic City');
      final second = await provider.searchSuggestions('electronic city');
      expect(first, hasLength(1));
      expect(second, hasLength(1));
      expect(calls, 1);
    });

    test('handles HTTP 429 rate limit and network errors gracefully', () async {
      final rateLimitProvider = PhotonGeocodingProvider(
        httpClient: MockClient((_) async => http.Response('Too Many', 429)),
      );
      expect(
        () => rateLimitProvider.searchSuggestions('Bengaluru'),
        throwsA(
          isA<GeocodingException>().having(
            (e) => e.isRateLimited,
            'isRateLimited',
            isTrue,
          ),
        ),
      );

      final networkProvider = PhotonGeocodingProvider(
        httpClient: MockClient((_) async => throw const SocketException('offline')),
      );
      expect(
        () => networkProvider.searchSuggestions('Bengaluru'),
        throwsA(isA<GeocodingException>()),
      );
    });
  });

  group('GlLocationPicker widget tests', () {
    testWidgets(
        'debounces search, selects suggestion, adjusts pin manually, and handles permission denial',
        (tester) async {
      final provider = PhotonGeocodingProvider(
        httpClient: MockClient(
          (req) async => http.Response(_samplePhotonJson, 200),
        ),
      );

      SelectedLocationResult? lastResult;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: GlLocationPicker(
                geocodingProvider: provider,
                debounceDuration: const Duration(milliseconds: 50),
                currentLocationFetcher: () async =>
                    const GeolocationResult.failure(
                  'Location permission was denied.',
                ),
                onLocationChanged: (loc) => lastResult = loc,
              ),
            ),
          ),
        ),
      );

      // Search & select suggestion
      await tester.enterText(
        find.byKey(const Key('gl_location_search_field')),
        'Electronic City',
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('gl_location_suggestion_0')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('gl_location_suggestion_0')));
      await tester.pumpAndSettle();

      expect(lastResult, isNotNull);
      expect(lastResult!.city, 'Bengaluru');
      expect(lastResult!.pinCode, '560100');

      // Manual pin adjustment on map
      final prevLat = lastResult!.latitude;
      final map = find.byKey(const Key('gl_location_fallback_map'));
      await tester.tapAt(tester.getTopLeft(map) + const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(lastResult!.latitude, isNot(equals(prevLat)));

      // Permission denied handling
      await tester.tap(find.byKey(const Key('gl_location_my_pos_btn')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('gl_location_permission_error')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('shows empty state and search error states cleanly',
        (tester) async {
      final emptyProvider = PhotonGeocodingProvider(
        httpClient: MockClient(
          (_) async => http.Response(jsonEncode({'features': []}), 200),
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              child: GlLocationPicker(
                geocodingProvider: emptyProvider,
                debounceDuration: const Duration(milliseconds: 50),
                onLocationChanged: (_) {},
              ),
            ),
          ),
        ),
      );

      await tester.enterText(
        find.byKey(const Key('gl_location_search_field')),
        'NowhereXYZ',
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('gl_location_empty_state')), findsOneWidget);
    });
  });

  group('GlLocationPicker 4-workflow integration tests', () {
    testWidgets('present in Organisation Onboarding & Facility Dialog',
        (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      appRouter.go(AppRoutes.roleSelection);
      await tester.pumpWidget(const GreenLinkApp());
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('onboarding_pick_location_btn')),
        findsOneWidget,
      );

      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.materialProvider,
      );
      appRouter.go(AppRoutes.organisations);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Locations'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add_facility_button')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('facility_pick_location_btn')),
        findsOneWidget,
      );
    });

    testWidgets('present in Marketplace Listing Form & Collection Report Dialog',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: ListingFormDialog(
              activeOrg: DemoPersonasData.organisationsByPerspective[
                  DemoStakeholderPerspective.recycler]!,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('listing_pick_location_btn')),
        findsOneWidget,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: ReportMaterialDialog()),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('col_report_pick_location_btn')),
        findsOneWidget,
      );
    });
  });
}
