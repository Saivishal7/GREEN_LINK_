import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

class _WorkflowStep {
  final String step;
  final String title;
  final String detail;
  final String outputTag;
  final Color blockColor;
  final Color inkColor;

  const _WorkflowStep({
    required this.step,
    required this.title,
    required this.detail,
    required this.outputTag,
    required this.blockColor,
    required this.inkColor,
  });
}

const _steps = [
  _WorkflowStep(
    step: '01',
    title: 'Collection & Geo-Dispatch',
    detail:
        'Providers log material batches and schedule pickups. Nearest verified collection partners are matched automatically.',
    outputTag: 'Chain-of-Custody ID',
    blockColor: AppColors.vermilion,
    inkColor: AppColors.white,
  ),
  _WorkflowStep(
    step: '02',
    title: 'Material Segregation',
    detail:
        'Facilities weigh, inspect, and sort incoming loads into clean material fractions across e-waste, tyres, wood, glass, and auto parts.',
    outputTag: 'Graded Batch Logs',
    blockColor: AppColors.mustard,
    inkColor: AppColors.charcoal,
  ),
  _WorkflowStep(
    step: '03',
    title: 'Repair & Refurbishment',
    detail:
        'Viable assemblies and electronics route to certified repairers first, preserving maximum embodied value.',
    outputTag: 'Life-Extension Cert',
    blockColor: AppColors.blush,
    inkColor: AppColors.charcoal,
  ),
  _WorkflowStep(
    step: '04',
    title: 'Material Recovery',
    detail:
        'Dismantlers and recyclers extract metals, polymers, cullet, and rubber crumb with recorded recovery yields.',
    outputTag: 'Verified Output Lots',
    blockColor: AppColors.rose,
    inkColor: AppColors.white,
  ),
];

/// Visualizes the 4-stage circular recovery workflow from intake to output.
class RecoveryWorkflowSection extends StatelessWidget {
  const RecoveryWorkflowSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return ResponsiveContainer(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value<double>(
          context,
          mobile: AppTokens.space2xl,
          tablet: AppTokens.space3xl,
          desktop: AppTokens.space4xl,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GlSectionHeader(
            eyebrow: 'How Recovery Works',
            badgeTone: GlBadgeTone.mustard,
            title: 'Structured transformation from discarded batch to industrial feedstock.',
            subtitle:
                'Every stage records custody, weight, and grade so materials never vanish into informal landfill streams.',
          ),
          const SizedBox(height: AppTokens.space2xl),
          if (isDesktop)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (int i = 0; i < _steps.length; i++) ...[
                    Expanded(child: _WorkflowCard(step: _steps[i])),
                    if (i < _steps.length - 1)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Center(
                          child: Icon(
                            Icons.arrow_forward,
                            color: AppColors.charcoal,
                            size: 20,
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            )
          else
            Column(
              children: [
                for (int i = 0; i < _steps.length; i++) ...[
                  _WorkflowCard(step: _steps[i]),
                  if (i < _steps.length - 1)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Icon(
                        Icons.arrow_downward,
                        color: AppColors.charcoal,
                        size: 20,
                      ),
                    ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _WorkflowCard extends StatelessWidget {
  final _WorkflowStep step;

  const _WorkflowCard({required this.step});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceLg,
              vertical: AppTokens.spaceMd,
            ),
            decoration: BoxDecoration(
              color: step.blockColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppTokens.radiusMd - 1.5),
              ),
              border: const Border(
                bottom: BorderSide(
                  color: AppColors.charcoal,
                  width: AppTokens.borderStandard,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  step.step,
                  style: AppTypography.metric(
                    fontSize: 34,
                    color: step.inkColor,
                  ),
                ),
                Icon(
                  Icons.north_east,
                  size: 18,
                  color: step.inkColor,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  step.detail,
                  style: AppTypography.body(color: AppColors.charcoalMuted),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.charcoal, width: 1),
                  ),
                  child: Text(
                    step.outputTag.toUpperCase(),
                    style: AppTypography.eyebrow().copyWith(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

