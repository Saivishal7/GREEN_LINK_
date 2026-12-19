import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/rewards_models.dart';

class ChallengesAndImpactSection extends StatelessWidget {
  final GreenWalletScope scope;
  final List<GreenChallenge> challenges;
  final List<GreenAchievement> achievements;
  final List<LeaderboardEntry> leaderboard;
  final bool Function(String challengeId) isChallengeClaimed;
  final ValueChanged<GreenChallenge> onClaimChallenge;

  const ChallengesAndImpactSection({
    super.key,
    required this.scope,
    required this.challenges,
    required this.achievements,
    required this.leaderboard,
    required this.isChallengeClaimed,
    required this.onClaimChallenge,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final challengesColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          scope == GreenWalletScope.household
              ? 'PERSONAL CHALLENGES & GOALS'
              : 'ORGANISATION & TEAM CHALLENGES',
          style: AppTypography.eyebrow(color: AppColors.vermilion),
        ),
        const SizedBox(height: 6),
        Text(
          scope == GreenWalletScope.household
              ? 'Weekly & Monthly Milestones'
              : 'Collective Diversion Milestones',
          style: AppTypography.subheading(fontSize: 22),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        for (final challenge in challenges) ...[
          _ChallengeCard(
            challenge: challenge,
            claimed: isChallengeClaimed(challenge.id),
            onClaim: () => onClaimChallenge(challenge),
          ),
          const SizedBox(height: AppTokens.spaceSm),
        ],
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          'ACHIEVEMENT BADGES',
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final ach in achievements)
              Container(
                width: 210,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ach.unlocked ? AppColors.white : AppColors.ivorySubtle,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(
                    color: ach.unlocked
                        ? AppColors.charcoal
                        : AppColors.borderSubtle,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          ach.icon,
                          size: 20,
                          color: ach.unlocked
                              ? AppColors.vermilion
                              : AppColors.charcoalMuted,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: GlStatusBadge(
                            label: ach.statusLabel,
                            tone: ach.unlocked
                                ? GlBadgeTone.mustard
                                : GlBadgeTone.ivory,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ach.title,
                      style: AppTypography.label(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ach.subtitle,
                      style: AppTypography.body(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 12.5),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );

    final leaderboardCard = GlCard(
      key: const Key('rewards_leaderboard_card'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            scope == GreenWalletScope.household
                ? 'COMMUNITY IMPACT RANKING'
                : 'TEAM & PARTNER LEADERBOARD',
            style: AppTypography.eyebrow(color: AppColors.rose),
          ),
          const SizedBox(height: 6),
          Text(
            scope == GreenWalletScope.household
                ? 'Monthly Neighbourhood Rank'
                : 'Monthly Organisation Rank',
            style: AppTypography.subheading(fontSize: 20),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          for (final entry in leaderboard) ...[
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: entry.isCurrentUser ? AppColors.ivory : AppColors.white,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(
                  color: entry.isCurrentUser
                      ? AppColors.vermilion
                      : AppColors.borderSubtle,
                  width: entry.isCurrentUser ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: entry.rank == 1
                        ? AppColors.mustard
                        : AppColors.charcoal,
                    child: Text(
                      '#${entry.rank}',
                      style: AppTypography.label(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: entry.rank == 1
                            ? AppColors.charcoal
                            : AppColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.name,
                          style: AppTypography.label(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          entry.subtitle,
                          style: AppTypography.body(
                            color: AppColors.charcoalMuted,
                          ).copyWith(fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${entry.points} pts',
                    style: AppTypography.metric(
                      fontSize: 18,
                      color: AppColors.vermilion,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: challengesColumn),
          const SizedBox(width: AppTokens.spaceLg),
          Expanded(flex: 2, child: leaderboardCard),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        challengesColumn,
        const SizedBox(height: AppTokens.spaceLg),
        leaderboardCard,
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final GreenChallenge challenge;
  final bool claimed;
  final VoidCallback onClaim;

  const _ChallengeCard({
    required this.challenge,
    required this.claimed,
    required this.onClaim,
  });

  @override
  Widget build(BuildContext context) {
    final progressText =
        '${challenge.currentProgress.toStringAsFixed(0)} / ${challenge.targetProgress.toStringAsFixed(0)} ${challenge.unitLabel}';

    return GlCard(
      key: Key('challenge_card_${challenge.id}'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(challenge.icon, size: 18, color: AppColors.vermilion),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      challenge.title,
                      style: AppTypography.label(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 6,
                children: [
                  GlStatusBadge(
                    label: challenge.period.label,
                    tone: GlBadgeTone.ivory,
                  ),
                  GlStatusBadge(
                    label: '+${challenge.bonusPoints} pts',
                    tone: GlBadgeTone.mustard,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            challenge.description,
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13.5),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: challenge.progressFraction,
            minHeight: 8,
            backgroundColor: AppColors.ivory,
            valueColor: AlwaysStoppedAnimation<Color>(
              challenge.isCompleted ? AppColors.vermilion : AppColors.charcoal,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                progressText,
                style: AppTypography.label(
                  fontSize: 13,
                  color: AppColors.charcoalMuted,
                ),
              ),
              if (claimed)
                const GlStatusBadge(
                  label: 'Bonus Claimed',
                  tone: GlBadgeTone.blush,
                )
              else if (challenge.isCompleted)
                GlButton(
                  key: Key('claim_challenge_${challenge.id}'),
                  label: 'Claim +${challenge.bonusPoints} pts',
                  onPressed: onClaim,
                )
              else
                const GlStatusBadge(
                  label: 'In Progress',
                  tone: GlBadgeTone.ivory,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
