import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../demo_session_controller.dart';
import '../models/demo_persona.dart';

/// Persistent high-contrast Demo Mode indicator bar with inline persona switcher
/// and Exit Demo action.
class DemoBanner extends StatelessWidget {
  final DemoSessionController controller;
  final VoidCallback onExitDemo;

  const DemoBanner({
    super.key,
    required this.controller,
    required this.onExitDemo,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (!controller.isDemoActive) return const SizedBox.shrink();

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? AppTokens.spaceMd : AppTokens.spaceLg,
            vertical: 8,
          ),
          decoration: const BoxDecoration(
            color: AppColors.ivorySubtle,
            border: Border(
              bottom: BorderSide(
                color: AppColors.charcoal,
                width: AppTokens.borderThin,
              ),
            ),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppTokens.spaceMd,
            runSpacing: AppTokens.spaceSm,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.charcoal,
                      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    ),
                    child: Text(
                      'WORKSPACE',
                      style: AppTypography.eyebrow(color: AppColors.ivory)
                          .copyWith(fontSize: 12),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isMobile ? 200 : 280,
                    ),
                    child: Text(
                      isMobile
                          ? controller.activeOrganisation.city
                          : '${controller.activeOrganisation.name} • ${controller.activeOrganisation.city}',
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.label(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.charcoal,
                      ),
                    ),
                  ),
                ],
              ),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  if (!isMobile) ...[
                    Text(
                      'VIEW AS:',
                      style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 12),
                    ),
                    _PerspectiveDropdown(controller: controller),
                    const SizedBox(width: 4),
                  ],
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: onExitDemo,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusSm),
                          border: Border.all(
                            color: AppColors.charcoal,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.logout,
                              size: 14,
                              color: AppColors.charcoal,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Leave Workspace',
                              style: AppTypography.label(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PerspectiveDropdown extends StatelessWidget {
  final DemoSessionController controller;

  const _PerspectiveDropdown({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(color: AppColors.charcoal, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<DemoStakeholderPerspective>(
          value: controller.activePerspective,
          isDense: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 16,
            color: AppColors.charcoal,
          ),
          dropdownColor: AppColors.white,
          style: AppTypography.label(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
          onChanged: (value) {
            if (value != null) {
              controller.switchPerspective(value);
            }
          },
          items: [
            for (final perspective in DemoStakeholderPerspective.values)
              DropdownMenuItem(
                value: perspective,
                child: Text(perspective.label),
              ),
          ],
        ),
      ),
    );
  }
}

