import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/organisation_models.dart';

class OrgOverviewTab extends StatelessWidget {
  final OrganisationProfileModel profile;
  final Set<OrganisationCapability> capabilities;
  final int memberCount;
  final int facilityCount;
  final VoidCallback onEditOrganisation;

  const OrgOverviewTab({
    super.key,
    required this.profile,
    required this.capabilities,
    required this.memberCount,
    required this.facilityCount,
    required this.onEditOrganisation,
  });

  GlBadgeTone _toneForVerification(VerificationStatus status) {
    return switch (status) {
      VerificationStatus.verified => GlBadgeTone.mustard,
      VerificationStatus.underReview => GlBadgeTone.blush,
      VerificationStatus.actionRequired => GlBadgeTone.vermilion,
      VerificationStatus.notSubmitted => GlBadgeTone.ivory,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppTokens.spaceMd,
                runSpacing: AppTokens.spaceMd,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.charcoal,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
                          border: Border.all(
                            color: AppColors.charcoal,
                            width: AppTokens.borderStandard,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            profile.initials,
                            style: AppTypography.subheading(
                              fontSize: 22,
                              color: AppColors.mustard,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppTokens.spaceMd),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.name,
                              style: AppTypography.subheading(fontSize: 22),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              profile.category,
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      GlStatusBadge(
                        label: profile.verificationStatus.label,
                        tone: _toneForVerification(profile.verificationStatus),
                      ),
                      GlButton(
                        key: const Key('org_edit_button'),
                        label: 'Edit Organisation',
                        variant: GlButtonVariant.outline,
                        icon: Icons.edit_outlined,
                        iconTrailing: false,
                        onPressed: onEditOrganisation,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(profile.description, style: AppTypography.bodyLarge()),
              const SizedBox(height: AppTokens.spaceLg),
              const Divider(color: AppColors.borderSubtle),
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                spacing: AppTokens.spaceXl,
                runSpacing: AppTokens.spaceMd,
                children: [
                  _StatChip(label: 'MEMBERS', value: '$memberCount'),
                  _StatChip(label: 'FACILITIES', value: '$facilityCount'),
                  _StatChip(
                    label: 'CAPABILITIES',
                    value: '${capabilities.length}',
                  ),
                  _StatChip(
                    label: 'REGISTERED',
                    value: profile.registeredDate,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        if (isDesktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _ContactDetailsCard(profile: profile)),
              const SizedBox(width: AppTokens.spaceLg),
              Expanded(child: _ActiveCapabilitiesCard(capabilities: capabilities)),
            ],
          )
        else
          Column(
            children: [
              _ContactDetailsCard(profile: profile),
              const SizedBox(height: AppTokens.spaceLg),
              _ActiveCapabilitiesCard(capabilities: capabilities),
            ],
          ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
        const SizedBox(height: 2),
        Text(value, style: AppTypography.metric(fontSize: 24)),
      ],
    );
  }
}

class _ContactDetailsCard extends StatelessWidget {
  final OrganisationProfileModel profile;

  const _ContactDetailsCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CONTACT & ADDRESS',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _InfoRow(label: 'Email', value: profile.email),
          _InfoRow(label: 'Phone', value: profile.phone),
          _InfoRow(label: 'Website', value: profile.website),
          _InfoRow(
            label: 'Address',
            value:
                '${profile.address}, ${profile.city}, ${profile.state} ${profile.pinCode}',
          ),
        ],
      ),
    );
  }
}

class _ActiveCapabilitiesCard extends StatelessWidget {
  final Set<OrganisationCapability> capabilities;

  const _ActiveCapabilitiesCard({required this.capabilities});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ACTIVE CAPABILITIES',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final cap in capabilities)
                GlStatusBadge(
                  label: cap.label,
                  tone: GlBadgeTone.blush,
                  icon: cap.icon,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 84,
            child: Text(
              label,
              style: AppTypography.label(
                fontSize: 12,
                color: AppColors.charcoalMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.body(color: AppColors.charcoal)
                  .copyWith(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

