import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/business_model/models/business_model_models.dart';
import 'package:greenlink/features/business_model/services/revenue_estimator_service.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    demoSessionController.enterDemo();
  });

  group('RevenueEstimatorService unit tests', () {
    test('calculates default assumptions accurately', () {
      const defaults = RevenueEstimatorInput();
      final result = RevenueEstimatorService.calculate(defaults);

      expect(result.collectionRevenue, 5000);
      expect(result.processingRevenue, 8000);
      expect(result.repairCommission, 2800);
      expect(result.marketplaceCommission, 15000);
      expect(result.subscriptionRevenue, 9990);
      expect(result.totalMonthlyRevenue, 40790);
      expect(result.estimatedAnnualRevenue, 489480);
    });

    test('recalculates accurately when input values change', () {
      const custom = RevenueEstimatorInput(
        monthlyCollectionRequests: 200,
        avgCollectionFeeInr: 75,
        monthlyProcessingServices: 50,
        avgProcessingFeeInr: 300,
        monthlyRepairTransactions: 10,
        avgRepairValueInr: 3000,
        repairCommissionPercent: 10,
        monthlyMarketplaceValueInr: 1000000,
        marketplaceCommissionPercent: 4,
        professionalSubscriptions: 20,
      );
      final result = RevenueEstimatorService.calculate(custom);

      expect(result.collectionRevenue, 15000);
      expect(result.processingRevenue, 15000);
      expect(result.repairCommission, 3000);
      expect(result.marketplaceCommission, 40000);
      expect(result.subscriptionRevenue, 19980);
      expect(result.totalMonthlyRevenue, 92980);
      expect(result.estimatedAnnualRevenue, 1115760);
    });

    test('formats INR with Indian grouping', () {
      expect(RevenueEstimatorService.formatInr(999), '₹999');
      expect(RevenueEstimatorService.formatInr(40790), '₹40,790');
      expect(RevenueEstimatorService.formatInr(500000), '₹5,00,000');
      expect(RevenueEstimatorService.formatInr(1115760), '₹11,15,760');
    });
  });

  group('BusinessModelPage widget tests', () {
    Future<void> pumpBusinessModel(WidgetTester tester, Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      appRouter.go(AppRoutes.businessModel);
      await tester.pumpWidget(const GreenLinkApp());
      await tester.pumpAndSettle();
    }

    testWidgets(
        'renders without overflow on desktop (1440x900) and updates estimator live',
        (tester) async {
      await pumpBusinessModel(tester, const Size(1440, 900));

      expect(
        find.text('Turning Circular Impact Into Sustainable Revenue.'),
        findsOneWidget,
      );
      expect(find.text('Collection Booking Fees'), findsOneWidget);
      expect(find.text('PROFESSIONAL'), findsOneWidget);
      expect(find.text('What Could GreenLink Earn?'), findsOneWidget);

      // Default totals
      expect(
        tester.widget<Text>(find.byKey(const Key('est_total_monthly'))).data,
        '₹40,790',
      );
      expect(
        tester.widget<Text>(find.byKey(const Key('est_total_annual'))).data,
        '₹4,89,480',
      );

      // Change monthly collection requests from 100 to 200 (+₹5,000/mo)
      final requestsField = find.descendant(
        of: find.byKey(const Key('est_collection_requests')),
        matching: find.byType(TextField),
      );
      await tester.ensureVisible(requestsField);
      await tester.enterText(requestsField, '200');
      await tester.pumpAndSettle();

      expect(
        tester.widget<Text>(find.byKey(const Key('est_total_monthly'))).data,
        '₹45,790',
      );
      expect(
        tester.widget<Text>(find.byKey(const Key('est_total_annual'))).data,
        '₹5,49,480',
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('lifecycle stage selection updates active stage details',
        (tester) async {
      await pumpBusinessModel(tester, const Size(1440, 900));

      final stageChip = find.text('Refurbishment / Recycling');
      await tester.ensureVisible(stageChip);
      await tester.tap(stageChip);
      await tester.pumpAndSettle();

      expect(
        find.text('Repair & Refurbishment Commissions (5–10% illustrative)'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on tablet (800x1024)',
        (tester) async {
      await pumpBusinessModel(tester, const Size(800, 1024));
      expect(find.text('What Could GreenLink Earn?'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on mobile (390x844)',
        (tester) async {
      await pumpBusinessModel(tester, const Size(390, 844));
      expect(find.text('What Could GreenLink Earn?'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

