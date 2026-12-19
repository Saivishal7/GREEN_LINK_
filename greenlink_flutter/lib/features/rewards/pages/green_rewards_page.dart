import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../models/rewards_models.dart';
import '../services/green_points_controller.dart';
import '../widgets/challenges_and_impact_section.dart';
import '../widgets/rewards_marketplace_section.dart';

/// Dedicated Green Rewards & Points Wallet page (/rewards).
///
/// Renders separate Household (Personal) vs Organisation experiences based on
/// the active stakeholder perspective.
class GreenRewardsPage extends StatefulWidget {
  const GreenRewardsPage({super.key});

  @override
  State<GreenRewardsPage> createState() => _GreenRewardsPageState();
}

class _GreenRewardsPageState extends State<GreenRewardsPage> {
  void _handleRedeem(
    BuildContext context,
    GreenWalletScope scope,
    RewardItem reward,
  ) {
    final outcome = greenPointsController.redeemReward(
      scope: scope,
      reward: reward,
    );
    if (!outcome.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(outcome.message)),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        key: const Key('reward_redemption_success_dialog'),
        title: const Text('Demo Reward Redeemed'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'You redeemed "${reward.title}" for ${reward.pointsRequired} pts.',
            ),
            const SizedBox(height: 10),
            Text(
              'Demo Reference: ${outcome.record?.demoReferenceCode ?? ''}',
              style: AppTypography.label(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Note: This is a frontend demonstration preview. Live coupon issuance and fulfilment will connect via backend.',
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 13),
            ),
          ],
        ),
        actions: [
          GlButton(
            label: 'Done',
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
      ),
    );
  }

  void _handleClaimChallenge(
    BuildContext context,
    GreenWalletScope scope,
    GreenChallenge challenge,
  ) {
    final awarded = greenPointsController.claimChallengeBonus(
      scope: scope,
      challengeId: challenge.id,
    );
    if (awarded > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '+$awarded pts bonus added for "${challenge.title}"!',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('green_rewards_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            demoSessionController,
            greenPointsController,
          ]),
          builder: (context, _) {
            final perspective = demoSessionController.activePerspective;
            final org = demoSessionController.activeOrganisation;
            final scope = greenPointsController.scopeForPerspective(perspective);

            final available = greenPointsController.availablePoints(scope);
            final earnedMonth = greenPointsController.earnedThisMonth(scope);
            final redeemed = greenPointsController.redeemedPoints(scope);
            final rewards = greenPointsController.rewardsForScope(scope);
            final transactions = greenPointsController.transactionsFor(scope);
            final redemptions = greenPointsController.redemptionsFor(scope);
            final challenges = greenPointsController.challengesFor(scope);
            final achievements = greenPointsController.achievementsFor(scope);
            final leaderboard = greenPointsController.leaderboardFor(scope);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                GlCard(
                  backgroundColor: AppColors.charcoal,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          GlStatusBadge(
                            label: scope.title.toUpperCase(),
                            tone: GlBadgeTone.mustard,
                          ),
                          GlStatusBadge(
                            label: scope == GreenWalletScope.household
                                ? 'Personal Impact'
                                : org.name,
                            tone: GlBadgeTone.ivory,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      Text(
                        scope == GreenWalletScope.household
                            ? 'Green Points & Rewards'
                            : 'Organisation Green Rewards',
                        style: AppTypography.heading(
                          fontSize: Responsive.isMobile(context) ? 26 : 34,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Points are awarded only after verified collection handovers, completed material recovery, and milestone challenges.',
                        style: AppTypography.body(color: AppColors.ivory)
                            .copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // Wallet KPI Cards
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = Responsive.isMobile(context) ? 1 : 3;
                    const gap = AppTokens.spaceMd;
                    final w = (constraints.maxWidth - gap * (cols - 1)) / cols;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        SizedBox(
                          width: w,
                          child: _WalletStatCard(
                            key: const Key('wallet_available_points'),
                            label: 'Total Available Points',
                            value: '$available pts',
                            accent: AppColors.vermilion,
                            subtitle: scope.subtitle,
                          ),
                        ),
                        SizedBox(
                          width: w,
                          child: _WalletStatCard(
                            key: const Key('wallet_earned_month'),
                            label: 'Earned This Month',
                            value: '+$earnedMonth pts',
                            accent: AppColors.mustard,
                            subtitle: 'From verified events',
                          ),
                        ),
                        SizedBox(
                          width: w,
                          child: _WalletStatCard(
                            key: const Key('wallet_redeemed_points'),
                            label: 'Points Redeemed',
                            value: '$redeemed pts',
                            accent: AppColors.rose,
                            subtitle: '${redemptions.length} demo redemptions',
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppTokens.spaceXl),

                // Rewards Marketplace
                RewardsMarketplaceSection(
                  rewards: rewards,
                  availablePoints: available,
                  onRedeem: (reward) => _handleRedeem(context, scope, reward),
                ),
                const SizedBox(height: AppTokens.spaceXl),

                // Challenges, Achievements & Leaderboard
                ChallengesAndImpactSection(
                  scope: scope,
                  challenges: challenges,
                  achievements: achievements,
                  leaderboard: leaderboard,
                  isChallengeClaimed: (id) =>
                      greenPointsController.isChallengeClaimed(scope, id),
                  onClaimChallenge: (c) =>
                      _handleClaimChallenge(context, scope, c),
                ),
                const SizedBox(height: AppTokens.spaceXl),

                // Transactions & Redemption History
                _LedgerAndHistorySection(
                  transactions: transactions,
                  redemptions: redemptions,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _WalletStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;
  final String subtitle;

  const _WalletStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.accent,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTypography.metric(fontSize: 32, color: accent),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _LedgerAndHistorySection extends StatelessWidget {
  final List<PointsTransaction> transactions;
  final List<RewardRedemptionRecord> redemptions;

  const _LedgerAndHistorySection({
    required this.transactions,
    required this.redemptions,
  });

  String _formatDate(DateTime dt) => '${dt.day}/${dt.month}/${dt.year}';

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final txnCard = GlCard(
      key: const Key('rewards_transactions_card'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'POINTS LEDGER',
            style: AppTypography.eyebrow(color: AppColors.vermilion),
          ),
          const SizedBox(height: 6),
          Text(
            'Recent Points Transactions',
            style: AppTypography.subheading(fontSize: 20),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          if (transactions.isEmpty)
            Text(
              'No points transactions recorded yet.',
              style: AppTypography.body(color: AppColors.charcoalMuted),
            )
          else
            for (final txn in transactions.take(6)) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            txn.title,
                            style: AppTypography.label(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${txn.subtitle} • ${_formatDate(txn.timestamp)}',
                            style: AppTypography.body(
                              color: AppColors.charcoalMuted,
                            ).copyWith(fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      txn.pointsDelta >= 0
                          ? '+${txn.pointsDelta} pts'
                          : '${txn.pointsDelta} pts',
                      style: AppTypography.label(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: txn.pointsDelta >= 0
                            ? AppColors.charcoal
                            : AppColors.vermilion,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle),
            ],
        ],
      ),
    );

    final redemptionCard = GlCard(
      key: const Key('rewards_redemption_history_card'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'REDEMPTION HISTORY',
            style: AppTypography.eyebrow(color: AppColors.rose),
          ),
          const SizedBox(height: 6),
          Text(
            'Redeemed Rewards (Demo)',
            style: AppTypography.subheading(fontSize: 20),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          if (redemptions.isEmpty)
            Text(
              'No rewards redeemed yet. Pick a reward above to test demo redemption.',
              style: AppTypography.body(color: AppColors.charcoalMuted),
            )
          else
            for (final rec in redemptions) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rec.rewardTitle,
                            style: AppTypography.label(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Ref: ${rec.demoReferenceCode} • ${_formatDate(rec.redeemedAt)}',
                            style: AppTypography.body(
                              color: AppColors.charcoalMuted,
                            ).copyWith(fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    GlStatusBadge(
                      label: '-${rec.pointsSpent} pts',
                      tone: GlBadgeTone.blush,
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle),
            ],
        ],
      ),
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: txnCard),
          const SizedBox(width: AppTokens.spaceLg),
          Expanded(child: redemptionCard),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        txnCard,
        const SizedBox(height: AppTokens.spaceLg),
        redemptionCard,
      ],
    );
  }
}
