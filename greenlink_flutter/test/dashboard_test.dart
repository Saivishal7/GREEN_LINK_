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
    demoSessionController.enterDemo();
  });

  Future<void> pumpDashboard(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(AppRoutes.dashboard);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Capability-Aware Operational Dashboard tests', () {
    testWidgets('updates metrics and capability modules across all 7 perspectives',
        (tester) async {
      await pumpDashboard(tester, const Size(1440, 900));

      // 1. Material Provider
      expect(find.text('Listed Materials & Pickup Requests'), findsOneWidget);

      // 2. Collection Partner (Collection + Segregation multi-capability)
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.collectionPartner,
      );
      await tester.pumpAndSettle();
      expect(find.text('Assigned Pickups & Fleet SLA'), findsOneWidget);
      expect(find.text('Incoming Batches & Segregation Queue'), findsOneWidget);

      // 3. Segregation Organisation (Segregation + Dismantling)
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.segregationOrganisation,
      );
      await tester.pumpAndSettle();
      expect(find.text('Incoming Batches & Segregation Queue'), findsOneWidget);
      expect(find.text('Processing Queue & Recovered Lots'), findsOneWidget);

      // 4. Repair / Refurbishment Partner (Repair + Refurbishment + Material Buyer)
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.repairRefurbishmentPartner,
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Diagnostics Queue & Refurbished Inventory'),
        findsOneWidget,
      );
      expect(find.text('Available Lots & Purchase Enquiries'), findsOneWidget);

      // 5. Recycler (Dismantling + Recycling + Material Seller)
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.recycler,
      );
      await tester.pumpAndSettle();
      expect(find.text('Processing Queue & Recovered Lots'), findsOneWidget);
      expect(find.text('Available Lots & Purchase Enquiries'), findsOneWidget);

      // 6. Manufacturer / Material Buyer
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.manufacturerBuyer,
      );
      await tester.pumpAndSettle();
      expect(find.text('Available Lots & Purchase Enquiries'), findsOneWidget);

      // 7. Platform Administrator (Dedicated Admin Material Intelligence)
      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.platformAdmin,
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('admin_overview_page')), findsOneWidget);
      expect(
        find.text('Material Custody, Passport & Risk Monitor'),
        findsOneWidget,
      );

      // No revenue estimator or monetization leaks inside operational dashboard
      expect(find.text('What Could GreenLink Earn?'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('chart period selector and activity filter update view',
        (tester) async {
      await pumpDashboard(tester, const Size(1440, 900));

      final period30 = find.byKey(const Key('chart_period_30D'));
      await tester.ensureVisible(period30);
      await tester.tap(period30);
      await tester.pumpAndSettle();
      expect(find.text('Wk 1'), findsOneWidget);

      final filterCol = find.byKey(const Key('activity_filter_Collection'));
      await tester.ensureVisible(filterCol);
      await tester.tap(filterCol);
      await tester.pumpAndSettle();
      expect(find.text('Pickup Manifest #GL-4082 dispatched'), findsOneWidget);
      expect(find.text('Segregation Batch #SG-119 graded'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('quick action navigates to target module', (tester) async {
      await pumpDashboard(tester, const Size(1440, 900));

      final reqCol = find.text('Request Collection');
      await tester.ensureVisible(reqCol);
      await tester.tap(reqCol);
      await tester.pumpAndSettle();

      expect(
        find.text('Material Reporting & Collection Coordination'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on tablet (800x1024)',
        (tester) async {
      await pumpDashboard(tester, const Size(800, 1024));
      expect(find.text('Listed Materials & Pickup Requests'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on mobile (390x844)',
        (tester) async {
      await pumpDashboard(tester, const Size(390, 844));
      expect(find.text('Listed Materials & Pickup Requests'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

