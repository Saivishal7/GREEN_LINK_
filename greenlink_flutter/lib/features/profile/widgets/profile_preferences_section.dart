import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/profile_models.dart';

/// Account-level preferences (language, email digest, notification alerts, theme preview).
class ProfilePreferencesSection extends StatelessWidget {
  final UserProfileModel profile;
  final ValueChanged<UserProfileModel> onChanged;

  const ProfilePreferencesSection({
    super.key,
    required this.profile,
    required this.onChanged,
  });

  static const List<String> _languages = [
    'English (India)',
    'Hindi',
    'Tamil',
    'Marathi',
  ];

  static const List<String> _themePreviews = [
    'Warm Ivory Editorial (Default)',
    'High-Contrast Charcoal (Preview)',
  ];

  @override
  Widget build(BuildContext context) {
    return GlCard(
      key: const Key('profile_preferences_card'),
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
                'Account Preferences',
                style: AppTypography.subheading(fontSize: 20),
              ),
              const GlStatusBadge(
                label: 'Personal Scope • Demo',
                tone: GlBadgeTone.ivory,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Manage your personal alert channels, language, and interface preference.',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          DropdownButtonFormField<String>(
            key: const Key('profile_language_dropdown'),
            initialValue: profile.language,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Language Preference'),
            items: [
              for (final lang in _languages)
                DropdownMenuItem(value: lang, child: Text(lang)),
            ],
            onChanged: (v) {
              if (v != null) {
                onChanged(profile.copyWith(language: v));
              }
            },
          ),
          const SizedBox(height: AppTokens.spaceMd),
          DropdownButtonFormField<String>(
            key: const Key('profile_theme_dropdown'),
            initialValue: profile.themePreference,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Theme Preference (Demo Preview)',
            ),
            items: [
              for (final theme in _themePreviews)
                DropdownMenuItem(value: theme, child: Text(theme)),
            ],
            onChanged: (v) {
              if (v != null) {
                onChanged(profile.copyWith(themePreference: v));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Theme preference saved for this Demo Mode session.',
                    ),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Material(
            type: MaterialType.transparency,
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: AppColors.vermilion,
                  title: Text(
                    'In-app workspace notifications',
                    style: AppTypography.label(fontSize: 14),
                  ),
                  subtitle: Text(
                    'Receive real-time alerts in the AppShell notification centre.',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 12),
                  ),
                  value: profile.pushNotificationsEnabled,
                  onChanged: (v) =>
                      onChanged(profile.copyWith(pushNotificationsEnabled: v)),
                ),
                const Divider(color: AppColors.borderSubtle),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: AppColors.vermilion,
                  title: Text(
                    'Daily email digest for assigned pickups & RFQs',
                    style: AppTypography.label(fontSize: 14),
                  ),
                  value: profile.emailDigestEnabled,
                  onChanged: (v) =>
                      onChanged(profile.copyWith(emailDigestEnabled: v)),
                ),
                const Divider(color: AppColors.borderSubtle),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: AppColors.vermilion,
                  title: Text(
                    'Weekly circular compliance & recovery summary',
                    style: AppTypography.label(fontSize: 14),
                  ),
                  value: profile.weeklyComplianceSummary,
                  onChanged: (v) => onChanged(
                    profile.copyWith(weeklyComplianceSummary: v),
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

