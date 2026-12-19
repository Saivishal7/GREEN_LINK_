import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../data/business_model_data.dart';
import '../models/business_model_models.dart';

/// Interactive lifecycle visualization highlighting branching recovery paths and
/// GreenLink revenue opportunities at each stage.
class RevenueLifecycleSection extends StatefulWidget {
  const RevenueLifecycleSection({super.key});

  @override
  State<RevenueLifecycleSection> createState() =>
      _RevenueLifecycleSectionState();
}

class _RevenueLifecycleSectionState extends State<RevenueLifecycleSection> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final stages = BusinessModelData.lifecycleStages;
    final selected = stages[_selectedIndex];
    final isDesktop = Responsive.isDesktop(context);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.blush,
        border: Border(
          top: BorderSide(
            color: AppColors.charcoal,
            width: AppTokens.borderStandard,
          ),
          bottom: BorderSide(
            color: AppColors.charcoal,
            width: AppTokens.borderStandard,
          ),
        ),
      ),
      child: ResponsiveContainer(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context),
          vertical: Responsive.value<double>(
            context,
            mobile: AppTokens.spaceXl,
            tablet: AppTokens.space2xl,
            desktop: AppTokens.space3xl,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlSectionHeader(
              eyebrow: 'Interactive Lifecycle',
              badgeTone: GlBadgeTone.charcoal,
              title: 'Select a stage to inspect branching value & revenue.',
              subtitle:
                  'Materials branch based on condition: functional units enter repair/refurbishment while non-functional streams enter dismantling and recycling.',
              subtitleColor: AppColors.charcoal,
            ),
            const SizedBox(height: AppTokens.spaceXl),
            // Stage selector strip
            Wrap(
              spacing: AppTokens.spaceSm,
              runSpacing: AppTokens.spaceSm,
              children: [
                for (int i = 0; i < stages.length; i++)
                  _StageChip(
                    stage: stages[i],
                    isSelected: i == _selectedIndex,
                    onTap: () => setState(() => _selectedIndex = i),
                  ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceLg),
            // Active stage detail + branching diagram
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: GlCard(
                key: ValueKey(selected.id),
                backgroundColor: AppColors.white,
                padding: EdgeInsets.all(
                  Responsive.isMobile(context)
                      ? AppTokens.spaceMd
                      : AppTokens.spaceLg,
                ),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 6,
                            child: _StageDetailColumn(stage: selected),
                          ),
                          const SizedBox(width: AppTokens.spaceXl),
                          Expanded(
                            flex: 4,
                            child: _BranchingPathCard(stage: selected),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _StageDetailColumn(stage: selected),
                          const SizedBox(height: AppTokens.spaceLg),
                          _BranchingPathCard(stage: selected),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StageChip extends StatelessWidget {
  final LifecycleStageModel stage;
  final bool isSelected;
  final VoidCallback onTap;

  const _StageChip({
    required this.stage,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.charcoal : AppColors.white,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: Border.all(
              color: AppColors.charcoal,
              width: AppTokens.borderStandard,
            ),
            boxShadow: isSelected ? AppTokens.hardShadowSm : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                stage.stepNumber,
                style: AppTypography.eyebrow(
                  color: isSelected ? AppColors.mustard : AppColors.vermilion,
                ).copyWith(fontSize: 12.5),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  stage.title,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.label(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? AppColors.white : AppColors.charcoal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StageDetailColumn extends StatelessWidget {
  final LifecycleStageModel stage;

  const _StageDetailColumn({required this.stage});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: stage.accentColor,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(color: AppColors.charcoal, width: 1.5),
              ),
              child: Icon(
                stage.icon,
                size: 20,
                color: (stage.accentColor == AppColors.blush ||
                        stage.accentColor == AppColors.mustard)
                    ? AppColors.charcoal
                    : AppColors.white,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'STAGE ${stage.stepNumber} • ${stage.subtitle.toUpperCase()}',
                    style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 12),
                  ),
                  Text(
                    stage.title,
                    style: AppTypography.subheading(fontSize: 24),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          'ACTIVITY',
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(stage.activity, style: AppTypography.bodyLarge()),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          'PARTICIPATING STAKEHOLDERS',
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in stage.stakeholders)
              GlStatusBadge(label: s, tone: GlBadgeTone.ivory),
          ],
        ),
      ],
    );
  }
}

class _BranchingPathCard extends StatelessWidget {
  final LifecycleStageModel stage;

  const _BranchingPathCard({required this.stage});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(
          color: AppColors.charcoal,
          width: AppTokens.borderStandard,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GlStatusBadge(
            label: 'Revenue Opportunity',
            tone: GlBadgeTone.mustard,
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            stage.revenueOpportunity,
            style: AppTypography.subheading(fontSize: 18),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            'WHO PAYS',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            stage.whoPays,
            style: AppTypography.label(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.vermilion,
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const Divider(color: AppColors.borderSubtle),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            stage.branchNote ??
                'Recovery Routing: Reusable components branch to Repair/Refurbishment; raw materials route to Dismantling/Recycling.',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
        ],
      ),
    );
  }
}

