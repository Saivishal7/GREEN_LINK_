import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/demo/widgets/demo_banner.dart';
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
    demoSessionController.exitDemo();
  });

  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(AppRoutes.landing);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  testWidgets('Landing page renders without overflow on desktop (1440x900)',
      (tester) async {
    await pumpAtSize(tester, const Size(1440, 900));

    expect(find.text('Nothing Goes\nTo Waste.'), findsOneWidget);
    expect(find.text('Enter Workspace'), findsOneWidget);
    expect(find.text('Start Your Journey'), findsWidgets);
    expect(find.text('Explore The Ecosystem'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Landing page renders without overflow on tablet (800x1024)',
      (tester) async {
    await pumpAtSize(tester, const Size(800, 1024));

    expect(find.text('Nothing Goes\nTo Waste.'), findsOneWidget);
    expect(find.byTooltip('Open navigation menu'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Landing page renders without overflow on mobile (390x844) and opens drawer',
      (tester) async {
    await pumpAtSize(tester, const Size(390, 844));

    expect(find.text('Nothing Goes\nTo Waste.'), findsOneWidget);
    final menuButton = find.byTooltip('Open navigation menu');
    expect(menuButton, findsOneWidget);

    await tester.tap(menuButton);
    await tester.pumpAndSettle();

    expect(find.text('Ecosystem'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Demo Mode entry, persona switching, sidebar navigation, and exit on desktop (1440x900)',
      (tester) async {
    await pumpAtSize(tester, const Size(1440, 900));

    // Enter Demo Mode from Landing Page
    await tester.tap(find.text('Enter Workspace'));
    await tester.pumpAndSettle();

    expect(demoSessionController.isDemoActive, isTrue);
    expect(find.text('WORKSPACE'), findsWidgets);
    expect(find.byKey(const Key('mobile_bottom_nav')), findsNothing);
    expect(find.text('Apex Tech Campus Bengaluru'), findsWidgets);
    expect(find.text('Listed Materials & Pickup Requests'), findsOneWidget);
    expect(find.text('Business Model'), findsNothing);

    // Switch perspective to Recycler via DemoBanner dropdown
    await tester.tap(
      find.descendant(
        of: find.byType(DemoBanner),
        matching: find.text('Material Provider'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Recycler').last);
    await tester.pumpAndSettle();

    expect(
      demoSessionController.activePerspective,
      DemoStakeholderPerspective.recycler,
    );
    expect(find.text('TerraCore Metals & Polymers'), findsWidgets);

    // Sidebar navigation across workspace routes
    await tester.tap(find.text('Marketplace').first);
    await tester.pumpAndSettle();
    expect(find.text('Recovered Material Marketplace'), findsOneWidget);

    await tester.tap(find.text('Organisations').first);
    await tester.pumpAndSettle();
    expect(
      find.text('Organisation Identity, Capabilities & Facilities'),
      findsOneWidget,
    );

    // Exit Demo Mode returns to Landing Page
    await tester.tap(find.text('Leave Workspace').first);
    await tester.pumpAndSettle();

    expect(demoSessionController.isDemoActive, isFalse);
    expect(find.text('Nothing Goes\nTo Waste.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Workspace AppShell renders without overflow on tablet (800x1024)',
      (tester) async {
    await pumpAtSize(tester, const Size(800, 1024));

    await tester.tap(find.text('Enter Workspace'));
    await tester.pumpAndSettle();

    expect(find.text('WORKSPACE'), findsWidgets);
    expect(find.byTooltip('Open workspace menu'), findsOneWidget);

    await tester.tap(find.byTooltip('Open workspace menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Map Explorer'));
    await tester.pumpAndSettle();

    expect(
      find.text('Partner, Facility & Material Discovery'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Workspace AppShell renders without overflow on mobile (390x844)',
      (tester) async {
    await pumpAtSize(tester, const Size(390, 844));

    await tester.tap(find.text('Enter Workspace'));
    await tester.pumpAndSettle();

    expect(find.text('WORKSPACE'), findsWidgets);
    expect(find.byTooltip('Open workspace menu'), findsOneWidget);
    expect(find.byKey(const Key('appshell_notifications_btn')), findsOneWidget);
    expect(find.byKey(const Key('mobile_bottom_nav')), findsOneWidget);
    expect(find.byKey(const Key('mobile_nav_home')), findsOneWidget);
    expect(find.byKey(const Key('mobile_nav_collections')), findsOneWidget);
    expect(find.byKey(const Key('mobile_nav_marketplace')), findsOneWidget);
    expect(find.byKey(const Key('mobile_nav_map')), findsOneWidget);
    expect(find.byKey(const Key('mobile_nav_profile')), findsOneWidget);

    await tester.tap(find.byKey(const Key('mobile_nav_marketplace')));
    await tester.pumpAndSettle();
    expect(find.text('Recovered Material Marketplace'), findsOneWidget);

    await tester.tap(find.byKey(const Key('mobile_nav_profile')));
    await tester.pumpAndSettle();
    expect(find.text('User Profile & Preferences'), findsOneWidget);

    await tester.tap(find.byTooltip('Open workspace menu'));
    await tester.pumpAndSettle();
    expect(find.text('STAKEHOLDER VIEW'), findsOneWidget);
    await tester.tap(find.text('Collections').last);
    await tester.pumpAndSettle();

    expect(
      find.text('Material Reporting & Collection Coordination'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
