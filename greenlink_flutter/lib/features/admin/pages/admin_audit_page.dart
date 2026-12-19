import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../services/admin_intelligence_controller.dart';

class AdminAuditPage extends StatelessWidget {
  const AdminAuditPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('admin_audit_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: adminIntelligenceController,
          builder: (context, _) {
            final entries = adminIntelligenceController.auditLog;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlSectionHeader(
                  eyebrow: 'Governance Trail • Demo Log',
                  badgeTone: GlBadgeTone.ivory,
                  title: 'Admin Audit Activity',
                  subtitle:
                      'Chronological log of admin investigation decisions and organisation verification actions.',
                ),
                const SizedBox(height: AppTokens.spaceLg),
                for (final entry in entries)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.charcoal, width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          alignment: WrapAlignment.spaceBetween,
                          children: [
                            Text(
                              '${entry.id} • ${entry.action}',
                              style: AppTypography.label(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.vermilion,
                              ),
                            ),
                            Text(
                              '${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year}',
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 12.5),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          entry.summary,
                          style: AppTypography.body(color: AppColors.charcoal),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Actor: ${entry.actor} • Target: ${entry.targetId}',
                          style: AppTypography.body(
                            color: AppColors.charcoalMuted,
                          ).copyWith(fontSize: 12.5),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

