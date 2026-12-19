import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/collections/models/collection_models.dart';
import 'package:greenlink/features/collections/services/collections_controller.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/marketplace/services/marketplace_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRoute(
    WidgetTester tester,
    String route,
    Size size,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(AppRoutes.landing);
    appRouter.go(route);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Collection Workflow tests', () {
    testWidgets('Material Provider can report material for collection',
        (tester) async {
      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.materialProvider,
      );
      await pumpRoute(tester, AppRoutes.collections, const Size(1440, 900));

      expect(
        find.text('Material Reporting & Collection Coordination'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('col_report_material_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('col_report_title')),
          matching: find.byType(TextFormField),
        ),
        'Campus Network Core Switches',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('col_report_desc')),
          matching: find.byType(TextFormField),
        ),
        '16 managed L3 switches ready for intake.',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('col_report_qty')),
          matching: find.byType(TextFormField),
        ),
        '180',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('col_report_address')),
          matching: find.byType(TextFormField),
        ),
        'Building 5 Dock, Bengaluru',
      );

      final submitBtn = find.byKey(const Key('col_report_submit'));
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(find.text('Campus Network Core Switches'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'Collection Partner accepts, schedules, marks collected & facility receives',
        (tester) async {
      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.collectionPartner,
      );
      await pumpRoute(tester, AppRoutes.collections, const Size(1440, 900));

      // COL-4083 starts as collectionAssigned for the collection org:
      // assign internal collector + schedule, then confirm collected & receive
      final assignStaffBtn = find.byKey(const Key('col_assign_staff_COL-4083'));
      await tester.ensureVisible(assignStaffBtn);
      await tester.tap(assignStaffBtn);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('col_assign_schedule_confirm')));
      await tester.pumpAndSettle();

      final collectBtn = find.byKey(const Key('col_collect_COL-4083'));
      await tester.ensureVisible(collectBtn);
      await tester.tap(collectBtn);
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('col_verified_qty_field')),
          matching: find.byType(TextFormField),
        ),
        '830',
      );
      await tester.tap(find.byKey(const Key('col_confirm_collected_btn')));
      await tester.pumpAndSettle();

      final receiveBtn = find.byKey(const Key('col_receive_COL-4083'));
      await tester.ensureVisible(receiveBtn);
      await tester.tap(receiveBtn);
      await tester.pumpAndSettle();

      final updated = collectionsController.requests
          .firstWhere((r) => r.id == 'COL-4083');
      expect(updated.status, CollectionStatus.receivedAtFacility);
      expect(updated.linkedRecoveryBatchId, isNotNull);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Collections renders without overflow on tablet and mobile',
        (tester) async {
      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.collectionPartner,
      );
      await pumpRoute(tester, AppRoutes.collections, const Size(800, 1024));
      expect(tester.takeException(), isNull);

      await pumpRoute(tester, AppRoutes.collections, const Size(390, 844));
      expect(tester.takeException(), isNull);
    });
  });

  group('Recovery Workflow & Marketplace Integration tests', () {
    testWidgets(
        'displays multi-output batch REC-101 and publishes output to Marketplace',
        (tester) async {
      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.recycler,
      );
      await pumpRoute(tester, AppRoutes.recovery, const Size(1440, 900));

      expect(
        find.text('Facility Reception, Recovery & Output Traceability'),
        findsOneWidget,
      );
      expect(
        find.text('Recovered Copper Fraction (REC-101)'),
        findsOneWidget,
      );
      expect(
        find.text('Non-Recoverable Epoxy & Dust Residue'),
        findsOneWidget,
      );

      final initialMarketplaceCount = marketplaceController.listings.length;

      final publishBtn = find.byKey(const Key('publish_output_OUT-101-A'));
      await tester.ensureVisible(publishBtn);
      await tester.tap(publishBtn);
      await tester.pumpAndSettle();

      final confirmPublish = find.byKey(const Key('listing_publish_button'));
      await tester.ensureVisible(confirmPublish);
      await tester.tap(confirmPublish);
      await tester.pumpAndSettle();

      expect(
        marketplaceController.listings.length,
        initialMarketplaceCount + 1,
      );
      expect(find.byKey(const Key('publish_output_OUT-101-A')), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Segregation Org can inspect batch and select recovery path',
        (tester) async {
      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.segregationOrganisation,
      );
      await pumpRoute(tester, AppRoutes.recovery, const Size(1440, 900));

      final inspectBtn = find.byKey(const Key('rec_inspect_REC-105'));
      await tester.ensureVisible(inspectBtn);
      await tester.tap(inspectBtn);
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('rec_inspect_condition')),
          matching: find.byType(TextFormField),
        ),
        'Clean glass cullet & aluminium extrusions.',
      );
      await tester.tap(find.byKey(const Key('rec_inspect_submit')));
      await tester.pumpAndSettle();

      expect(
        find.text('Dismantling & Material Separation • Meridian Sorting & Assay Hub'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('Recovery renders without overflow on tablet and mobile',
        (tester) async {
      demoSessionController.enterDemo(
        perspective: DemoStakeholderPerspective.recycler,
      );
      await pumpRoute(tester, AppRoutes.recovery, const Size(800, 1024));
      expect(tester.takeException(), isNull);

      await pumpRoute(tester, AppRoutes.recovery, const Size(390, 844));
      expect(tester.takeException(), isNull);
    });
  });
}

