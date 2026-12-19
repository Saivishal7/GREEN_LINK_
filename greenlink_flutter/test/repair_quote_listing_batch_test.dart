import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/marketplace/models/marketplace_models.dart';
import 'package:greenlink/features/marketplace/services/marketplace_controller.dart';
import 'package:greenlink/features/marketplace/widgets/listing_form_dialog.dart';
import 'package:greenlink/features/repairs/models/repair_models.dart';
import 'package:greenlink/features/repairs/services/repairs_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  group('1. Repair Partner Quotation Submission (No Crash)', () {
    testWidgets(
      'Partner submits quotation without crashing, Household sees and accepts it, Partner sees updated status',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        // 1. Household creates a grinder request
        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.household,
        );
        final grinderId = repairsController.createRepairRequest(
          itemCategory: RepairItemCategory.appliances,
          itemName: 'Bosch Mixer Grinder',
          problemNeeded: 'Overheating after 2 minutes',
          serviceAddress: 'Indiranagar, Bengaluru',
          preferredServiceDate: DateTime.now().add(const Duration(days: 1)),
          contactDetails: '+91 98450 11223',
        );

        // 2. Partner accepts and provides quotation via dialog
        demoSessionController.switchPerspective(
          DemoStakeholderPerspective.repairRefurbishmentPartner,
        );
        appRouter.go(AppRoutes.repairs);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(Key('partner_accept_repair_$grinderId')),
        );
        await tester.tap(find.byKey(Key('partner_accept_repair_$grinderId')));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(Key('partner_quote_repair_$grinderId')),
        );
        await tester.tap(find.byKey(Key('partner_quote_repair_$grinderId')));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('partner_quote_dialog')), findsOneWidget);
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('partner_quote_amount_field')),
            matching: find.byType(TextFormField),
          ),
          '1250',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('partner_quote_days_field')),
            matching: find.byType(TextFormField),
          ),
          '3',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('partner_quote_summary_field')),
            matching: find.byType(TextFormField),
          ),
          'Replace armature coil & carbon brushes',
        );

        await tester.tap(find.byKey(const Key('partner_quote_submit_btn')));
        await tester.pumpAndSettle();

        // No crash / exception during or after dialog disposal
        expect(tester.takeException(), isNull);
        final quoted =
            repairsController.requests.firstWhere((r) => r.id == grinderId);
        expect(quoted.status, RepairRequestStatus.quotationProvided);
        expect(quoted.quotation?.amountInr, 1250);
        expect(
          quoted.quotation?.summary,
          'Replace armature coil & carbon brushes',
        );

        // 3. Household sees quotation and accepts it
        demoSessionController.switchPerspective(
          DemoStakeholderPerspective.household,
        );
        await tester.pumpAndSettle();

        expect(find.text('Repair Quotation: ₹1250'), findsOneWidget);
        await tester.ensureVisible(
          find.byKey(Key('repair_accept_quote_$grinderId')),
        );
        await tester.tap(find.byKey(Key('repair_accept_quote_$grinderId')));
        await tester.pumpAndSettle();

        // 4. Partner sees updated status
        demoSessionController.switchPerspective(
          DemoStakeholderPerspective.repairRefurbishmentPartner,
        );
        await tester.pumpAndSettle();

        final approved =
            repairsController.requests.firstWhere((r) => r.id == grinderId);
        expect(approved.status, RepairRequestStatus.approvedByCustomer);
        expect(approved.quotation?.accepted, isTrue);
      },
    );
  });

  group('2 & 3. Simplified Material Listing Form & Unique Batch ID', () {
    testWidgets(
      'Listing succeeds with only Material Type, Quantity, and Price; validates invalid inputs; generates & preserves Batch ID',
      (tester) async {
        MaterialListing? created;
        final org = demoSessionController.activeOrganisation;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () async {
                    created = await ListingFormDialog.show(
                      context,
                      activeOrg: org,
                    );
                  },
                  child: const Text('Open Form'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Form'));
        await tester.pumpAndSettle();

        // Empty quantity & price rejected
        await tester.ensureVisible(
          find.byKey(const Key('listing_publish_button')),
        );
        await tester.tap(find.byKey(const Key('listing_publish_button')));
        await tester.pumpAndSettle();
        expect(created, isNull);
        expect(find.text('Quantity is required'), findsOneWidget);
        expect(find.text('Price is required'), findsOneWidget);

        // Invalid quantity (0) and negative price (-10) rejected
        await tester.enterText(
          find.byKey(const Key('listing_qty_field')),
          '0',
        );
        await tester.enterText(
          find.byKey(const Key('listing_price_field')),
          '-10',
        );
        await tester.ensureVisible(
          find.byKey(const Key('listing_publish_button')),
        );
        await tester.tap(find.byKey(const Key('listing_publish_button')));
        await tester.pumpAndSettle();
        expect(created, isNull);
        expect(find.text('Enter a positive number'), findsOneWidget);
        expect(find.text('Enter a valid non-negative price'), findsOneWidget);

        // Enter valid Quantity and Price (leaving all optional fields empty, including city)
        await tester.enterText(
          find.byKey(const Key('listing_qty_field')),
          '45',
        );
        await tester.enterText(
          find.byKey(const Key('listing_price_field')),
          '0',
        );
        await tester.enterText(
          find.byKey(const Key('listing_city_field')),
          '',
        );

        await tester.ensureVisible(
          find.byKey(const Key('listing_publish_button')),
        );
        await tester.tap(find.byKey(const Key('listing_publish_button')));
        await tester.pumpAndSettle();

        expect(created, isNotNull);
        expect(created!.quantity, 45);
        expect(created!.indicativePricePerUnitInr, 0);
        expect(
          RegExp(r'^GL-BATCH-\d{4}-\d{6}$').hasMatch(created!.batchId),
          isTrue,
        );

        // Add first listing and create a second -> different batch IDs
        marketplaceController.addListing(created!);
        final secondBatchId = marketplaceController.generateBatchId();
        expect(secondBatchId, isNot(equals(created!.batchId)));

        // Editing preserves original batch ID
        MaterialListing? edited;
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () async {
                    edited = await ListingFormDialog.show(
                      context,
                      activeOrg: org,
                      existing: created,
                    );
                  },
                  child: const Text('Edit Form'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Edit Form'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('listing_qty_field')),
          '60',
        );
        await tester.ensureVisible(
          find.byKey(const Key('listing_publish_button')),
        );
        await tester.tap(find.byKey(const Key('listing_publish_button')));
        await tester.pumpAndSettle();

        expect(edited, isNotNull);
        expect(edited!.quantity, 60);
        expect(edited!.batchId, created!.batchId);
      },
    );

    testWidgets(
      'Batch ID appears in MaterialDetailPage after listing creation',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.materialProvider,
        );

        final listing = MaterialListing(
          id: 'MAT-BATCH-TEST',
          batchId: '',
          name: 'Copper Busbar Lot',
          category: MaterialCategory.nonFerrousMetals,
          description: '',
          quantity: 120,
          unit: 'kg',
          grade: 'Standard',
          processingStatus: ProcessingStatus.sorted,
          sourceMaterialInfo: 'Direct Supply',
          recoveryMethod: 'Sorted Lot',
          sellerOrgId: demoSessionController.activeOrganisation.id,
          sellerOrgName: demoSessionController.activeOrganisation.name,
          location: const MaterialLocation(
            facilityName: 'Hub',
            address: 'Bengaluru',
            city: 'Bengaluru',
            state: 'KA',
            pinCode: '560001',
            latitude: 12.97,
            longitude: 77.59,
          ),
          indicativePricePerUnitInr: 450,
          listingDate: DateTime.now(),
          status: ListingStatus.published,
          galleryLabels: const ['Lot'],
          certifications: const ['Demo'],
        );
        marketplaceController.addListing(listing);
        final saved = marketplaceController.findById('MAT-BATCH-TEST')!;
        expect(
          RegExp(r'^GL-BATCH-\d{4}-\d{6}$').hasMatch(saved.batchId),
          isTrue,
        );

        appRouter.go('/marketplace/MAT-BATCH-TEST');
        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('detail_batch_id')), findsOneWidget);
        expect(find.text(saved.batchId), findsOneWidget);
      },
    );
  });
}

