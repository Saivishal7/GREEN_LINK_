import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../data/business_model_data.dart';
import '../models/business_model_models.dart';

/// Responsive comparison of GreenLink's proposed organisation subscription plans.
class SubscriptionPlansSection extends StatelessWidget {
  const SubscriptionPlansSection({super.key});

  @override
  Widget build(BuildContext context) {
    final plans = BusinessModelData.subscriptionPlans;
    final isDesktop = Responsive.isDesktop(context);

    return ResponsiveContainer(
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
            eyebrow: 'Proposed Subscription Tiers',
            badgeTone: GlBadgeTone.mustard,
            title: 'Predictable SaaS plans built for circular-economy scale.',
            subtitle:
                'Pricing below is proposed for demonstration purposes. No live billing or payment processing is active.',
          ),
          const SizedBox(height: AppTokens.spaceXl),
          if (isDesktop)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (int i = 0; i < plans.length; i++) ...[
                    Expanded(child: _PlanCard(plan: plans[i])),
                    if (i < plans.length - 1)
                      const SizedBox(width: AppTokens.spaceLg),
                  ],
                ],
              ),
            )
          else
            Column(
              children: [
                for (int i = 0; i < plans.length; i++) ...[
                  _PlanCard(plan: plans[i]),
                  if (i < plans.length - 1)
                    const SizedBox(height: AppTokens.spaceLg),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final SubscriptionPlanModel plan;

  const _PlanCard({required this.plan});

  void _showDemoPlanDialog(BuildContext context) {
    GlDialog.show(
      context,
      title: '${plan.name} Plan (Demo Preview)',
      message:
          'This is a demonstration interaction showing the proposed ${plan.name} tier (${plan.priceLabel} ${plan.billingPeriod}). No payment gateway or live billing is connected.',
      confirmLabel: 'Got it',
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPro = plan.isRecommended;
    final isEnterprise = plan.id == 'enterprise';

    final cardBg = isEnterprise ? AppColors.charcoal : AppColors.white;
    final primaryInk = isEnterprise ? AppColors.ivory : AppColors.charcoal;
    final mutedInk = isEnterprise
        ? AppColors.ivory.withValues(alpha: 0.78)
        : AppColors.charcoalMuted;

    return GlCard(
      backgroundColor: cardBg,
      borderWidth: isPro ? AppTokens.borderThick : AppTokens.borderStandard,
      borderColor: isPro ? AppColors.vermilion : AppColors.charcoal,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  plan.name,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.eyebrow(
                    color: isPro
                        ? AppColors.vermilion
                        : (isEnterprise
                            ? AppColors.mustard
                            : AppColors.charcoal),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (isPro)
                const GlStatusBadge(
                  label: 'Recommended',
                  tone: GlBadgeTone.vermilion,
                )
              else
                const GlStatusBadge(
                  label: 'Proposed',
                  tone: GlBadgeTone.ivory,
                ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 6,
            children: [
              Text(
                plan.priceLabel,
                style: AppTypography.metric(fontSize: 40, color: primaryInk),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  plan.billingPeriod,
                  style: AppTypography.body(color: mutedInk)
                      .copyWith(fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            plan.tagline,
            style: AppTypography.body(color: mutedInk),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          Divider(
            color: isEnterprise
                ? AppColors.ivory.withValues(alpha: 0.25)
                : AppColors.borderSubtle,
          ),
          const SizedBox(height: AppTokens.spaceMd),
          for (final feature in plan.features) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 18,
                    color: isPro
                        ? AppColors.vermilion
                        : (isEnterprise
                            ? AppColors.mustard
                            : AppColors.charcoal),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feature,
                      style: AppTypography.body(color: primaryInk)
                          .copyWith(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (Responsive.isDesktop(context)) const Spacer(),
          const SizedBox(height: AppTokens.spaceMd),
          GlButton(
            label: plan.ctaLabel,
            variant: isPro
                ? GlButtonVariant.primary
                : (isEnterprise
                    ? GlButtonVariant.outline
                    : GlButtonVariant.secondary),
            fullWidth: true,
            onPressed: () => _showDemoPlanDialog(context),
          ),
        ],
      ),
    );
  }
}

