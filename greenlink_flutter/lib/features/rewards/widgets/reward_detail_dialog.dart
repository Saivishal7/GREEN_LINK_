import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/rewards_models.dart';

class RewardDetailDialog extends StatelessWidget {
  final RewardItem reward;
  final int availablePoints;
  final VoidCallback onRedeem;

  const RewardDetailDialog({
    super.key,
    required this.reward,
    required this.availablePoints,
    required this.onRedeem,
  });

  static Future<void> show(
    BuildContext context, {
    required RewardItem reward,
    required int availablePoints,
    required VoidCallback onRedeem,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => RewardDetailDialog(
        reward: reward,
        availablePoints: availablePoints,
        onRedeem: onRedeem,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canAfford = availablePoints >= reward.pointsRequired;
    final needed = (reward.pointsRequired - availablePoints).clamp(0, 999999);

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Editorial illustration banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                decoration: BoxDecoration(
                  color: reward.accentColor,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(color: AppColors.charcoal, width: 1.5),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius:
                            BorderRadius.circular(AppTokens.radiusSm),
                        border:
                            Border.all(color: AppColors.charcoal, width: 1.5),
                      ),
                      child: Icon(
                        reward.icon,
                        size: 28,
                        color: AppColors.charcoal,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            reward.category.label.toUpperCase(),
                            style: AppTypography.eyebrow(
                              color: reward.accentColor == AppColors.mustard
                                  ? AppColors.charcoal
                                  : AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            reward.partnerName,
                            style: AppTypography.subheading(
                              fontSize: 18,
                              color: reward.accentColor == AppColors.mustard
                                  ? AppColors.charcoal
                                  : AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  GlStatusBadge(
                    label: '${reward.pointsRequired} pts',
                    tone: GlBadgeTone.mustard,
                  ),
                  GlStatusBadge(
                    label: reward.availabilityLabel,
                    tone: GlBadgeTone.ivory,
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                reward.title,
                style: AppTypography.subheading(fontSize: 22),
              ),
              const SizedBox(height: 8),
              Text(
                reward.fullDescription,
                style: AppTypography.body(color: AppColors.charcoalMuted),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.ivory,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(color: AppColors.charcoal),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      canAfford
                          ? 'Eligible • You have $availablePoints pts available'
                          : 'Need $needed more pts (balance: $availablePoints pts)',
                      style: AppTypography.label(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: canAfford
                            ? AppColors.charcoal
                            : AppColors.vermilion,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reward.termsNote,
                      style: AppTypography.body(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GlButton(
                    label: 'Close',
                    variant: GlButtonVariant.outline,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 10),
                  GlButton(
                    key: Key('reward_detail_redeem_${reward.id}'),
                    label: canAfford ? 'Redeem (Demo)' : 'Need $needed pts',
                    onPressed: canAfford && reward.isAvailable
                        ? () {
                            Navigator.of(context).pop();
                            onRedeem();
                          }
                        : null,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

