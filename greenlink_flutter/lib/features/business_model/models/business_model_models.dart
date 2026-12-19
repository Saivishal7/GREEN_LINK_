import 'package:flutter/material.dart';

/// Represents one of GreenLink's eight monetization streams.
class RevenueStreamModel {
  final String id;
  final String number;
  final String name;
  final String description;
  final String whoPays;
  final String mechanism;
  final String proposedPricing;
  final IconData icon;
  final Color accentColor;
  final bool isFeatured;

  const RevenueStreamModel({
    required this.id,
    required this.number,
    required this.name,
    required this.description,
    required this.whoPays,
    required this.mechanism,
    required this.proposedPricing,
    required this.icon,
    required this.accentColor,
    this.isFeatured = false,
  });
}

/// Represents one of the three proposed organisation subscription tiers.
class SubscriptionPlanModel {
  final String id;
  final String name;
  final String priceLabel;
  final String billingPeriod;
  final String tagline;
  final List<String> features;
  final bool isRecommended;
  final String ctaLabel;
  final Color accentColor;

  const SubscriptionPlanModel({
    required this.id,
    required this.name,
    required this.priceLabel,
    required this.billingPeriod,
    required this.tagline,
    required this.features,
    required this.isRecommended,
    required this.ctaLabel,
    required this.accentColor,
  });
}

/// Represents an interactive stage in the circular recovery revenue lifecycle.
class LifecycleStageModel {
  final String id;
  final String stepNumber;
  final String title;
  final String subtitle;
  final String activity;
  final List<String> stakeholders;
  final String revenueOpportunity;
  final String whoPays;
  final String? branchNote;
  final Color accentColor;
  final IconData icon;

  const LifecycleStageModel({
    required this.id,
    required this.stepNumber,
    required this.title,
    required this.subtitle,
    required this.activity,
    required this.stakeholders,
    required this.revenueOpportunity,
    required this.whoPays,
    this.branchNote,
    required this.accentColor,
    required this.icon,
  });
}

/// Editable inputs for the interactive "What Could GreenLink Earn?" estimator.
class RevenueEstimatorInput {
  final int monthlyCollectionRequests;
  final int avgCollectionFeeInr;
  final int monthlyProcessingServices;
  final int avgProcessingFeeInr;
  final int monthlyRepairTransactions;
  final int avgRepairValueInr;
  final double repairCommissionPercent;
  final int monthlyMarketplaceValueInr;
  final double marketplaceCommissionPercent;
  final int professionalSubscriptions;

  const RevenueEstimatorInput({
    this.monthlyCollectionRequests = 100,
    this.avgCollectionFeeInr = 50,
    this.monthlyProcessingServices = 40,
    this.avgProcessingFeeInr = 200,
    this.monthlyRepairTransactions = 20,
    this.avgRepairValueInr = 2000,
    this.repairCommissionPercent = 7,
    this.monthlyMarketplaceValueInr = 500000,
    this.marketplaceCommissionPercent = 3,
    this.professionalSubscriptions = 10,
  });

  RevenueEstimatorInput copyWith({
    int? monthlyCollectionRequests,
    int? avgCollectionFeeInr,
    int? monthlyProcessingServices,
    int? avgProcessingFeeInr,
    int? monthlyRepairTransactions,
    int? avgRepairValueInr,
    double? repairCommissionPercent,
    int? monthlyMarketplaceValueInr,
    double? marketplaceCommissionPercent,
    int? professionalSubscriptions,
  }) {
    return RevenueEstimatorInput(
      monthlyCollectionRequests:
          monthlyCollectionRequests ?? this.monthlyCollectionRequests,
      avgCollectionFeeInr: avgCollectionFeeInr ?? this.avgCollectionFeeInr,
      monthlyProcessingServices:
          monthlyProcessingServices ?? this.monthlyProcessingServices,
      avgProcessingFeeInr: avgProcessingFeeInr ?? this.avgProcessingFeeInr,
      monthlyRepairTransactions:
          monthlyRepairTransactions ?? this.monthlyRepairTransactions,
      avgRepairValueInr: avgRepairValueInr ?? this.avgRepairValueInr,
      repairCommissionPercent:
          repairCommissionPercent ?? this.repairCommissionPercent,
      monthlyMarketplaceValueInr:
          monthlyMarketplaceValueInr ?? this.monthlyMarketplaceValueInr,
      marketplaceCommissionPercent:
          marketplaceCommissionPercent ?? this.marketplaceCommissionPercent,
      professionalSubscriptions:
          professionalSubscriptions ?? this.professionalSubscriptions,
    );
  }
}

/// Calculated illustrative monthly and annual revenue breakdown in INR.
class RevenueEstimateBreakdown {
  final int collectionRevenue;
  final int processingRevenue;
  final int repairCommission;
  final int marketplaceCommission;
  final int subscriptionRevenue;
  final int totalMonthlyRevenue;
  final int estimatedAnnualRevenue;

  const RevenueEstimateBreakdown({
    required this.collectionRevenue,
    required this.processingRevenue,
    required this.repairCommission,
    required this.marketplaceCommission,
    required this.subscriptionRevenue,
    required this.totalMonthlyRevenue,
    required this.estimatedAnnualRevenue,
  });
}

