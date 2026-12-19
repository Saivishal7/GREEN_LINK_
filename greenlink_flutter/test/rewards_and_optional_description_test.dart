import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenlink/shared/widgets/widgets.dart';
import 'package:greenlink/features/collections/services/collections_controller.dart';
import 'package:greenlink/features/collections/widgets/report_material_dialog.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/marketplace/models/marketplace_models.dart';
import 'package:greenlink/features/marketplace/widgets/listing_form_dialog.dart';
import 'package:greenlink/features/recovery/models/recovery_models.dart';
import 'package:greenlink/features/recovery/services/recovery_controller.dart';
import 'package:greenlink/features/rewards/models/rewards_models.dart';
import 'package:greenlink/features/rewards/services/green_points_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  group('Green Points Engine & Separation', () {
    test('Points awarded only for verified collections and recovery, no duplicates', () {
      final controller = GreenPointsController();
      final beforeHousehold =
          controller.availablePoints(GreenWalletScope.household);

      // Unverified report submission is NOT awarded points by design;
      // verified collection awards once and deduplicates on requestId.
      final firstAward = controller.awardCollectionVerified(
        scope: GreenWalletScope.household,
        requestId: 'COL-TEST-1',
        materialTitle: 'Paper Lot',
        materialCategory: 'Paper',
        quantity: 5,
        unit: 'kg',
      );
      expect(firstAward, greaterThan(0));
      expect(
        controller.availablePoints(GreenWalletScope.household),
        beforeHousehold + firstAward,
      );

      // Duplicate verification event for same requestId awards 0.
      final duplicateAward = controller.awardCollectionVerified(
        scope: GreenWalletScope.household,
        requestId: 'COL-TEST-1',
        materialTitle: 'Paper Lot',
        materialCategory: 'Paper',
        quantity: 5,
        unit: 'kg',
      );
      expect(duplicateAward, 0);

      // Paper challenge progress updated
      final paperChallenge = controller
          .challengesFor(GreenWalletScope.household)
          .firstWhere((c) => c.id == 'hh_paper_saver');
      expect(paperChallenge.currentProgress, 10);
      expect(paperChallenge.isCompleted, isTrue);

      // Recovery bonus awards once and deduplicates
      final recAward = controller.awardMaterialRecovered(
        scope: GreenWalletScope.household,
        batchId: 'REC-TEST-1',
        outputName: 'Pulp Fibre',
      );
      expect(recAward, greaterThan(0));
      expect(
        controller.awardMaterialRecovered(
          scope: GreenWalletScope.household,
          batchId: 'REC-TEST-1',
          outputName: 'Pulp Fibre',
        ),
        0,
      );
    });

    test('CollectionsController createRequest awards 0; verified stage awards once', () {
      final initialOrgPoints =
          greenPointsController.availablePoints(GreenWalletScope.organisation);
      final org = demoSessionController.activeOrganisation;

      collectionsController.createRequest(
        materialTitle: 'Unverified Test Lot',
        materialCategory: 'E-waste',
        description: '',
        estimatedQuantity: 10,
        unit: 'kg',
        sourceOrg: org,
        pickupAddress: 'Test Address',
        contactInfo: '+91 90000 00000',
        preferredPickupDate: DateTime.now().add(const Duration(days: 1)),
      );
      // No points for unverified submission
      expect(
        greenPointsController.availablePoints(GreenWalletScope.organisation),
        initialOrgPoints,
      );

      final created = collectionsController.requests.first;
      collectionsController.markReceivedAtFacility(
        requestId: created.id,
        actorOrgName: 'Test Facility',
      );
      final afterVerify =
          greenPointsController.availablePoints(GreenWalletScope.organisation);
      expect(afterVerify, greaterThan(initialOrgPoints));

      // Completing the same collection does not duplicate points
      collectionsController.markCompleted(
        requestId: created.id,
        actorOrgName: 'Test Facility',
      );
      expect(
        greenPointsController.availablePoints(GreenWalletScope.organisation),
        afterVerify,
      );
    });

    test('Household and Organisation wallets are isolated on redemption', () {
      final controller = GreenPointsController();
      final orgBefore =
          controller.availablePoints(GreenWalletScope.organisation);
      final hhBefore = controller.availablePoints(GreenWalletScope.household);

      final giftCard = controller
          .rewardsForScope(GreenWalletScope.household)
          .firstWhere((r) => r.id == 'RWD-101');
      final outcome = controller.redeemReward(
        scope: GreenWalletScope.household,
        reward: giftCard,
      );
      expect(outcome.success, isTrue);
      expect(
        controller.availablePoints(GreenWalletScope.household),
        hhBefore - giftCard.pointsRequired,
      );
      expect(
        controller.availablePoints(GreenWalletScope.organisation),
        orgBefore,
      );

      // Insufficient points check
      final expensive = controller
          .rewardsForScope(GreenWalletScope.household)
          .firstWhere((r) => r.pointsRequired >
              controller.availablePoints(GreenWalletScope.household));
      final failOutcome = controller.redeemReward(
        scope: GreenWalletScope.household,
        reward: expensive,
      );
      expect(failOutcome.success, isFalse);
      expect(failOutcome.pointsNeeded, greaterThan(0));
    });

    test('RecoveryController awards recovery points once', () {
      final before =
          greenPointsController.availablePoints(GreenWalletScope.organisation);
      final batchId = recoveryController.receiveFromCollection(
        collectionId: 'COL-9999',
        originalMaterial: 'Copper Scrap',
        sourceOrganisation: 'Deccan ElectroWorks',
        collectionPartner: 'Metro Logistics',
        receivingFacility: 'Facility A',
        processingOrganisation: 'Recycler A',
        receivedQuantity: 20,
        unit: 'kg',
      );
      recoveryController.addRecoveredOutput(
        batchId: batchId,
        output: const RecoveredMaterialOutput(
          id: 'OUT-TEST',
          materialName: 'Recovered Copper',
          category: MaterialCategory.nonFerrousMetals,
          quantity: 18,
          unit: 'kg',
          grade: 'Grade A',
          indicativePricePerUnitInr: 620,
        ),
      );
      expect(
        greenPointsController.availablePoints(GreenWalletScope.organisation),
        greaterThan(before),
      );
    });
  });

  group('Green Rewards UI & Wallet Navigation', () {
    testWidgets(
      'Household wallet tap navigates to /rewards and supports demo redemption & insufficient points',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.household,
        );
        appRouter.go('/dashboard');

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('household_green_points_tap')), findsOneWidget);
        await tester.ensureVisible(
          find.byKey(const Key('household_green_points_tap')),
        );
        await tester.tap(find.byKey(const Key('household_green_points_tap')));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('green_rewards_page')), findsOneWidget);
        expect(find.text('PERSONAL WALLET'), findsOneWidget);

        // Insufficient points message visible on 550 pts eco kit when balance < 550
        final hhBalance =
            greenPointsController.availablePoints(GreenWalletScope.household);
        if (hhBalance < 550) {
          expect(find.byKey(const Key('reward_need_RWD-104')), findsOneWidget);
        }

        // Redeem an affordable reward (180 pts)
        await tester.ensureVisible(find.byKey(const Key('reward_redeem_btn_RWD-103')));
        await tester.tap(find.byKey(const Key('reward_redeem_btn_RWD-103')));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('reward_redemption_success_dialog')),
          findsOneWidget,
        );
        await tester.tap(find.text('Done'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'Organisation Material Provider dashboard shows clickable Org Green Points wallet',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.materialProvider,
        );
        appRouter.go('/dashboard');

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('org_green_points_card')), findsOneWidget);
        await tester.tap(find.byKey(const Key('org_green_points_card')));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('green_rewards_page')), findsOneWidget);
        expect(find.text('ORGANISATION WALLET'), findsOneWidget);
        expect(find.text('Organisation Impact'), findsOneWidget);
      },
    );
  });

  group('Optional Description Across Material Forms', () {
    testWidgets(
      'ReportMaterialDialog submits with empty description while keeping other validations',
      (tester) async {
        ReportMaterialResult? submitted;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () async {
                    submitted = await ReportMaterialDialog.show(context);
                  },
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        // Try submitting with empty mandatory title -> should fail validation
        await tester.ensureVisible(find.byKey(const Key('col_report_submit')));
        await tester.tap(find.byKey(const Key('col_report_submit')));
        await tester.pumpAndSettle();
        expect(submitted, isNull);
        expect(find.text('Material title is required'), findsOneWidget);

        // Fill mandatory fields, leave description empty
        await tester.enterText(
          find.byKey(const Key('col_report_title')),
          'Retired Lab Routers',
        );
        await tester.enterText(find.byKey(const Key('col_report_qty')), '12');
        await tester.enterText(
          find.byKey(const Key('col_report_address')),
          'Whitefield Campus, Bengaluru',
        );
        await tester.enterText(
          find.byType(GlTextField).last,
          'ops@campus.edu',
        );

        await tester.ensureVisible(find.byKey(const Key('col_report_submit')));
        await tester.tap(find.byKey(const Key('col_report_submit')));
        await tester.pumpAndSettle();

        expect(submitted, isNotNull);
        expect(submitted!.title, 'Retired Lab Routers');
        expect(submitted!.description, '');
      },
    );

    testWidgets(
      'ListingFormDialog submits with empty description while keeping other validations',
      (tester) async {
        MaterialListing? submitted;
        final org = demoSessionController.activeOrganisation;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () async {
                    submitted = await ListingFormDialog.show(
                      context,
                      activeOrg: org,
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        // Submit with empty mandatory fields -> validation error shown
        await tester.ensureVisible(
          find.byKey(const Key('listing_publish_button')),
        );
        await tester.tap(find.byKey(const Key('listing_publish_button')));
        await tester.pumpAndSettle();
        expect(submitted, isNull);
        expect(find.text('Quantity is required'), findsOneWidget);

        // Fill mandatory fields, leave description empty
        await tester.enterText(
          find.byKey(const Key('listing_name_field')),
          'Sorted Copper Coils',
        );
        await tester.enterText(find.byKey(const Key('listing_qty_field')), '50');
        await tester.enterText(find.byKey(const Key('listing_grade_field')), 'Grade A');
        await tester.enterText(find.byKey(const Key('listing_source_field')), 'Transformers');
        await tester.enterText(find.byKey(const Key('listing_method_field')), 'Stripping');
        await tester.enterText(find.byKey(const Key('listing_city_field')), 'Bengaluru');
        await tester.enterText(find.byKey(const Key('listing_price_field')), '620');

        await tester.ensureVisible(
          find.byKey(const Key('listing_publish_button')),
        );
        await tester.tap(find.byKey(const Key('listing_publish_button')));
        await tester.pumpAndSettle();

        expect(submitted, isNotNull);
        expect(submitted!.name, 'Sorted Copper Coils');
        expect(submitted!.description, '');
      },
    );
  });
}
