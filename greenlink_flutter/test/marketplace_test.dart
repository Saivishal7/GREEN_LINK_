import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    demoSessionController.enterDemo(
      perspective: DemoStakeholderPerspective.manufacturerBuyer,
    );
  });

  Future<void> pumpMarketplace(
    WidgetTester tester,
    Size size, {
    String route = AppRoutes.marketplace,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(AppRoutes.landing);
    appRouter.go(route);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Material Marketplace tests', () {
    testWidgets('displays 11 sample listings, supports search & detail navigation',
        (tester) async {
      await pumpMarketplace(tester, const Size(1440, 900));

      expect(find.text('Recovered Material Marketplace'), findsOneWidget);
      expect(
        find.text('SHOWING 11 RECOVERED MATERIAL LOTS (SIMULATED)'),
        findsOneWidget,
      );
      expect(
        find.text('Recovered Electrolytic Copper Cathode & Busbar'),
        findsOneWidget,
      );

      // Search for glass
      await tester.enterText(
        find.byKey(const Key('marketplace_search_field')),
        'Glass',
      );
      await tester.pumpAndSettle();
      expect(
        find.text('SHOWING 1 RECOVERED MATERIAL LOTS (SIMULATED)'),
        findsOneWidget,
      );
      expect(
        find.text('Clear Industrial Soda-Lime Glass Cullet'),
        findsOneWidget,
      );

      // Navigate to Material Detail Page
      final glassCard = find.text('Clear Industrial Soda-Lime Glass Cullet');
      await tester.ensureVisible(glassCard);
      await tester.tap(glassCard);
      await tester.pumpAndSettle();

      expect(find.text('QUALITY, PROVENANCE & CERTIFICATIONS'), findsOneWidget);
      expect(find.text('Meridian Sorting & Assay Hub'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'buyer persona can submit purchase request and save listing',
        (tester) async {
      await pumpMarketplace(
        tester,
        const Size(1440, 900),
        route: '/marketplace/MAT-102',
      );

      // Save listing
      final saveBtn = find.byKey(const Key('detail_save_listing_button'));
      await tester.ensureVisible(saveBtn);
      await tester.tap(saveBtn);
      await tester.pumpAndSettle();
      expect(find.text('Saved'), findsOneWidget);

      // Submit Purchase Request
      final purchaseBtn = find.byKey(const Key('detail_request_purchase_button'));
      await tester.ensureVisible(purchaseBtn);
      await tester.tap(purchaseBtn);
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('enquiry_message_field')),
          matching: find.byType(TextFormField),
        ),
        'Requesting 2,000 kg trial shipment to Coimbatore.',
      );
      final submitBtn = find.byKey(const Key('enquiry_submit_button'));
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      // Verify enquiry appears in Enquiries & Requests tab
      final backBtn = find.text('Back to Marketplace');
      await tester.ensureVisible(backBtn);
      await tester.tap(backBtn);
      await tester.pumpAndSettle();
      final enquiriesTab = find.textContaining('Enquiries & Requests');
      await tester.ensureVisible(enquiriesTab);
      await tester.tap(enquiriesTab);
      await tester.pumpAndSettle();

      expect(
        find.text('"Requesting 2,000 kg trial shipment to Coimbatore."'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'capability-aware access: recycler can create draft & publish listing',
        (tester) async {
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.recycler,
      );
      await pumpMarketplace(tester, const Size(1440, 900));

      expect(
        find.byKey(const Key('marketplace_create_listing_button')),
        findsOneWidget,
      );
      expect(find.text('Manage Listings'), findsOneWidget);

      await tester.tap(find.byKey(const Key('marketplace_create_listing_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_name_field')),
          matching: find.byType(TextFormField),
        ),
        'Recovered Brass Terminal Scrap',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_desc_field')),
          matching: find.byType(TextFormField),
        ),
        'Sorted brass pins from server connectors.',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_qty_field')),
          matching: find.byType(TextFormField),
        ),
        '650',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_grade_field')),
          matching: find.byType(TextFormField),
        ),
        'Honey Brass',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_price_field')),
          matching: find.byType(TextFormField),
        ),
        '480',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_source_field')),
          matching: find.byType(TextFormField),
        ),
        'Data centre connectors',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('listing_method_field')),
          matching: find.byType(TextFormField),
        ),
        'Mechanical separation',
      );

      final publishBtn = find.byKey(const Key('listing_publish_button'));
      await tester.ensureVisible(publishBtn);
      await tester.tap(publishBtn);
      await tester.pumpAndSettle();

      expect(find.text('Recovered Brass Terminal Scrap'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on tablet (800x1024)',
        (tester) async {
      await pumpMarketplace(tester, const Size(800, 1024));
      expect(find.text('Recovered Material Marketplace'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on mobile (390x844)',
        (tester) async {
      await pumpMarketplace(tester, const Size(390, 844));
      expect(find.text('Recovered Material Marketplace'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
