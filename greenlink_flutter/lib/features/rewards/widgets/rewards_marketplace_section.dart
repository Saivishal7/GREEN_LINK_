import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/rewards_models.dart';
import 'reward_detail_dialog.dart';

class RewardsMarketplaceSection extends StatefulWidget {
  final List<RewardItem> rewards;
  final int availablePoints;
  final ValueChanged<RewardItem> onRedeem;

  const RewardsMarketplaceSection({
    super.key,
    required this.rewards,
    required this.availablePoints,
    required this.onRedeem,
  });

  @override
  State<RewardsMarketplaceSection> createState() =>
      _RewardsMarketplaceSectionState();
}

class _RewardsMarketplaceSectionState extends State<RewardsMarketplaceSection> {
  RewardCategory _selectedCategory = RewardCategory.all;

  @override
  Widget build(BuildContext context) {
    final filtered = widget.rewards.where((r) {
      if (_selectedCategory == RewardCategory.all) return true;
      return r.category == _selectedCategory;
    }).toList();

    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return Column(
      key: const Key('rewards_marketplace_section'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'REWARDS MARKETPLACE',
          style: AppTypography.eyebrow(color: AppColors.vermilion),
        ),
        const SizedBox(height: 6),
        Text(
          'Redeem Verified Green Points',
          style: AppTypography.subheading(fontSize: 24),
        ),
        const SizedBox(height: 6),
        Text(
          'Demo rewards catalogue across sustainable partners. Points are deducted in your local preview wallet; live voucher fulfilment connects via backend.',
          style: AppTypography.body(color: AppColors.charcoalMuted),
        ),
        const SizedBox(height: AppTokens.spaceMd),

        // Category Filter Chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in RewardCategory.values)
              ChoiceChip(
                key: Key('reward_cat_${category.name}'),
                avatar: Icon(
                  category.icon,
                  size: 16,
                  color: _selectedCategory == category
                      ? AppColors.white
                      : AppColors.charcoal,
                ),
                label: Text(category.label),
                selected: _selectedCategory == category,
                selectedColor: AppColors.charcoal,
                backgroundColor: AppColors.white,
                labelStyle: AppTypography.label(
                  fontSize: 13,
                  color: _selectedCategory == category
                      ? AppColors.white
                      : AppColors.charcoal,
                ),
                side: const BorderSide(color: AppColors.charcoal),
                onSelected: (_) => setState(() => _selectedCategory = category),
              ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceLg),

        if (filtered.isEmpty)
          GlCard(
            backgroundColor: AppColors.white,
            child: Text(
              'No rewards in this category for your current wallet scope.',
              style: AppTypography.body(color: AppColors.charcoalMuted),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = AppTokens.spaceMd;
              final cardWidth =
                  (constraints.maxWidth - gap * (columns - 1)) / columns;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final reward in filtered)
                    SizedBox(
                      width: cardWidth,
                      child: _RewardCard(
                        reward: reward,
                        availablePoints: widget.availablePoints,
                        onOpenDetails: () => RewardDetailDialog.show(
                          context,
                          reward: reward,
                          availablePoints: widget.availablePoints,
                          onRedeem: () => widget.onRedeem(reward),
                        ),
                        onRedeem: () => widget.onRedeem(reward),
                      ),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}

class _RewardCard extends StatelessWidget {
  final RewardItem reward;
  final int availablePoints;
  final VoidCallback onOpenDetails;
  final VoidCallback onRedeem;

  const _RewardCard({
    required this.reward,
    required this.availablePoints,
    required this.onOpenDetails,
    required this.onRedeem,
  });

  @override
  Widget build(BuildContext context) {
    final canAfford = availablePoints >= reward.pointsRequired;
    final needed = (reward.pointsRequired - availablePoints).clamp(0, 999999);
    final headerTextColor = reward.accentColor == AppColors.mustard
        ? AppColors.charcoal
        : AppColors.white;

    return GlCard(
      key: Key('reward_card_${reward.id}'),
      backgroundColor: AppColors.white,
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onOpenDetails,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Editorial visual illustration header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              decoration: BoxDecoration(
                color: reward.accentColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppTokens.radiusMd - 1),
                ),
                border: const Border(
                  bottom: BorderSide(color: AppColors.charcoal, width: 1.5),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                      border:
                          Border.all(color: AppColors.charcoal, width: 1.5),
                    ),
                    child: Icon(
                      reward.icon,
                      size: 22,
                      color: AppColors.charcoal,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reward.category.label.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.eyebrow(color: headerTextColor)
                              .copyWith(fontSize: 11),
                        ),
                        Text(
                          reward.partnerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.label(
                            fontSize: 13,
                            color: headerTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppTokens.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    alignment: WrapAlignment.spaceBetween,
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
                    style: AppTypography.subheading(fontSize: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    reward.shortDescription,
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  if (!canAfford)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        'Need $needed more pts to unlock',
                        key: Key('reward_need_${reward.id}'),
                        style: AppTypography.label(
                          fontSize: 13,
                          color: AppColors.vermilion,
                        ),
                      ),
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: GlButton(
                          key: Key('reward_redeem_btn_${reward.id}'),
                          label: canAfford ? 'Redeem' : 'Need $needed pts',
                          variant: canAfford
                              ? GlButtonVariant.primary
                              : GlButtonVariant.outline,
                          onPressed: reward.isAvailable ? onRedeem : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

