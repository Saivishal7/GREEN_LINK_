import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/organisation_models.dart';

class OrgSettingsTab extends StatelessWidget {
  final OrganisationSettingsModel settings;
  final ValueChanged<OrganisationSettingsModel> onChanged;

  const OrgSettingsTab({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Text(
                'Organisation Preferences',
                style: AppTypography.subheading(fontSize: 22),
              ),
              const GlStatusBadge(
                label: 'Workspace Settings',
                tone: GlBadgeTone.ivory,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Preference toggles demonstrate coordination & notification options locally.',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.vermilion,
            title: Text(
              'Show organisation in Map Explorer',
              style: AppTypography.label(fontSize: 14),
            ),
            subtitle: Text(
              'Allow verified partners and buyers to discover active facilities.',
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 12),
            ),
            value: settings.showInMapExplorer,
            onChanged: (v) =>
                onChanged(settings.copyWith(showInMapExplorer: v)),
          ),
          const Divider(color: AppColors.borderSubtle),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.vermilion,
            title: Text(
              'Auto-accept verified collection requests',
              style: AppTypography.label(fontSize: 14),
            ),
            subtitle: Text(
              'Automatically queue matching requests within facility radius.',
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 12),
            ),
            value: settings.autoAcceptVerifiedPickups,
            onChanged: (v) =>
                onChanged(settings.copyWith(autoAcceptVerifiedPickups: v)),
          ),
          const Divider(color: AppColors.borderSubtle),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.vermilion,
            title: Text(
              'Email notifications for manifests & RFQs',
              style: AppTypography.label(fontSize: 14),
            ),
            value: settings.emailNotifications,
            onChanged: (v) =>
                onChanged(settings.copyWith(emailNotifications: v)),
          ),
          const Divider(color: AppColors.borderSubtle),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.vermilion,
            title: Text(
              'SMS alerts for dispatch & intake windows',
              style: AppTypography.label(fontSize: 14),
            ),
            value: settings.smsManifestAlerts,
            onChanged: (v) =>
                onChanged(settings.copyWith(smsManifestAlerts: v)),
          ),
          const Divider(color: AppColors.borderSubtle),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AppColors.vermilion,
            title: Text(
              'Weekly traceability digest',
              style: AppTypography.label(fontSize: 14),
            ),
            value: settings.weeklyTraceabilityDigest,
            onChanged: (v) =>
                onChanged(settings.copyWith(weeklyTraceabilityDigest: v)),
          ),
        ],
      ),
    );
  }
}

