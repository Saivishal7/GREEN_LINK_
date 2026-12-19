import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/organisation_models.dart';

class OrgCapabilitiesTab extends StatelessWidget {
  final Set<OrganisationCapability> selectedCapabilities;
  final ValueChanged<OrganisationCapability> onToggleCapability;

  const OrgCapabilitiesTab({
    super.key,
    required this.selectedCapabilities,
    required this.onToggleCapability,
  });

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 2,
    );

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
                spacing: 12,
                runSpacing: 8,
                children: [
                  Text(
                    'Organisation Capabilities (${selectedCapabilities.length} Active)',
                    style: AppTypography.subheading(fontSize: 22),
                  ),
                  const GlStatusBadge(
                    label: 'Simulated • Not Persisted',
                    tone: GlBadgeTone.mustard,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'GreenLink organisations can hold multiple capabilities simultaneously across the circular recovery lifecycle.',
                style: AppTypography.body(color: AppColors.charcoalMuted),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              LayoutBuilder(
                builder: (context, constraints) {
                  const gap = AppTokens.spaceMd;
                  final cardWidth =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;

                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final cap in OrganisationCapability.values)
                        SizedBox(
                          width: cardWidth,
                          child: _CapabilityCard(
                            capability: cap,
                            isActive: selectedCapabilities.contains(cap),
                            onToggle: () => onToggleCapability(cap),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CapabilityCard extends StatelessWidget {
  final OrganisationCapability capability;
  final bool isActive;
  final VoidCallback onToggle;

  const _CapabilityCard({
    required this.capability,
    required this.isActive,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: isActive ? AppColors.blush : AppColors.ivory,
      borderWidth: isActive ? AppTokens.borderThick : AppTokens.borderStandard,
      elevated: isActive,
      onTap: onToggle,
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isActive
                    ? Icons.check_box_rounded
                    : Icons.check_box_outline_blank_rounded,
                size: 20,
                color: isActive ? AppColors.vermilion : AppColors.charcoal,
              ),
              const SizedBox(width: 8),
              Icon(capability.icon, size: 17, color: AppColors.charcoal),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  capability.label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.label(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            capability.description,
            style: AppTypography.body(color: AppColors.charcoal)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: 6),
          Text(
            'Operations: ${capability.operationalInfo}',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

