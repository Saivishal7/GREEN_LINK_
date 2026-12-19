import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/collections/models/collection_operations_models.dart';
import 'package:greenlink/features/collections/services/collections_controller.dart';
import 'package:greenlink/features/demo/data/demo_personas_data.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/repairs/models/repair_models.dart';
import 'package:greenlink/features/repairs/services/repairs_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';
import 'package:greenlink/shared/widgets/gl_image_picker_field.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  group('Part 1: Household Repair Service Request', () {
    testWidgets(
      'Household can submit repair request from Household Home and track/accept quote',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.household,
        );
        appRouter.go(AppRoutes.dashboard);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('household_repair_cta')), findsOneWidget);
        await tester.ensureVisible(find.byKey(const Key('household_repair_cta')));
        await tester.tap(find.byKey(const Key('household_repair_cta')));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('repair_request_dialog')), findsOneWidget);

        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('repair_item_name_field')),
            matching: find.byType(TextFormField),
          ),
          'Ceiling Fan Motor',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('repair_problem_field')),
            matching: find.byType(TextFormField),
          ),
          'Capacitor humming and slow rotation',
        );

        await tester.ensureVisible(find.byKey(const Key('repair_submit_btn')));
        await tester.tap(find.byKey(const Key('repair_submit_btn')));
        await tester.pumpAndSettle();

        expect(
          repairsController.requests.first.itemName,
          'Ceiling Fan Motor',
        );
        expect(
          repairsController.requests.first.status,
          RepairRequestStatus.submitted,
        );

        // Navigate to /repairs and accept quotation on REP-301
        await tester.ensureVisible(
          find.byKey(const Key('household_view_repairs_btn')),
        );
        await tester.tap(find.byKey(const Key('household_view_repairs_btn')));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('household_repairs_page')), findsOneWidget);
        await tester.ensureVisible(
          find.byKey(const Key('repair_accept_quote_REP-301')),
        );
        await tester.tap(find.byKey(const Key('repair_accept_quote_REP-301')));
        await tester.pumpAndSettle();

        final rep301 =
            repairsController.requests.firstWhere((r) => r.id == 'REP-301');
        expect(rep301.status, RepairRequestStatus.approvedByCustomer);
        expect(rep301.quotation?.accepted, isTrue);
      },
    );

    testWidgets(
      'Household grinder request is visible to Repair Partner, respects org isolation, and syncs status back to Household',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        // 1. Household submits a Grinder repair request
        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.household,
        );
        final grinderId = repairsController.createRepairRequest(
          itemCategory: RepairItemCategory.appliances,
          itemName: 'Prestige Mixer Grinder',
          problemNeeded: 'Jar coupler worn and motor sparks',
          serviceAddress: 'Indiranagar, Bengaluru',
          preferredServiceDate: DateTime.now().add(const Duration(days: 1)),
          contactDetails: '+91 98450 11223',
        );

        // 2. Switch to Repair/Refurbishment Partner perspective & open /repairs
        demoSessionController.switchPerspective(
          DemoStakeholderPerspective.repairRefurbishmentPartner,
        );
        appRouter.go(AppRoutes.repairs);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('partner_repairs_view')), findsOneWidget);
        // Grinder appears in incoming available requests
        expect(find.text('Prestige Mixer Grinder'), findsOneWidget);
        // REP-298 (assigned to org-other-repair) must NOT appear for org-demo-repair
        expect(find.text('Microwave Convection Oven'), findsNothing);

        // 3. Repair Partner accepts the grinder request
        await tester.ensureVisible(
          find.byKey(Key('partner_accept_repair_$grinderId')),
        );
        await tester.tap(find.byKey(Key('partner_accept_repair_$grinderId')));
        await tester.pumpAndSettle();

        // Another organisation cannot accept an already-assigned request
        const otherOrg = DemoOrganisationContext(
          id: 'org-other-repair',
          name: 'FixForward Appliance Guild',
          city: 'Bengaluru',
          roleSummary: 'Repair',
          capabilities: ['Repair'],
          materials: ['E-Waste'],
          isVerified: true,
          activeFocusSummary: 'Appliances',
        );
        expect(
          repairsController.acceptRequestByPartner(
            requestId: grinderId,
            org: otherOrg,
          ),
          isFalse,
        );

        // 4. Switch back to Household perspective -> sees updated status & partner
        demoSessionController.switchPerspective(
          DemoStakeholderPerspective.household,
        );
        await tester.pumpAndSettle();

        final grinderReq =
            repairsController.requests.firstWhere((r) => r.id == grinderId);
        expect(grinderReq.status, RepairRequestStatus.repairPartnerAssigned);
        expect(grinderReq.assignedRepairOrgName, 'CircuitRestore Labs');
        expect(find.text('Prestige Mixer Grinder'), findsOneWidget);
        expect(find.text('REPAIR PARTNER ASSIGNED'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(Key('repair_card_$grinderId')),
            matching:
                find.text('Assigned Repair Partner: CircuitRestore Labs'),
          ),
          findsOneWidget,
        );
      },
    );
  });

  group('Part 2: Camera & Gallery Image Selection UI', () {
    testWidgets(
      'GlImagePickerField supports camera, gallery, preview, remove, and denied permission',
      (tester) async {
        // Minimal 1x1 transparent PNG bytes
        final samplePng = Uint8List.fromList(const [
          137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0,
          0, 1, 0, 0, 0, 1, 8, 6, 0, 0, 0, 31, 21, 196, 137, 0, 0, 0, 10, 73,
          68, 65, 84, 120, 156, 99, 0, 1, 0, 0, 5, 0, 1, 13, 10, 45, 180, 0,
          0, 0, 0, 73, 69, 78, 68, 174, 66, 96, 130,
        ]);

        GlPickedImage? current;
        var denyCamera = true;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: StatefulBuilder(
                builder: (context, setState) => GlImagePickerField(
                  value: current,
                  onChanged: (img) => setState(() => current = img),
                  pickOverride: (source) async {
                    if (source == ImageSource.camera && denyCamera) {
                      throw PlatformException(
                        code: 'camera_access_denied',
                        message: 'Camera permission denied',
                      );
                    }
                    return GlPickedImage(
                      bytes: samplePng,
                      fileName: source == ImageSource.camera
                          ? 'cam_capture.png'
                          : 'gallery_pick.png',
                      source: source,
                    );
                  },
                ),
              ),
            ),
          ),
        );

        // Denied camera permission handled gracefully
        await tester.tap(find.byKey(const Key('gl_image_camera_btn')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('gl_image_error_text')), findsOneWidget);
        expect(current, isNull);

        // Choose from gallery succeeds and renders preview
        await tester.tap(find.byKey(const Key('gl_image_gallery_btn')));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('gl_image_preview')), findsOneWidget);
        expect(current?.fileName, 'gallery_pick.png');

        // Retake with camera when permitted
        denyCamera = false;
        await tester.tap(find.byKey(const Key('gl_image_retake_btn')));
        await tester.pumpAndSettle();
        expect(current?.fileName, 'cam_capture.png');

        // Remove image
        await tester.tap(find.byKey(const Key('gl_image_remove_btn')));
        await tester.pumpAndSettle();
        expect(current, isNull);
        expect(find.byKey(const Key('gl_image_camera_btn')), findsOneWidget);
      },
    );
  });

  group('Part 3: Collection Partner Redesign, Pricing & Payments', () {
    test('Internal collector assignment, org isolation, scheduling, verified pricing & payments', () {
      final controller = CollectionsController();
      final providerOrg = DemoPersonasData
          .organisationsByPerspective[DemoStakeholderPerspective.materialProvider]!;
      final collectorOrg = DemoPersonasData
          .organisationsByPerspective[DemoStakeholderPerspective.collectionPartner]!;
      const unrelatedOrg = DemoOrganisationContext(
        id: 'org-unrelated-collector',
        name: 'Unrelated Logistics',
        city: 'Chennai',
        roleSummary: 'Collection',
        capabilities: ['Collection'],
        materials: ['Paper'],
        isVerified: true,
        activeFocusSummary: 'Test',
      );

      // Provider reports 10 kg of Paper
      controller.createRequest(
        materialTitle: 'Office Paper Stack',
        materialCategory: 'Paper',
        description: '',
        estimatedQuantity: 10,
        unit: 'kg',
        sourceOrg: providerOrg,
        pickupAddress: 'Bengaluru',
        contactInfo: '+91 90000 11111',
        preferredPickupDate: DateTime.now().add(const Duration(days: 1)),
      );
      final reqId = controller.requests.first.id;

      // Collection org accepts directly (no external partner step)
      expect(
        controller.acceptRequestByOrg(requestId: reqId, org: collectorOrg),
        isTrue,
      );

      // Unrelated organisation CANNOT assign a collector or reschedule
      final unrelatedStaff = controller.staffForOrg(unrelatedOrg.id);
      expect(
        controller.assignInternalCollector(
          requestId: reqId,
          actingOrg: unrelatedOrg,
          collector: unrelatedStaff.first,
          assignedByMemberName: 'Intruder',
        ),
        isFalse,
      );
      expect(
        controller.scheduleCollection(
          requestId: reqId,
          actingOrg: unrelatedOrg,
          pickupDate: DateTime.now().add(const Duration(days: 2)),
          timeSlot: '09:00 AM – 11:00 AM',
        ),
        isFalse,
      );

      // Owning collection org assigns internal staff and schedules + reschedules
      final ownStaff = controller.staffForOrg(collectorOrg.id);
      expect(
        controller.assignInternalCollector(
          requestId: reqId,
          actingOrg: collectorOrg,
          collector: ownStaff.first,
          assignedByMemberName: 'Fleet Manager',
        ),
        isTrue,
      );
      expect(
        controller.internalAssignmentFor(reqId)?.collectorName,
        ownStaff.first.name,
      );

      expect(
        controller.scheduleCollection(
          requestId: reqId,
          actingOrg: collectorOrg,
          pickupDate: DateTime.now().add(const Duration(days: 1)),
          timeSlot: '09:00 AM – 11:00 AM',
        ),
        isTrue,
      );
      expect(controller.scheduleFor(reqId)?.rescheduledCount, 0);

      // Reschedule
      expect(
        controller.scheduleCollection(
          requestId: reqId,
          actingOrg: collectorOrg,
          pickupDate: DateTime.now().add(const Duration(days: 2)),
          timeSlot: '02:00 PM – 04:00 PM',
        ),
        isTrue,
      );
      expect(controller.scheduleFor(reqId)?.rescheduledCount, 1);

      // Verify 8 kg collected (10 kg was estimated) -> Paper @ ₹5/kg = ₹40
      controller.markCollected(
        requestId: reqId,
        actualQuantity: 8,
        actorOrgName: collectorOrg.name,
        discrepancyNote: '2 kg wet carton excluded',
      );
      final txAfterCollect = controller.transactionFor(reqId)!;
      expect(txAfterCollect.verifiedQuantity, 8);
      expect(txAfterCollect.finalPayableAmountInr, 40);
      expect(txAfterCollect.transactionType,
          CollectionTransactionType.collectorPaysProvider);
      expect(txAfterCollect.paymentStatus,
          CollectionPaymentStatus.paymentPending);

      // Completing collection does NOT auto-settle payment
      controller.markCompleted(
        requestId: reqId,
        actorOrgName: collectorOrg.name,
      );
      expect(
        controller.transactionFor(reqId)!.paymentStatus,
        CollectionPaymentStatus.paymentPending,
      );

      // Switch transaction direction (Provider pays collector)
      controller.setTransactionType(
        requestId: reqId,
        type: CollectionTransactionType.providerPaysCollector,
      );
      expect(
        controller.transactionFor(reqId)!.transactionType,
        CollectionTransactionType.providerPaysCollector,
      );

      // Partial payment (₹15 via UPI out of ₹40 -> ₹25 outstanding)
      controller.recordPayment(
        requestId: reqId,
        method: CollectionPaymentMethod.upi,
        amountInr: 15,
        recordedBy: collectorOrg.name,
      );
      final txPartial = controller.transactionFor(reqId)!;
      expect(txPartial.paymentStatus, CollectionPaymentStatus.partiallyPaid);
      expect(txPartial.outstandingBalanceInr, 25);

      // Final settlement
      controller.markPaymentSettled(
        requestId: reqId,
        actorName: collectorOrg.name,
      );
      final txPaid = controller.transactionFor(reqId)!;
      expect(txPaid.paymentStatus, CollectionPaymentStatus.paid);
      expect(txPaid.outstandingBalanceInr, 0);
    });
  });
}

