import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/dashboard_models.dart';

/// Responsive operational metrics grid filtered to the organisation's
/// active capabilities.
class DashboardMetricsGrid extends StatelessWidget {
  final List<DashboardMetricItem> metrics;

  const DashboardMetricsGrid({
    super.key,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 4,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppTokens.spaceMd;
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final item in metrics)
              SizedBox(
                width: cardWidth,
                child: _MetricCard(item: item),
              ),
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  final DashboardMetricItem item;

  const _MetricCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: item.accentColor,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(color: AppColors.charcoal, width: 1.2),
                ),
                child: Icon(
                  item.icon,
                  size: 16,
                  color: (item.accentColor == AppColors.mustard)
                      ? AppColors.charcoal
                      : AppColors.white,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.capabilityTag,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            item.value,
            style: AppTypography.metric(fontSize: 36),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: AppTypography.label(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.deltaLabel,
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

