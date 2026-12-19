import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../organisations/models/organisation_models.dart';
import '../services/admin_intelligence_controller.dart';

class AdminVerificationPage extends StatelessWidget {
  const AdminVerificationPage({super.key});

  GlBadgeTone _toneFor(VerificationStatus status) {
    return switch (status) {
      VerificationStatus.verified => GlBadgeTone.mustard,
      VerificationStatus.underReview => GlBadgeTone.blush,
      VerificationStatus.actionRequired => GlBadgeTone.vermilion,
      VerificationStatus.notSubmitted => GlBadgeTone.ivory,
    };
  }

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('admin_verification_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: adminIntelligenceController,
          builder: (context, _) {
            final items = adminIntelligenceController.organisationVerifications;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: const GlSectionHeader(
                        eyebrow: 'KYB & Compliance • Admin Governance',
                        badgeTone: GlBadgeTone.mustard,
                        title: 'Organisation Verification Queue',
                        subtitle:
                            'Review organisation capabilities and compliance status. Existing organisation verification workflow remains preserved.',
                      ),
                    ),
                    GlButton(
                      label: 'Open Org Workspace',
                      variant: GlButtonVariant.outline,
                      onPressed: () => context.go(AppRoutes.organisations),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                for (final item in items)
                  Container(
                    key: Key('admin_verify_org_${item.orgId}'),
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 12),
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
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              item.organisationName,
                              style: AppTypography.subheading(fontSize: 19),
                            ),
                            GlStatusBadge(
                              key: Key('admin_verify_status_${item.orgId}'),
                              label: item.status.label,
                              tone: _toneFor(item.status),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.city} • Capabilities: ${item.capabilities.join(', ')}',
                          style: AppTypography.body(
                            color: AppColors.charcoalMuted,
                          ).copyWith(fontSize: 13.5),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (item.status != VerificationStatus.verified)
                              GlButton(
                                key: Key('admin_approve_org_${item.orgId}'),
                                label: 'Approve Verification',
                                onPressed: () => adminIntelligenceController
                                    .updateOrgVerification(
                                  item.perspective,
                                  VerificationStatus.verified,
                                ),
                              ),
                            if (item.status != VerificationStatus.underReview)
                              GlButton(
                                label: 'Mark Under Review',
                                variant: GlButtonVariant.outline,
                                onPressed: () => adminIntelligenceController
                                    .updateOrgVerification(
                                  item.perspective,
                                  VerificationStatus.underReview,
                                ),
                              ),
                            if (item.status !=
                                VerificationStatus.actionRequired)
                              GlButton(
                                label: 'Request Action',
                                variant: GlButtonVariant.outline,
                                onPressed: () => adminIntelligenceController
                                    .updateOrgVerification(
                                  item.perspective,
                                  VerificationStatus.actionRequired,
                                ),
                              ),
                          ],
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

