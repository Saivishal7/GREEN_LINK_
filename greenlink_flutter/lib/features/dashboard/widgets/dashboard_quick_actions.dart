import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/dashboard_models.dart';

/// Quick action strip tailored to the active organisation's capabilities.
class DashboardQuickActions extends StatelessWidget {
  final List<DashboardQuickAction> actions;

  const DashboardQuickActions({
    super.key,
    required this.actions,
  });

  void _handleAction(BuildContext context, DashboardQuickAction action) {
    if (action.targetRoute != null) {
      context.go(action.targetRoute!);
      return;
    }
    if (action.demoFeedbackMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(action.demoFeedbackMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: actions.length.clamp(1, 4),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'QUICK ACTIONS',
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12.5),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        LayoutBuilder(
          builder: (context, constraints) {
            const gap = AppTokens.spaceMd;
            final cardWidth =
                (constraints.maxWidth - gap * (columns - 1)) / columns;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final action in actions)
                  SizedBox(
                    width: cardWidth,
                    child: GlCard(
                      backgroundColor: AppColors.ivorySubtle,
                      padding: const EdgeInsets.all(AppTokens.spaceMd),
                      onTap: () => _handleAction(context, action),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius:
                                  BorderRadius.circular(AppTokens.radiusSm),
                              border: Border.all(
                                color: AppColors.charcoal,
                                width: 1.2,
                              ),
                            ),
                            child: Icon(
                              action.icon,
                              size: 18,
                              color: AppColors.vermilion,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  action.label,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.label(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  action.subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.body(
                                    color: AppColors.charcoalMuted,
                                  ).copyWith(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: AppColors.charcoal,
                          ),
                        ],
                      ),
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

