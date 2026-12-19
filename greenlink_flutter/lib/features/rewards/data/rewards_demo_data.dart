import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../models/rewards_models.dart';

abstract final class RewardsDemoData {
  static const List<RewardItem> rewardsCatalog = [
    RewardItem(
      id: 'RWD-101',
      title: '₹250 Sustainable Living Gift Card',
      shortDescription: 'Redeemable across zero-waste essentials & home refills.',
      fullDescription:
          'Digital gift voucher preview for curated low-waste household and office supplies. '
          'In live production, issued after verified ledger settlement.',
      category: RewardCategory.giftCards,
      pointsRequired: 250,
      availabilityLabel: 'Available • 18 left',
      isAvailable: true,
      accentColor: AppColors.vermilion,
      icon: Icons.card_giftcard_rounded,
      supportedScopes: {
        GreenWalletScope.household,
        GreenWalletScope.organisation,
      },
      partnerName: 'EarthCraft Collective',
      termsNote: 'Demo preview only — no live voucher code is issued.',
    ),
    RewardItem(
      id: 'RWD-102',
      title: '15% Off Refurbished Electronics Coupon',
      shortDescription: 'Save on certified laptops, monitors, and accessories.',
      fullDescription:
          'Discount coupon toward tested, circular-certified refurbished devices from GreenLink '
          'repair and refurbishment partners.',
      category: RewardCategory.shoppingCoupons,
      pointsRequired: 350,
      availabilityLabel: 'Available • 25 left',
      isAvailable: true,
      accentColor: AppColors.mustard,
      icon: Icons.local_offer_outlined,
      supportedScopes: {
        GreenWalletScope.household,
        GreenWalletScope.organisation,
      },
      partnerName: 'ReLoop Devices',
      termsNote: 'Demo preview only — applicable on select partner listings.',
    ),
    RewardItem(
      id: 'RWD-103',
      title: 'Artisan Coffee & Organic Bakery Pass',
      shortDescription: 'Two complimentary brews at zero-waste partner cafes.',
      fullDescription:
          'Enjoy locally roasted coffee and plant-forward snacks at participating neighbourhood '
          'cafes that compost and use returnable cups.',
      category: RewardCategory.foodAndLifestyle,
      pointsRequired: 180,
      availabilityLabel: 'Available • 40 left',
      isAvailable: true,
      accentColor: AppColors.rose,
      icon: Icons.coffee_outlined,
      supportedScopes: {GreenWalletScope.household},
      partnerName: 'Roast & Root Bengaluru',
      termsNote: 'Demo preview only — valid for household personal wallets.',
    ),
    RewardItem(
      id: 'RWD-104',
      title: 'Recycled Pulp Desk & Compost Kit',
      shortDescription: 'Countertop sorting caddy + 100% post-consumer notebooks.',
      fullDescription:
          'Starter eco-kit manufactured from recovered paper pulp and post-consumer recycled '
          'polymers for cleaner home or desk segregation.',
      category: RewardCategory.ecoProducts,
      pointsRequired: 550,
      availabilityLabel: 'Limited Stock • 6 left',
      isAvailable: true,
      accentColor: AppColors.charcoal,
      icon: Icons.eco_outlined,
      supportedScopes: {
        GreenWalletScope.household,
        GreenWalletScope.organisation,
      },
      partnerName: 'PulpCycle Studio',
      termsNote: 'Demo preview only — physical dispatch requires backend fulfilment.',
    ),
    RewardItem(
      id: 'RWD-105',
      title: 'Priority E-Waste Pickup & Audit Waiver',
      shortDescription: 'Complimentary scheduled pickup + traceability certificate.',
      fullDescription:
          'Waives standard scheduling fees on your next verified e-waste or mixed material '
          'pickup and generates a circular handover summary.',
      category: RewardCategory.partnerOffers,
      pointsRequired: 300,
      availabilityLabel: 'Available',
      isAvailable: true,
      accentColor: AppColors.vermilion,
      icon: Icons.local_shipping_outlined,
      supportedScopes: {
        GreenWalletScope.household,
        GreenWalletScope.organisation,
      },
      partnerName: 'GreenLink Logistics Network',
      termsNote: 'Demo preview only — simulated service credit.',
    ),
    RewardItem(
      id: 'RWD-106',
      title: '₹2,500 Team Eco-Canteen & Pantry Credit',
      shortDescription: 'Bulk sustainable pantry voucher for verified teams.',
      fullDescription:
          'Designed for organisations and campuses hitting monthly recovery milestones. '
          'Supports plastic-free office pantry restocking.',
      category: RewardCategory.foodAndLifestyle,
      pointsRequired: 950,
      availabilityLabel: 'Available • 8 left',
      isAvailable: true,
      accentColor: AppColors.rose,
      icon: Icons.groups_outlined,
      supportedScopes: {GreenWalletScope.organisation},
      partnerName: 'GreenPlate Catering',
      termsNote: 'Demo preview only — organisation wallet reward.',
    ),
    RewardItem(
      id: 'RWD-107',
      title: 'ESG Circularity Impact Report Pack',
      shortDescription: 'Branded Scope-3 diversion & recovery audit dossier.',
      fullDescription:
          'Redeem organisation Green Points for a formatted quarterly diversion summary '
          'covering verified collections and recovered material streams.',
      category: RewardCategory.partnerOffers,
      pointsRequired: 1450,
      availabilityLabel: 'Available',
      isAvailable: true,
      accentColor: AppColors.mustard,
      icon: Icons.verified_outlined,
      supportedScopes: {GreenWalletScope.organisation},
      partnerName: 'GreenLink Advisory',
      termsNote: 'Demo preview only — simulated enterprise offer.',
    ),
  ];

  static List<PointsTransaction> initialHouseholdTransactions() {
    final now = DateTime.now();
    return [
      PointsTransaction(
        id: 'TXN-H1',
        scope: GreenWalletScope.household,
        title: 'Verified Collection • COL-4086',
        subtitle: '6 kg Sorted Paper & Cardboard verified at facility',
        pointsDelta: 120,
        timestamp: now.subtract(const Duration(days: 2)),
        type: PointsTransactionType.collectionVerified,
        eventKey: 'seed:collection_verified:COL-4086',
      ),
      PointsTransaction(
        id: 'TXN-H2',
        scope: GreenWalletScope.household,
        title: 'Material Recovery Bonus • REC-102',
        subtitle: 'Paper fibre successfully recovered for pulp reuse',
        pointsDelta: 80,
        timestamp: now.subtract(const Duration(days: 4)),
        type: PointsTransactionType.materialRecovered,
        eventKey: 'seed:recovery_completed:REC-102',
      ),
      PointsTransaction(
        id: 'TXN-H3',
        scope: GreenWalletScope.household,
        title: 'Challenge Bonus • First Contribution',
        subtitle: 'Completed first verified household material report',
        pointsDelta: 100,
        timestamp: now.subtract(const Duration(days: 9)),
        type: PointsTransactionType.challengeBonus,
        eventKey: 'seed:challenge:household:first_contribution',
      ),
      PointsTransaction(
        id: 'TXN-H4',
        scope: GreenWalletScope.household,
        title: 'Verified Collection • COL-4079',
        subtitle: '4 kg Household E-Waste & Cables verified',
        pointsDelta: 120,
        timestamp: now.subtract(const Duration(days: 12)),
        type: PointsTransactionType.collectionVerified,
        eventKey: 'seed:collection_verified:COL-4079',
      ),
    ];
  }

  static List<PointsTransaction> initialOrgTransactions() {
    final now = DateTime.now();
    return [
      PointsTransaction(
        id: 'TXN-O1',
        scope: GreenWalletScope.organisation,
        title: 'Verified Bulk Collection • COL-4084',
        subtitle: '180 kg Retired Campus Switches & Copper verified',
        pointsDelta: 420,
        timestamp: now.subtract(const Duration(days: 1)),
        type: PointsTransactionType.collectionVerified,
        eventKey: 'seed:collection_verified:COL-4084',
      ),
      PointsTransaction(
        id: 'TXN-O2',
        scope: GreenWalletScope.organisation,
        title: 'Material Recovery Bonus • REC-105',
        subtitle: 'High-grade copper & aluminum recovery confirmed',
        pointsDelta: 360,
        timestamp: now.subtract(const Duration(days: 3)),
        type: PointsTransactionType.materialRecovered,
        eventKey: 'seed:recovery_completed:REC-105',
      ),
      PointsTransaction(
        id: 'TXN-O3',
        scope: GreenWalletScope.organisation,
        title: 'Challenge Bonus • Circular Champion',
        subtitle: 'Completed 5 verified material handovers',
        pointsDelta: 500,
        timestamp: now.subtract(const Duration(days: 7)),
        type: PointsTransactionType.challengeBonus,
        eventKey: 'seed:challenge:org:circular_champion',
      ),
    ];
  }

  static List<GreenChallenge> initialHouseholdChallenges() => const [
        GreenChallenge(
          id: 'hh_first_contribution',
          scope: GreenWalletScope.household,
          title: 'First Contribution',
          description: 'Submit and verify your first household material report.',
          period: ChallengePeriod.milestone,
          currentProgress: 1,
          targetProgress: 1,
          unitLabel: 'report',
          bonusPoints: 100,
          icon: Icons.flag_outlined,
          badgeLabel: 'First Step',
        ),
        GreenChallenge(
          id: 'hh_consistent_contributor',
          scope: GreenWalletScope.household,
          title: 'Consistent Contributor',
          description: 'Complete 4 verified collections in a month.',
          period: ChallengePeriod.monthly,
          currentProgress: 2,
          targetProgress: 4,
          unitLabel: 'collections',
          bonusPoints: 150,
          icon: Icons.calendar_month_outlined,
          badgeLabel: 'Monthly Streak',
        ),
        GreenChallenge(
          id: 'hh_paper_saver',
          scope: GreenWalletScope.household,
          title: 'Paper Saver',
          description: 'Contribute 10 kg of clean paper & cardboard.',
          period: ChallengePeriod.weekly,
          currentProgress: 6,
          targetProgress: 10,
          unitLabel: 'kg',
          bonusPoints: 90,
          icon: Icons.description_outlined,
          badgeLabel: 'Fibre Guardian',
        ),
        GreenChallenge(
          id: 'hh_circular_champion',
          scope: GreenWalletScope.household,
          title: 'Circular Champion',
          description: 'Complete 5 successful material handovers.',
          period: ChallengePeriod.milestone,
          currentProgress: 3,
          targetProgress: 5,
          unitLabel: 'handovers',
          bonusPoints: 200,
          icon: Icons.workspace_premium_outlined,
          badgeLabel: 'Circular Hero',
        ),
      ];

  static List<GreenChallenge> initialOrgChallenges() => const [
        GreenChallenge(
          id: 'org_impact_10',
          scope: GreenWalletScope.organisation,
          title: 'Organisation Impact',
          description: 'Complete 10 verified collections as an organisation.',
          period: ChallengePeriod.monthly,
          currentProgress: 7,
          targetProgress: 10,
          unitLabel: 'collections',
          bonusPoints: 400,
          icon: Icons.apartment_rounded,
          badgeLabel: 'Impact Leader',
        ),
        GreenChallenge(
          id: 'org_circular_champion',
          scope: GreenWalletScope.organisation,
          title: 'Circular Champion',
          description: 'Complete 5 successful material handovers to recyclers.',
          period: ChallengePeriod.milestone,
          currentProgress: 5,
          targetProgress: 5,
          unitLabel: 'handovers',
          bonusPoints: 500,
          icon: Icons.workspace_premium_outlined,
          badgeLabel: 'Verified Partner',
        ),
        GreenChallenge(
          id: 'org_paper_saver',
          scope: GreenWalletScope.organisation,
          title: 'Paper Saver',
          description: 'Divert 10 kg or more of office paper into recovery.',
          period: ChallengePeriod.weekly,
          currentProgress: 10,
          targetProgress: 10,
          unitLabel: 'kg',
          bonusPoints: 180,
          icon: Icons.description_outlined,
          badgeLabel: 'Zero Paper Waste',
        ),
      ];

  static List<GreenAchievement> initialHouseholdAchievements() => const [
        GreenAchievement(
          id: 'ach_h1',
          scope: GreenWalletScope.household,
          title: 'First Verified Drop',
          subtitle: 'Completed first verified household pickup',
          icon: Icons.verified_outlined,
          unlocked: true,
          statusLabel: 'Unlocked',
        ),
        GreenAchievement(
          id: 'ach_h2',
          scope: GreenWalletScope.household,
          title: 'Clean Segregation',
          subtitle: 'Zero contamination across 2 consecutive pickups',
          icon: Icons.auto_awesome_outlined,
          unlocked: true,
          statusLabel: 'Unlocked',
        ),
        GreenAchievement(
          id: 'ach_h3',
          scope: GreenWalletScope.household,
          title: 'Circular Champion',
          subtitle: 'Reach 5 verified material handovers',
          icon: Icons.emoji_events_outlined,
          unlocked: false,
          statusLabel: '3 / 5 done',
        ),
      ];

  static List<GreenAchievement> initialOrgAchievements() => const [
        GreenAchievement(
          id: 'ach_o1',
          scope: GreenWalletScope.organisation,
          title: 'Verified Origin Partner',
          subtitle: 'Logged 5+ traceable commercial lots',
          icon: Icons.verified_user_outlined,
          unlocked: true,
          statusLabel: 'Unlocked',
        ),
        GreenAchievement(
          id: 'ach_o2',
          scope: GreenWalletScope.organisation,
          title: 'Recovery Catalyst',
          subtitle: 'Achieved >85% material recovery yield',
          icon: Icons.recycling_rounded,
          unlocked: true,
          statusLabel: 'Unlocked',
        ),
        GreenAchievement(
          id: 'ach_o3',
          scope: GreenWalletScope.organisation,
          title: '10-Collection Milestone',
          subtitle: 'Complete 10 verified collections this month',
          icon: Icons.military_tech_outlined,
          unlocked: false,
          statusLabel: '7 / 10 done',
        ),
      ];

  static List<LeaderboardEntry> householdLeaderboard() => const [
        LeaderboardEntry(
          rank: 1,
          name: 'Meera Krishnan',
          subtitle: 'Koramangala • 9 verified pickups',
          points: 780,
          verifiedCollections: 9,
          isCurrentUser: false,
        ),
        LeaderboardEntry(
          rank: 2,
          name: 'Rohan Deshmukh',
          subtitle: 'Indiranagar • 7 verified pickups',
          points: 610,
          verifiedCollections: 7,
          isCurrentUser: false,
        ),
        LeaderboardEntry(
          rank: 3,
          name: 'Ananya (You)',
          subtitle: 'HSR Layout • 4 verified pickups',
          points: 420,
          verifiedCollections: 4,
          isCurrentUser: true,
        ),
        LeaderboardEntry(
          rank: 4,
          name: 'Karthik Nair',
          subtitle: 'Jayanagar • 3 verified pickups',
          points: 310,
          verifiedCollections: 3,
          isCurrentUser: false,
        ),
      ];

  static List<LeaderboardEntry> organisationLeaderboard() => const [
        LeaderboardEntry(
          rank: 1,
          name: 'Apex TechPark Campus',
          subtitle: 'Bengaluru • 14 verified collections',
          points: 2450,
          verifiedCollections: 14,
          isCurrentUser: false,
        ),
        LeaderboardEntry(
          rank: 2,
          name: 'Deccan ElectroWorks (You)',
          subtitle: 'Bengaluru • 7 verified collections',
          points: 1280,
          verifiedCollections: 7,
          isCurrentUser: true,
        ),
        LeaderboardEntry(
          rank: 3,
          name: 'Kaveri Precision Mfg',
          subtitle: 'Pune • 6 verified collections',
          points: 1090,
          verifiedCollections: 6,
          isCurrentUser: false,
        ),
      ];
}

