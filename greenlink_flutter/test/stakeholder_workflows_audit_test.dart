import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/collections/models/collection_models.dart';
import 'package:greenlink/features/collections/services/collections_controller.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/map_explorer/services/map_config.dart';
import 'package:greenlink/features/marketplace/models/marketplace_models.dart';
import 'package:greenlink/features/marketplace/services/marketplace_controller.dart';
import 'package:greenlink/features/notifications/services/notifications_controller.dart';
import 'package:greenlink/features/recovery/models/recovery_models.dart';
import 'package:greenlink/features/recovery/services/recovery_controller.dart';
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

  Future<void> pumpAppAt(
    WidgetTester tester,
    DemoStakeholderPerspective perspective,
    String route,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    demoSessionController.enterDemo(perspective: perspective);
    appRouter.go(route);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Phase 3 Stakeholder Workflow Audit (All 7 Perspectives)', () {
    testWidgets(
        'A. Material Provider: Dashboard quick action -> Collections -> report material',
        (tester) async {
      await pumpAppAt(
        tester,
        DemoStakeholderPerspective.materialProvider,
        AppRoutes.dashboard,
      );

      final listMatBtn = find.text('List Material');
      await tester.ensureVisible(listMatBtn);
      await tester.tap(listMatBtn);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('col_report_material_button')), findsOneWidget);
      await tester.tap(find.byKey(const Key('col_report_material_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('col_report_title')),
        'Audit Retired Routers',
      );
      await tester.enterText(
        find.byKey(const Key('col_report_desc')),
        'Decommissioned campus core routers',
      );
      await tester.enterText(find.byKey(const Key('col_report_qty')), '180');
      await tester.enterText(
        find.byKey(const Key('col_report_address')),
        'Electronic City, Bengaluru',
      );
      await tester.tap(find.byKey(const Key('col_report_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Audit Retired Routers'), findsWidgets);
    });

    test(
        'B–E. Collection Partner -> Segregation -> Repair/Refurb -> Recycler -> Marketplace lifecycle',
        () {
      final orgs = <DemoStakeholderPerspective, DemoOrganisationContext>{};
      for (final p in DemoStakeholderPerspective.values) {
        demoSessionController.enterDemo(perspective: p);
        orgs[p] = demoSessionController.activeOrganisation;
      }

      final providerOrg = orgs[DemoStakeholderPerspective.materialProvider]!;
      final collectorOrg = orgs[DemoStakeholderPerspective.collectionPartner]!;
      final segOrg = orgs[DemoStakeholderPerspective.segregationOrganisation]!;
      final repairOrg =
          orgs[DemoStakeholderPerspective.repairRefurbishmentPartner]!;
      final recyclerOrg = orgs[DemoStakeholderPerspective.recycler]!;
      final buyerOrg = orgs[DemoStakeholderPerspective.manufacturerBuyer]!;
      final adminOrg = orgs[DemoStakeholderPerspective.platformAdmin]!;

      // Capability guard checks
      expect(collectionsController.canReportMaterial(providerOrg), isTrue);
      expect(collectionsController.canReportMaterial(buyerOrg), isFalse);
      expect(collectionsController.canOperateCollection(collectorOrg), isTrue);
      expect(collectionsController.canReceiveAtFacility(segOrg), isTrue);
      expect(recoveryController.canInspectOrSegregate(segOrg), isTrue);
      expect(
        recoveryController.canProcessPath(repairOrg, RecoveryPath.refurbishment),
        isTrue,
      );
      expect(
        recoveryController.canProcessPath(buyerOrg, RecoveryPath.recycling),
        isFalse,
      );
      expect(marketplaceController.canCreateListings(recyclerOrg), isTrue);
      expect(marketplaceController.canSendEnquiries(buyerOrg), isTrue);
      expect(collectionsController.canOperateCollection(collectorOrg), isTrue);

      // B. Collection Partner transitions
      final beforeCount = collectionsController.requests.length;
      collectionsController.createRequest(
        materialTitle: 'Audit E-Waste Lot',
        materialCategory: 'E-Waste',
        description: 'Mixed servers',
        estimatedQuantity: 250,
        unit: 'kg',
        sourceOrg: providerOrg,
        pickupAddress: 'Bengaluru',
        contactInfo: '+91 98000 00000',
        preferredPickupDate: DateTime.now().add(const Duration(days: 1)),
      );
      expect(collectionsController.requests.length, beforeCount + 1);
      final reqId = collectionsController.requests.first.id;

      collectionsController.acceptRequestByOrg(
        requestId: reqId,
        org: collectorOrg,
        targetFacilityName: 'Meridian Sorting Hub',
      );
      final staff = collectionsController.staffForOrg(collectorOrg.id);
      collectionsController.assignInternalCollector(
        requestId: reqId,
        actingOrg: collectorOrg,
        collector: staff.first,
        assignedByMemberName: 'Operations Lead',
      );
      collectionsController.scheduleCollection(
        requestId: reqId,
        actingOrg: collectorOrg,
        pickupDate: DateTime.now().add(const Duration(days: 2)),
        timeSlot: '10:00 AM – 12:00 PM',
      );
      collectionsController.markCollected(
        requestId: reqId,
        actualQuantity: 242,
        actorOrgName: collectorOrg.name,
      );
      final batchId = recoveryController.receiveFromCollection(
        collectionId: reqId,
        originalMaterial: 'Audit E-Waste Lot',
        sourceOrganisation: providerOrg.name,
        collectionPartner: collectorOrg.name,
        receivingFacility: 'Meridian Sorting Hub',
        processingOrganisation: segOrg.name,
        receivedQuantity: 242,
        unit: 'kg',
      );
      collectionsController.markReceivedAtFacility(
        requestId: reqId,
        actorOrgName: segOrg.name,
        linkedBatchId: batchId,
      );
      expect(
        collectionsController.requests
            .firstWhere((r) => r.id == reqId)
            .status,
        CollectionStatus.receivedAtFacility,
      );

      // C. Segregation inspects, routes, and records multiple outputs
      recoveryController.recordInspectionAndPath(
        batchId: batchId,
        inspectorName: 'Meera K',
        conditionSummary: '60% recoverable copper & PCB, 30% chassis, 10% loss',
        contaminationPercent: 5.0,
        selectedPath: RecoveryPath.recycling,
        operatorOrgName: segOrg.name,
      );
      recoveryController.addRecoveredOutput(
        batchId: batchId,
        output: const RecoveredMaterialOutput(
          id: 'OUT-AUD-1',
          materialName: 'Recovered Copper Wire Audit',
          category: MaterialCategory.nonFerrousMetals,
          quantity: 110,
          unit: 'kg',
          grade: 'Grade A',
          purityPercent: 98.5,
          indicativePricePerUnitInr: 710,
        ),
        additionalLoss: 15,
      );
      recoveryController.addRecoveredOutput(
        batchId: batchId,
        output: const RecoveredMaterialOutput(
          id: 'OUT-AUD-2',
          materialName: 'Recovered Aluminium Chassis Audit',
          category: MaterialCategory.nonFerrousMetals,
          quantity: 85,
          unit: 'kg',
          grade: 'Grade B',
          indicativePricePerUnitInr: 220,
        ),
      );
      final batch = recoveryController.batches.firstWhere((b) => b.id == batchId);
      expect(batch.outputs.length, 2);

      // E. Recycler publishes recovered output to Marketplace
      final listing = MaterialListing(
        id: 'MAT-AUD-1',
        name: batch.outputs.first.materialName,
        category: batch.outputs.first.category,
        description: 'Audit listing from batch $batchId',
        quantity: batch.outputs.first.quantity,
        unit: batch.outputs.first.unit,
        grade: batch.outputs.first.grade,
        purityPercent: batch.outputs.first.purityPercent,
        processingStatus: ProcessingStatus.refined,
        sourceMaterialInfo: batch.originalMaterial,
        recoveryMethod: 'Recycling',
        sellerOrgId: recyclerOrg.id,
        sellerOrgName: recyclerOrg.name,
        location: const MaterialLocation(
          facilityName: 'TerraCore Hub',
          address: 'GIDC',
          city: 'Ahmedabad',
          state: 'GJ',
          pinCode: '382445',
          latitude: 23.0225,
          longitude: 72.5714,
        ),
        indicativePricePerUnitInr: 710,
        listingDate: DateTime.now(),
        status: ListingStatus.published,
        galleryLabels: const ['Audit'],
        certifications: const ['ISO 14001'],
      );
      recoveryController.linkOutputToMarketplaceListing(
        batchId: batchId,
        outputId: 'OUT-AUD-1',
        listing: listing,
      );
      expect(
        marketplaceController.listings.any((l) => l.id == 'MAT-AUD-1'),
        isTrue,
      );

      // F. Buyer submits enquiry & Seller updates status
      marketplaceController.submitEnquiry(
        BuyerEnquiry(
          id: 'ENQ-AUD-1',
          listingId: 'MAT-AUD-1',
          listingName: listing.name,
          sellerOrgName: recyclerOrg.name,
          buyerOrgName: buyerOrg.name,
          contactInfo: 'arjun.v@kinetixindustrial.in',
          requestedQuantity: 50,
          unit: 'kg',
          indicativePricePerUnitInr: 710,
          isPurchaseRequest: true,
          message: 'Audit purchase request',
          status: EnquiryStatus.pending,
          createdAt: DateTime.now(),
        ),
      );
      marketplaceController.updateEnquiryStatus(
        'ENQ-AUD-1',
        EnquiryStatus.accepted,
      );
      expect(
        marketplaceController.enquiries
            .firstWhere((e) => e.id == 'ENQ-AUD-1')
            .status,
        EnquiryStatus.accepted,
      );
    });

    testWidgets(
        'G. Platform Administrator: inspects organisations, verification, and admin notifications',
        (tester) async {
      await pumpAppAt(
        tester,
        DemoStakeholderPerspective.platformAdmin,
        AppRoutes.organisations,
      );

      expect(find.text('GreenLink Trust & Compliance'), findsWidgets);
      await tester.tap(find.text('Verification'));
      await tester.pumpAndSettle();
      expect(find.text('Under Review'), findsWidgets);

      appRouter.go(AppRoutes.notifications);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('notif_item_NTF-1010')), findsOneWidget);
      expect(notificationsController.unreadCountFor(
        DemoStakeholderPerspective.platformAdmin,
      ), greaterThan(0));
      expect(tester.takeException(), isNull);
    });
  });
}
