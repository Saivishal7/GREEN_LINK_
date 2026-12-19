import 'package:flutter/foundation.dart';

import '../../demo/models/demo_persona.dart';
import '../data/rewards_demo_data.dart';
import '../models/rewards_models.dart';

/// Modular demo Green Points engine separating Household personal wallets
/// from Organisation/Business wallets.
///
/// Rules enforced:
/// - Points are awarded ONLY for verified collections, material recovery, or
///   completed challenges — never for unverified report submissions.
/// - Duplicate awards for the same event key are prevented.
/// - Household and Organisation balances, transactions, challenges, and
///   redemptions never mix.
class GreenPointsController extends ChangeNotifier {
  final Map<GreenWalletScope, List<PointsTransaction>> _transactions = {
    GreenWalletScope.household: RewardsDemoData.initialHouseholdTransactions(),
    GreenWalletScope.organisation: RewardsDemoData.initialOrgTransactions(),
  };

  final Map<GreenWalletScope, List<RewardRedemptionRecord>> _redemptions = {
    GreenWalletScope.household: [],
    GreenWalletScope.organisation: [],
  };

  final Map<GreenWalletScope, List<GreenChallenge>> _challenges = {
    GreenWalletScope.household:
        List.of(RewardsDemoData.initialHouseholdChallenges()),
    GreenWalletScope.organisation:
        List.of(RewardsDemoData.initialOrgChallenges()),
  };

  final Set<String> _awardedEventKeys = {
    'collection_verified:COL-4086',
    'recovery_completed:REC-102',
    'challenge:${GreenWalletScope.household.name}:hh_first_contribution',
    'collection_verified:COL-4079',
    'collection_verified:COL-4084',
    'recovery_completed:REC-105',
    'challenge:${GreenWalletScope.organisation.name}:org_circular_champion',
  };

  GreenWalletScope scopeForPerspective(DemoStakeholderPerspective perspective) {
    return perspective == DemoStakeholderPerspective.household
        ? GreenWalletScope.household
        : GreenWalletScope.organisation;
  }

  List<PointsTransaction> transactionsFor(GreenWalletScope scope) =>
      List.unmodifiable(_transactions[scope] ?? const []);

  List<RewardRedemptionRecord> redemptionsFor(GreenWalletScope scope) =>
      List.unmodifiable(_redemptions[scope] ?? const []);

  List<GreenChallenge> challengesFor(GreenWalletScope scope) =>
      List.unmodifiable(_challenges[scope] ?? const []);

  List<GreenAchievement> achievementsFor(GreenWalletScope scope) {
    return scope == GreenWalletScope.household
        ? RewardsDemoData.initialHouseholdAchievements()
        : RewardsDemoData.initialOrgAchievements();
  }

  List<LeaderboardEntry> leaderboardFor(GreenWalletScope scope) {
    final base = scope == GreenWalletScope.household
        ? RewardsDemoData.householdLeaderboard()
        : RewardsDemoData.organisationLeaderboard();
    final currentPoints = availablePoints(scope);
    return [
      for (final entry in base)
        if (entry.isCurrentUser)
          LeaderboardEntry(
            rank: entry.rank,
            name: entry.name,
            subtitle: entry.subtitle,
            points: currentPoints,
            verifiedCollections: entry.verifiedCollections,
            isCurrentUser: true,
          )
        else
          entry,
    ];
  }

  int availablePoints(GreenWalletScope scope) {
    final txns = _transactions[scope] ?? const [];
    return txns.fold<int>(0, (sum, t) => sum + t.pointsDelta);
  }

  int earnedThisMonth(GreenWalletScope scope) {
    final now = DateTime.now();
    final txns = _transactions[scope] ?? const [];
    return txns
        .where(
          (t) =>
              t.pointsDelta > 0 &&
              t.timestamp.year == now.year &&
              t.timestamp.month == now.month,
        )
        .fold<int>(0, (sum, t) => sum + t.pointsDelta);
  }

  int redeemedPoints(GreenWalletScope scope) {
    final txns = _transactions[scope] ?? const [];
    return txns
        .where((t) => t.pointsDelta < 0)
        .fold<int>(0, (sum, t) => sum + t.pointsDelta.abs());
  }

  bool isChallengeClaimed(GreenWalletScope scope, String challengeId) {
    return _awardedEventKeys.contains('challenge:${scope.name}:$challengeId');
  }

  List<RewardItem> rewardsForScope(
    GreenWalletScope scope, {
    RewardCategory category = RewardCategory.all,
  }) {
    return RewardsDemoData.rewardsCatalog.where((r) {
      if (!r.supportedScopes.contains(scope)) return false;
      if (category != RewardCategory.all && r.category != category) return false;
      return true;
    }).toList();
  }

  /// Awards points ONLY when a collection has been verified at facility or completed.
  /// Prevents duplicate awards for the same [requestId].
  int awardCollectionVerified({
    required GreenWalletScope scope,
    required String requestId,
    required String materialTitle,
    required String materialCategory,
    required double quantity,
    required String unit,
  }) {
    final eventKey = 'collection_verified:$requestId';
    if (_awardedEventKeys.contains(eventKey)) {
      return 0;
    }

    final basePoints = scope == GreenWalletScope.household ? 40 : 80;
    final volumeBonus = (quantity * 2).round().clamp(10, 120);
    final total = basePoints + volumeBonus;

    _awardedEventKeys.add(eventKey);
    _transactions[scope]!.insert(
      0,
      PointsTransaction(
        id: 'TXN-${DateTime.now().microsecondsSinceEpoch % 100000}',
        scope: scope,
        title: 'Verified Collection • $requestId',
        subtitle:
            '$materialTitle (${quantity.toStringAsFixed(0)} $unit) verified',
        pointsDelta: total,
        timestamp: DateTime.now(),
        type: PointsTransactionType.collectionVerified,
        eventKey: eventKey,
      ),
    );

    _incrementChallengeProgress(
      scope: scope,
      materialCategory: materialCategory,
      quantity: quantity,
    );

    notifyListeners();
    return total;
  }

  /// Awards additional points when material recovery completes for a batch.
  int awardMaterialRecovered({
    required GreenWalletScope scope,
    required String batchId,
    required String outputName,
  }) {
    final eventKey = 'recovery_completed:$batchId';
    if (_awardedEventKeys.contains(eventKey)) {
      return 0;
    }

    final bonus = scope == GreenWalletScope.household ? 50 : 120;
    _awardedEventKeys.add(eventKey);
    _transactions[scope]!.insert(
      0,
      PointsTransaction(
        id: 'TXN-${DateTime.now().microsecondsSinceEpoch % 100000}',
        scope: scope,
        title: 'Material Recovery Bonus • $batchId',
        subtitle: '$outputName recovered & logged',
        pointsDelta: bonus,
        timestamp: DateTime.now(),
        type: PointsTransactionType.materialRecovered,
        eventKey: eventKey,
      ),
    );
    notifyListeners();
    return bonus;
  }

  /// Claims a completed challenge bonus once.
  int claimChallengeBonus({
    required GreenWalletScope scope,
    required String challengeId,
  }) {
    final eventKey = 'challenge:${scope.name}:$challengeId';
    if (_awardedEventKeys.contains(eventKey)) {
      return 0;
    }

    final list = _challenges[scope] ?? const [];
    final match = list.where((c) => c.id == challengeId).firstOrNull;
    if (match == null || !match.isCompleted) return 0;

    _awardedEventKeys.add(eventKey);
    _transactions[scope]!.insert(
      0,
      PointsTransaction(
        id: 'TXN-${DateTime.now().microsecondsSinceEpoch % 100000}',
        scope: scope,
        title: 'Challenge Bonus • ${match.title}',
        subtitle: 'Earned ${match.badgeLabel} achievement bonus',
        pointsDelta: match.bonusPoints,
        timestamp: DateTime.now(),
        type: PointsTransactionType.challengeBonus,
        eventKey: eventKey,
      ),
    );
    notifyListeners();
    return match.bonusPoints;
  }

  RedemptionOutcome redeemReward({
    required GreenWalletScope scope,
    required RewardItem reward,
  }) {
    if (!reward.isAvailable) {
      return const RedemptionOutcome(
        success: false,
        message: 'This reward is currently unavailable.',
      );
    }

    final balance = availablePoints(scope);
    if (balance < reward.pointsRequired) {
      final needed = reward.pointsRequired - balance;
      return RedemptionOutcome(
        success: false,
        pointsNeeded: needed,
        message: 'You need $needed more pts to redeem ${reward.title}.',
      );
    }

    final now = DateTime.now();
    final refCode =
        'DEMO-${reward.id.replaceAll('RWD-', '')}-${now.millisecondsSinceEpoch % 10000}';
    final record = RewardRedemptionRecord(
      id: 'RED-${now.microsecondsSinceEpoch % 100000}',
      scope: scope,
      rewardId: reward.id,
      rewardTitle: reward.title,
      pointsSpent: reward.pointsRequired,
      redeemedAt: now,
      demoReferenceCode: refCode,
    );

    _redemptions[scope]!.insert(0, record);
    _transactions[scope]!.insert(
      0,
      PointsTransaction(
        id: 'TXN-${now.microsecondsSinceEpoch % 100000}',
        scope: scope,
        title: 'Redeemed • ${reward.title}',
        subtitle: 'Demo reference $refCode (not a live coupon)',
        pointsDelta: -reward.pointsRequired,
        timestamp: now,
        type: PointsTransactionType.rewardRedeemed,
        eventKey: 'redemption:${record.id}',
      ),
    );
    notifyListeners();

    return RedemptionOutcome(
      success: true,
      message: 'Demo redemption recorded for ${reward.title}.',
      record: record,
    );
  }

  void _incrementChallengeProgress({
    required GreenWalletScope scope,
    required String materialCategory,
    required double quantity,
  }) {
    final list = _challenges[scope];
    if (list == null) return;

    for (var i = 0; i < list.length; i++) {
      final c = list[i];
      if (c.id.contains('consistent') ||
          c.id.contains('impact') ||
          c.id.contains('circular') ||
          c.id.contains('first_contribution')) {
        list[i] = c.copyWith(
          currentProgress: (c.currentProgress + 1).clamp(0, c.targetProgress),
        );
      } else if (c.id.contains('paper') &&
          materialCategory.toLowerCase().contains('paper')) {
        list[i] = c.copyWith(
          currentProgress:
              (c.currentProgress + quantity).clamp(0, c.targetProgress),
        );
      }
    }
  }
}

final GreenPointsController greenPointsController = GreenPointsController();
