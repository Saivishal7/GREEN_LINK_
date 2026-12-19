import 'package:flutter/material.dart';

/// Separates personal household points from organisation/business points.
enum GreenWalletScope {
  household('Personal Wallet', 'Household Provider'),
  organisation('Organisation Wallet', 'Business / Institutional');

  final String title;
  final String subtitle;

  const GreenWalletScope(this.title, this.subtitle);
}

enum RewardCategory {
  all('All Rewards', Icons.apps_rounded),
  giftCards('Gift Cards', Icons.card_giftcard_rounded),
  shoppingCoupons('Shopping Coupons', Icons.local_offer_outlined),
  foodAndLifestyle('Food & Lifestyle', Icons.coffee_outlined),
  ecoProducts('Eco-friendly Products', Icons.eco_outlined),
  partnerOffers('GreenLink Partner Offers', Icons.handshake_outlined);

  final String label;
  final IconData icon;

  const RewardCategory(this.label, this.icon);
}

class RewardItem {
  final String id;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final RewardCategory category;
  final int pointsRequired;
  final String availabilityLabel;
  final bool isAvailable;
  final Color accentColor;
  final IconData icon;
  final Set<GreenWalletScope> supportedScopes;
  final String partnerName;
  final String termsNote;

  const RewardItem({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.category,
    required this.pointsRequired,
    required this.availabilityLabel,
    required this.isAvailable,
    required this.accentColor,
    required this.icon,
    required this.supportedScopes,
    required this.partnerName,
    required this.termsNote,
  });
}

enum PointsTransactionType {
  collectionVerified,
  materialRecovered,
  challengeBonus,
  rewardRedeemed,
}

class PointsTransaction {
  final String id;
  final GreenWalletScope scope;
  final String title;
  final String subtitle;
  final int pointsDelta;
  final DateTime timestamp;
  final PointsTransactionType type;
  final String eventKey;

  const PointsTransaction({
    required this.id,
    required this.scope,
    required this.title,
    required this.subtitle,
    required this.pointsDelta,
    required this.timestamp,
    required this.type,
    required this.eventKey,
  });
}

class RewardRedemptionRecord {
  final String id;
  final GreenWalletScope scope;
  final String rewardId;
  final String rewardTitle;
  final int pointsSpent;
  final DateTime redeemedAt;
  final String demoReferenceCode;

  const RewardRedemptionRecord({
    required this.id,
    required this.scope,
    required this.rewardId,
    required this.rewardTitle,
    required this.pointsSpent,
    required this.redeemedAt,
    required this.demoReferenceCode,
  });
}

enum ChallengePeriod {
  weekly('Weekly'),
  monthly('Monthly'),
  milestone('Milestone');

  final String label;

  const ChallengePeriod(this.label);
}

class GreenChallenge {
  final String id;
  final GreenWalletScope scope;
  final String title;
  final String description;
  final ChallengePeriod period;
  final double currentProgress;
  final double targetProgress;
  final String unitLabel;
  final int bonusPoints;
  final IconData icon;
  final String badgeLabel;

  const GreenChallenge({
    required this.id,
    required this.scope,
    required this.title,
    required this.description,
    required this.period,
    required this.currentProgress,
    required this.targetProgress,
    required this.unitLabel,
    required this.bonusPoints,
    required this.icon,
    required this.badgeLabel,
  });

  bool get isCompleted => currentProgress >= targetProgress;

  double get progressFraction =>
      targetProgress <= 0 ? 0 : (currentProgress / targetProgress).clamp(0.0, 1.0);

  GreenChallenge copyWith({
    double? currentProgress,
  }) {
    return GreenChallenge(
      id: id,
      scope: scope,
      title: title,
      description: description,
      period: period,
      currentProgress: currentProgress ?? this.currentProgress,
      targetProgress: targetProgress,
      unitLabel: unitLabel,
      bonusPoints: bonusPoints,
      icon: icon,
      badgeLabel: badgeLabel,
    );
  }
}

class GreenAchievement {
  final String id;
  final GreenWalletScope scope;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool unlocked;
  final String statusLabel;

  const GreenAchievement({
    required this.id,
    required this.scope,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.unlocked,
    required this.statusLabel,
  });
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final String subtitle;
  final int points;
  final int verifiedCollections;
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.subtitle,
    required this.points,
    required this.verifiedCollections,
    required this.isCurrentUser,
  });
}

class RedemptionOutcome {
  final bool success;
  final String message;
  final int pointsNeeded;
  final RewardRedemptionRecord? record;

  const RedemptionOutcome({
    required this.success,
    required this.message,
    this.pointsNeeded = 0,
    this.record,
  });
}

