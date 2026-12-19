import '../models/business_model_models.dart';

/// Pure calculation and formatting service for the GreenLink Revenue Estimator.
///
/// All outputs are illustrative projections based on user-supplied assumptions.
abstract final class RevenueEstimatorService {
  static const int professionalSubscriptionFeeInr = 999;

  /// Computes integer INR revenue breakdown from [input].
  static RevenueEstimateBreakdown calculate(RevenueEstimatorInput input) {
    final collection =
        (input.monthlyCollectionRequests * input.avgCollectionFeeInr)
            .clamp(0, 1 << 50);
    final processing =
        (input.monthlyProcessingServices * input.avgProcessingFeeInr)
            .clamp(0, 1 << 50);
    final repair = ((input.monthlyRepairTransactions *
                input.avgRepairValueInr *
                input.repairCommissionPercent) /
            100)
        .round()
        .clamp(0, 1 << 50);
    final marketplace = ((input.monthlyMarketplaceValueInr *
                input.marketplaceCommissionPercent) /
            100)
        .round()
        .clamp(0, 1 << 50);
    final subscriptions =
        (input.professionalSubscriptions * professionalSubscriptionFeeInr)
            .clamp(0, 1 << 50);

    final totalMonthly =
        collection + processing + repair + marketplace + subscriptions;
    final annual = totalMonthly * 12;

    return RevenueEstimateBreakdown(
      collectionRevenue: collection,
      processingRevenue: processing,
      repairCommission: repair,
      marketplaceCommission: marketplace,
      subscriptionRevenue: subscriptions,
      totalMonthlyRevenue: totalMonthly,
      estimatedAnnualRevenue: annual,
    );
  }

  /// Formats an integer INR amount using Indian grouping (e.g. ₹5,00,000).
  static String formatInr(int amount) {
    final negative = amount < 0;
    final digits = amount.abs().toString();
    if (digits.length <= 3) {
      return '${negative ? '-' : ''}₹$digits';
    }

    final lastThree = digits.substring(digits.length - 3);
    final remaining = digits.substring(0, digits.length - 3);
    final buffer = StringBuffer();
    for (int i = 0; i < remaining.length; i++) {
      final posFromRight = remaining.length - i;
      buffer.write(remaining[i]);
      if (posFromRight > 1 && posFromRight % 2 == 1) {
        buffer.write(',');
      }
    }
    return '${negative ? '-' : ''}₹${buffer.toString()},$lastThree';
  }
}

