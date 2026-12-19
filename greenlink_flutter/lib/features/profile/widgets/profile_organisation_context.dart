import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../../organisations/models/organisation_models.dart';

/// Displays active organisation context, member permission, capabilities, and Demo Mode switcher.
class ProfileOrganisationContext extends StatelessWidget {
  final DemoOrganisationContext organisation;
  final OrganisationPermission memberRole;
  final DemoStakeholderPerspective activePerspective;

  const ProfileOrganisationContext({
    super.key,
    required this.organisation,
    required this.memberRole,
    required this.activePerspective,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      key: const Key('profile_org_context_card'),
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
                'Organisation Context',
                style: AppTypography.subheading(fontSize: 20),
              ),
              GlStatusBadge(
                label: organisation.isVerified
                    ? 'KYB Verified'
                    : 'Verification Pending',
                tone: organisation.isVerified
                    ? GlBadgeTone.mustard
                    : GlBadgeTone.rose,
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            organisation.name,
            style: AppTypography.subheading(fontSize: 18),
          ),
          const SizedBox(height: 2),
          Text(
            '${organisation.city} • ${organisation.roleSummary}',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            'MEMBER PERMISSION LEVEL',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 6),
          GlStatusBadge(
            label: memberRole.label,
            tone: GlBadgeTone.charcoal,
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            'ORGANISATION CAPABILITIES',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final cap in organisation.capabilities)
                GlStatusBadge(label: cap, tone: GlBadgeTone.ivory),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const Divider(),
          const SizedBox(height: AppTokens.spaceSm),
          DropdownButtonFormField<DemoStakeholderPerspective>(
            key: const Key('profile_switch_perspective_dropdown'),
            initialValue: activePerspective,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Switch Active Demo Organisation',
            ),
            items: [
              for (final p in DemoStakeholderPerspective.values)
                DropdownMenuItem(value: p, child: Text(p.label)),
            ],
            onChanged: (p) {
              if (p != null) {
                demoSessionController.switchPerspective(p);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Switched organisation context to ${p.label}.'),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlButton(
            key: const Key('profile_open_org_btn'),
            label: 'Manage Organisation',
            variant: GlButtonVariant.outline,
            icon: Icons.apartment_rounded,
            onPressed: () => context.go(AppRoutes.organisations),
          ),
        ],
      ),
    );
  }
}

