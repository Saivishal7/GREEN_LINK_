import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/dashboard_models.dart';

/// Renders capability-specific operational modules.
///
/// Multi-capability organisations automatically receive a combined view of all
/// modules matching their active capabilities.
class CapabilityModulesSection extends StatelessWidget {
  final List<CapabilityModuleData> modules;

  const CapabilityModulesSection({
    super.key,
    required this.modules,
  });

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 1,
      desktop: modules.length > 1 ? 2 : 1,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CAPABILITY MODULES (${modules.length})',
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12.5),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        LayoutBuilder(
          builder: (context, constraints) {
            const gap = AppTokens.spaceLg;
            final cardWidth =
                (constraints.maxWidth - gap * (columns - 1)) / columns;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final module in modules)
                  SizedBox(
                    width: cardWidth,
                    child: _CapabilityModuleCard(module: module),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _CapabilityModuleCard extends StatelessWidget {
  final CapabilityModuleData module;

  const _CapabilityModuleCard({required this.module});

  @override
  Widget build(BuildContext context) {
    final darkHeader = module.accentColor == AppColors.charcoal ||
        module.accentColor == AppColors.vermilion ||
        module.accentColor == AppColors.rose;
    final headerInk = darkHeader ? AppColors.white : AppColors.charcoal;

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
              color: module.accentColor,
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
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                Text(
                  module.capabilityName.toUpperCase(),
                  style: AppTypography.eyebrow(color: headerInk),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.charcoal, width: 1),
                  ),
                  child: Text(
                    module.eyebrow.toUpperCase(),
                    style: AppTypography.eyebrow().copyWith(fontSize: 12),
                  ),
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
                  module.title,
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: 4),
                Text(
                  module.summary,
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 13),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                for (int i = 0; i < module.records.length; i++) ...[
                  _RecordRow(record: module.records[i]),
                  if (i < module.records.length - 1)
                    const Divider(color: AppColors.borderSubtle),
                ],
                const SizedBox(height: AppTokens.spaceMd),
                GlButton(
                  label: module.actionLabel,
                  variant: GlButtonVariant.outline,
                  icon: Icons.arrow_forward,
                  onPressed: () => context.go(module.targetRoute),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordRow extends StatelessWidget {
  final CapabilityRecordItem record;

  const _RecordRow({required this.record});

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
              Text(
                record.code,
                style: AppTypography.eyebrow(color: AppColors.vermilion)
                    .copyWith(fontSize: 12),
              ),
              GlStatusBadge(
                label: record.statusLabel,
                tone: record.statusTone,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.title,
                      style: AppTypography.label(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      record.subtitle,
                      style: AppTypography.body(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                record.metric,
                style: AppTypography.metric(fontSize: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

