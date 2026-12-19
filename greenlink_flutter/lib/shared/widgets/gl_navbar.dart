import 'package:flutter/material.dart';

import '../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'gl_button.dart';

class GlNavItem {
  final String label;
  final VoidCallback onTap;

  const GlNavItem({required this.label, required this.onTap});
}

/// Brand wordmark + geometric circular-link emblem.
class GlBrandMark extends StatelessWidget {
  final VoidCallback? onTap;
  final bool lightOnDark;

  const GlBrandMark({
    super.key,
    this.onTap,
    this.lightOnDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = lightOnDark ? AppColors.ivory : AppColors.charcoal;

    return MouseRegion(
      cursor:
          onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.vermilion,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(
                  color: lightOnDark ? AppColors.ivory : AppColors.charcoal,
                  width: AppTokens.borderStandard,
                ),
              ),
              child: Center(
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2.5),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'GREENLINK',
              style: AppTypography.subheading(
                fontSize: 19,
                color: textColor,
              ).copyWith(letterSpacing: -0.6),
            ),
          ],
        ),
      ),
    );
  }
}

/// Responsive top navigation bar adapting cleanly between desktop, tablet, and
/// mobile viewports.
class GlNavBar extends StatelessWidget {
  final List<GlNavItem> items;
  final VoidCallback onLogoTap;
  final VoidCallback onLoginTap;
  final VoidCallback onGetStartedTap;
  final VoidCallback? onMenuTap;

  const GlNavBar({
    super.key,
    required this.items,
    required this.onLogoTap,
    required this.onLoginTap,
    required this.onGetStartedTap,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.ivory,
        border: Border(
          bottom: BorderSide(
            color: AppColors.charcoal,
            width: AppTokens.borderStandard,
          ),
        ),
      ),
      child: ResponsiveContainer(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context),
          vertical: 14,
        ),
        child: Row(
          children: [
            GlBrandMark(onTap: onLogoTap),
            const SizedBox(width: 16),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isDesktop) ...[
                        for (final item in items) ...[
                          _NavTextLink(label: item.label, onTap: item.onTap),
                          const SizedBox(width: 24),
                        ],
                        const SizedBox(width: 4),
                      ],
                      if (!isMobile) ...[
                        GlButton(
                          label: 'Sign In',
                          variant: GlButtonVariant.outline,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          onPressed: onLoginTap,
                        ),
                        const SizedBox(width: 12),
                        GlButton(
                          label: 'Start Your Journey',
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          onPressed: onGetStartedTap,
                        ),
                      ],
                      if (!isDesktop) ...[
                        if (!isMobile) const SizedBox(width: 12),
                        IconButton(
                          tooltip: 'Open navigation menu',
                          onPressed: onMenuTap ??
                              () => Scaffold.maybeOf(context)?.openEndDrawer(),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppTokens.radiusSm),
                              side: const BorderSide(
                                color: AppColors.charcoal,
                                width: AppTokens.borderStandard,
                              ),
                            ),
                          ),
                          icon: const Icon(
                            Icons.menu,
                            color: AppColors.charcoal,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTextLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavTextLink({required this.label, required this.onTap});

  @override
  State<_NavTextLink> createState() => _NavTextLinkState();
}

class _NavTextLinkState extends State<_NavTextLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 120),
          style: AppTypography.label(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _hovered ? AppColors.vermilion : AppColors.charcoal,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

/// Mobile/tablet slide-over navigation drawer.
class GlMobileNavDrawer extends StatelessWidget {
  final List<GlNavItem> items;
  final VoidCallback onLoginTap;
  final VoidCallback onGetStartedTap;

  const GlMobileNavDrawer({
    super.key,
    required this.items,
    required this.onLoginTap,
    required this.onGetStartedTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.ivory,
      shape: const RoundedRectangleBorder(
        side: BorderSide(
          color: AppColors.charcoal,
          width: AppTokens.borderThick,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const GlBrandMark(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: AppColors.charcoal),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceLg),
              const Divider(),
              const SizedBox(height: AppTokens.spaceMd),
              for (final item in items) ...[
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    item.label,
                    style: AppTypography.subheading(fontSize: 20),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward,
                    size: 18,
                    color: AppColors.charcoal,
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    item.onTap();
                  },
                ),
                const Divider(color: AppColors.borderSubtle),
              ],
              const Spacer(),
              GlButton(
                label: 'Sign In',
                variant: GlButtonVariant.outline,
                fullWidth: true,
                onPressed: () {
                  Navigator.of(context).pop();
                  onLoginTap();
                },
              ),
              const SizedBox(height: AppTokens.spaceSm),
              GlButton(
                label: 'Start Your Journey',
                fullWidth: true,
                icon: Icons.arrow_forward,
                onPressed: () {
                  Navigator.of(context).pop();
                  onGetStartedTap();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

