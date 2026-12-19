import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/dashboard_models.dart';

/// Operational material flow chart (with 7D/30D/90D period switcher) paired with
/// a filterable operational activity feed.
class OperationalInsightsSection extends StatefulWidget {
  final Map<OperationalChartPeriod, List<OperationalFlowPoint>> chartSeries;
  final List<DashboardActivityItem> activities;

  const OperationalInsightsSection({
    super.key,
    required this.chartSeries,
    required this.activities,
  });

  @override
  State<OperationalInsightsSection> createState() =>
      _OperationalInsightsSectionState();
}

class _OperationalInsightsSectionState
    extends State<OperationalInsightsSection> {
  OperationalChartPeriod _period = OperationalChartPeriod.days7;
  String _activityFilter = 'All';

  static const _filters = [
    'All',
    'Collection',
    'Segregation',
    'Recovery',
    'Marketplace',
    'Admin',
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final points = widget.chartSeries[_period] ?? const [];
    final filteredActivities = _activityFilter == 'All'
        ? widget.activities
        : widget.activities
            .where((a) => a.category == _activityFilter)
            .toList();

    return isDesktop
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: _FlowChartCard(
                  points: points,
                  period: _period,
                  onPeriodChanged: (p) => setState(() => _period = p),
                ),
              ),
              const SizedBox(width: AppTokens.spaceLg),
              Expanded(
                flex: 5,
                child: _ActivityFeedCard(
                  activities: filteredActivities,
                  selectedFilter: _activityFilter,
                  onFilterChanged: (f) => setState(() => _activityFilter = f),
                ),
              ),
            ],
          )
        : Column(
            children: [
              _FlowChartCard(
                points: points,
                period: _period,
                onPeriodChanged: (p) => setState(() => _period = p),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              _ActivityFeedCard(
                activities: filteredActivities,
                selectedFilter: _activityFilter,
                onFilterChanged: (f) => setState(() => _activityFilter = f),
              ),
            ],
          );
  }
}

class _FlowChartCard extends StatelessWidget {
  final List<OperationalFlowPoint> points;
  final OperationalChartPeriod period;
  final ValueChanged<OperationalChartPeriod> onPeriodChanged;

  const _FlowChartCard({
    required this.points,
    required this.period,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    final maxValue = points.fold<double>(
      1.0,
      (prev, p) => p.primaryValue > prev ? p.primaryValue : prev,
    );

    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MATERIAL FLOW & RECOVERY (TONNES)',
                    style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 10),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Operational Throughput',
                    style: AppTypography.subheading(fontSize: 20),
                  ),
                ],
              ),
              Wrap(
                spacing: 6,
                children: [
                  for (final p in OperationalChartPeriod.values)
                    ChoiceChip(
                      key: Key('chart_period_${p.label}'),
                      label: Text(p.label),
                      selected: p == period,
                      selectedColor: AppColors.charcoal,
                      backgroundColor: AppColors.ivory,
                      labelStyle: AppTypography.label(
                        fontSize: 12,
                        color: p == period
                            ? AppColors.white
                            : AppColors.charcoal,
                      ),
                      side: const BorderSide(color: AppColors.charcoal),
                      onSelected: (_) => onPeriodChanged(p),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          SizedBox(
            height: 190,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final point in points)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${point.primaryValue}T',
                            style: AppTypography.body(
                              color: AppColors.charcoalMuted,
                            ).copyWith(fontSize: 10),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Flexible(
                                    child: FractionallySizedBox(
                                      heightFactor:
                                          (point.primaryValue / maxValue)
                                              .clamp(0.1, 1.0),
                                      child: Container(
                                        width: 14,
                                        decoration: BoxDecoration(
                                          color: AppColors.vermilion,
                                          borderRadius:
                                              BorderRadius.circular(2),
                                          border: Border.all(
                                            color: AppColors.charcoal,
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: FractionallySizedBox(
                                      heightFactor:
                                          (point.secondaryValue / maxValue)
                                              .clamp(0.08, 1.0),
                                      child: Container(
                                        width: 14,
                                        decoration: BoxDecoration(
                                          color: AppColors.mustard,
                                          borderRadius:
                                              BorderRadius.circular(2),
                                          border: Border.all(
                                            color: AppColors.charcoal,
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            point.label,
                            style: AppTypography.label(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const Divider(color: AppColors.borderSubtle),
          const SizedBox(height: AppTokens.spaceSm),
          Wrap(
            spacing: AppTokens.spaceLg,
            runSpacing: 6,
            children: const [
              _LegendItem(color: AppColors.vermilion, label: 'Material Intake'),
              _LegendItem(
                color: AppColors.mustard,
                label: 'Recovered / Completed',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: AppColors.charcoal, width: 1),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: AppTypography.body(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

class _ActivityFeedCard extends StatelessWidget {
  final List<DashboardActivityItem> activities;
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const _ActivityFeedCard({
    required this.activities,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'RECENT OPERATIONS',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: 2),
          Text(
            'Activity Overview',
            style: AppTypography.subheading(fontSize: 20),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final filter in _OperationalInsightsSectionState._filters)
                ChoiceChip(
                  key: Key('activity_filter_$filter'),
                  label: Text(filter),
                  selected: filter == selectedFilter,
                  selectedColor: AppColors.charcoal,
                  backgroundColor: AppColors.ivory,
                  labelStyle: AppTypography.label(
                    fontSize: 11,
                    color: filter == selectedFilter
                        ? AppColors.white
                        : AppColors.charcoal,
                  ),
                  side: const BorderSide(color: AppColors.charcoal),
                  onSelected: (_) => onFilterChanged(filter),
                ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          if (activities.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppTokens.spaceLg),
              child: Text(
                'No simulated activities match this filter.',
                style: AppTypography.body(color: AppColors.charcoalMuted),
              ),
            )
          else
            for (int i = 0; i < activities.length; i++) ...[
              _ActivityTile(item: activities[i]),
              if (i < activities.length - 1)
                const Divider(color: AppColors.borderSubtle),
            ],
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final DashboardActivityItem item;

  const _ActivityTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              GlStatusBadge(label: item.statusLabel, tone: item.statusTone),
              Text(
                item.timestamp,
                style: AppTypography.body(color: AppColors.charcoalSoft)
                    .copyWith(fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            item.title,
            style: AppTypography.label(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.detail,
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

