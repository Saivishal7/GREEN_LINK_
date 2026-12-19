import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/admin/models/admin_models.dart';
import 'package:greenlink/features/admin/services/admin_intelligence_controller.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/marketplace/services/marketplace_controller.dart';
import 'package:greenlink/features/organisations/models/organisation_models.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  group('Admin Material Intelligence Dashboard', () {
    testWidgets(
      'Admin Overview displays metrics and dedicated Admin navigation without operational tabs',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.platformAdmin,
        );
        appRouter.go(AppRoutes.dashboard);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('admin_overview_page')), findsOneWidget);
        expect(
          find.byKey(const Key('admin_metric_total_batches')),
          findsOneWidget,
        );
        expect(find.text('Material Registry'), findsOneWidget);
        expect(find.text('Investigations'), findsOneWidget);
        expect(find.text('Organisation Verification'), findsOneWidget);
        expect(find.text('Audit Activity'), findsOneWidget);

        // Operational tabs must NOT appear in Admin navigation
        expect(find.text('Recovery'), findsNothing);
        expect(find.text('Repair Services'), findsNothing);
      },
    );

    testWidgets(
      'Material Batch Registry shows all generated batch IDs, filters/searches, and opens Material Passport without fabricating missing events',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.platformAdmin,
        );
        appRouter.go(AppRoutes.adminRegistry);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('admin_batch_registry_page')),
          findsOneWidget,
        );

        final firstListing = marketplaceController.listings.first;
        expect(
          find.byKey(Key('admin_batch_row_${firstListing.batchId}')),
          findsOneWidget,
        );

        // Search by Batch ID
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('admin_registry_search')),
            matching: find.byType(TextFormField),
          ),
          firstListing.batchId,
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(Key('admin_batch_row_${firstListing.batchId}')),
          findsOneWidget,
        );

        // Open Material Passport
        await tester.ensureVisible(
          find.byKey(Key('admin_batch_row_${firstListing.batchId}')),
        );
        await tester.tap(
          find.byKey(Key('admin_batch_row_${firstListing.batchId}')),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('material_passport_page')), findsOneWidget);
        expect(find.text(firstListing.batchId), findsWidgets);
        // Unrecorded stages explicitly show "No event recorded."
        expect(find.text('No event recorded.'), findsWidgets);
      },
    );

    testWidgets(
      'Transaction Monitor links transactions to batches and Investigation status transitions work',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.platformAdmin,
        );
        appRouter.go(AppRoutes.adminTransactions);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('admin_transactions_page')),
          findsOneWidget,
        );
        final txs = adminIntelligenceController.transactions;
        expect(txs, isNotEmpty);
        expect(
          find.byKey(Key('admin_tx_row_${txs.first.reference}')),
          findsOneWidget,
        );

        // Navigate to Investigations and update an alert status
        appRouter.go(AppRoutes.adminInvestigations);
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('admin_investigations_page')),
          findsOneWidget,
        );
        final openAlert = adminIntelligenceController.investigationAlerts
            .firstWhere((a) => a.status == InvestigationStatus.open);

        await tester.ensureVisible(
          find.byKey(Key('admin_investigate_${openAlert.id}')),
        );
        await tester.tap(find.byKey(Key('admin_investigate_${openAlert.id}')));
        await tester.pumpAndSettle();

        final updatedAlert = adminIntelligenceController.investigationAlerts
            .firstWhere((a) => a.id == openAlert.id);
        expect(updatedAlert.status, InvestigationStatus.underInvestigation);

        await tester.ensureVisible(
          find.byKey(Key('admin_resolve_${openAlert.id}')),
        );
        await tester.tap(find.byKey(Key('admin_resolve_${openAlert.id}')));
        await tester.pumpAndSettle();

        final resolvedAlert = adminIntelligenceController.investigationAlerts
            .firstWhere((a) => a.id == openAlert.id);
        expect(resolvedAlert.status, InvestigationStatus.resolved);
      },
    );

    testWidgets(
      'Organisation Verification works in Admin and other stakeholder dashboards remain unaffected',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        demoSessionController.enterDemo(
          perspective: DemoStakeholderPerspective.platformAdmin,
        );
        appRouter.go(AppRoutes.adminVerification);

        await tester.pumpWidget(const GreenLinkApp());
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('admin_verification_page')),
          findsOneWidget,
        );
        final pendingOrg = adminIntelligenceController
            .organisationVerifications
            .firstWhere((v) => v.status != VerificationStatus.verified);
        await tester.ensureVisible(
          find.byKey(Key('admin_approve_org_${pendingOrg.orgId}')),
        );
        await tester.tap(
          find.byKey(Key('admin_approve_org_${pendingOrg.orgId}')),
        );
        await tester.pumpAndSettle();

        expect(find.text('VERIFIED'), findsWidgets);

        // Switch to Material Provider -> normal operational dashboard is intact
        demoSessionController.switchPerspective(
          DemoStakeholderPerspective.materialProvider,
        );
        appRouter.go(AppRoutes.dashboard);
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('admin_overview_page')), findsNothing);
        expect(find.byKey(const Key('org_green_points_card')), findsOneWidget);
      },
    );
  });
}

