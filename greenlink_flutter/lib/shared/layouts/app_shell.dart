import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../features/demo/demo_session_controller.dart';
import '../../features/demo/models/demo_persona.dart';
import '../../features/demo/widgets/demo_banner.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import '../widgets/widgets.dart';

class _ShellNavItem {
  final String label;
  final String route;
  final IconData icon;

  const _ShellNavItem({
    required this.label,
    required this.route,
    required this.icon,
  });
}

const List<_ShellNavItem> _shellNavItems = [
  _ShellNavItem(
    label: 'Overview',
    route: AppRoutes.dashboard,
    icon: Icons.grid_view_rounded,
  ),
  _ShellNavItem(
    label: 'Organisations',
    route: AppRoutes.organisations,
    icon: Icons.apartment_rounded,
  ),
  _ShellNavItem(
    label: 'Marketplace',
    route: AppRoutes.marketplace,
    icon: Icons.storefront_rounded,
  ),
  _ShellNavItem(
    label: 'Collections',
    route: AppRoutes.collections,
    icon: Icons.local_shipping_outlined,
  ),
  _ShellNavItem(
    label: 'Recovery',
    route: AppRoutes.recovery,
    icon: Icons.recycling_rounded,
  ),
  _ShellNavItem(
    label: 'Map Explorer',
    route: AppRoutes.mapExplorer,
    icon: Icons.map_outlined,
  ),
  _ShellNavItem(
    label: 'Business Model',
    route: AppRoutes.businessModel,
    icon: Icons.insights_rounded,
  ),
  _ShellNavItem(
    label: 'Profile',
    route: AppRoutes.profile,
    icon: Icons.person_outline_rounded,
  ),
];

/// Responsive workspace shell providing persistent desktop sidebar,
/// tablet/mobile drawer navigation, Demo Mode banner, organisation/persona
/// switcher, and notifications.
class AppShell extends StatelessWidget {
  final Widget child;
  final String currentLocation;

  const AppShell({
    super.key,
    required this.child,
    required this.currentLocation,
  });

  String _pageTitleForLocation(String location) {
    for (final item in _shellNavItems) {
      if (location == item.route || location.startsWith('${item.route}/')) {
        return item.label;
      }
    }
    return 'GreenLink';
  }

  void _handleExitDemo(BuildContext context) {
    demoSessionController.exitDemo();
    context.go(AppRoutes.landing);
  }

  void _showNotificationsSheet(BuildContext context) {
    demoSessionController.markAllNotificationsRead();
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Notifications',
                      style: AppTypography.subheading(fontSize: 22),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close, color: AppColors.charcoal),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: AppTokens.spaceSm),
                for (final item in demoSessionController.notifications) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(top: 6, right: 10),
                          decoration: BoxDecoration(
                            color: item.isUnread
                                ? AppColors.vermilion
                                : AppColors.borderSubtle,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: AppTypography.label(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.subtitle,
                                style: AppTypography.body(
                                  color: AppColors.charcoalMuted,
                                ).copyWith(fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          item.timestamp,
                          style: AppTypography.body(
                            color: AppColors.charcoalSoft,
                          ).copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const Divider(color: AppColors.borderSubtle),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final pageTitle = _pageTitleForLocation(currentLocation);

    return Scaffold(
      backgroundColor: AppColors.ivory,
      drawer: isDesktop
          ? null
          : Drawer(
              backgroundColor: AppColors.ivory,
              shape: const RoundedRectangleBorder(
                side: BorderSide(
                  color: AppColors.charcoal,
                  width: AppTokens.borderThick,
                ),
              ),
              child: SafeArea(
                child: _SidebarContent(
                  currentLocation: currentLocation,
                  onNavigate: (route) {
                    Navigator.of(context).pop();
                    context.go(route);
                  },
                  onLogoTap: () {
                    Navigator.of(context).pop();
                    context.go(AppRoutes.landing);
                  },
                  onExitDemo: () {
                    Navigator.of(context).pop();
                    _handleExitDemo(context);
                  },
                  includeMobilePersonaSwitcher: true,
                ),
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            SizedBox(
              width: 264,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  border: Border(
                    right: BorderSide(
                      color: AppColors.charcoal,
                      width: AppTokens.borderStandard,
                    ),
                  ),
                ),
                child: _SidebarContent(
                  currentLocation: currentLocation,
                  onNavigate: (route) => context.go(route),
                  onLogoTap: () => context.go(AppRoutes.landing),
                  onExitDemo: () => _handleExitDemo(context),
                ),
              ),
            ),
          Expanded(
            child: Column(
              children: [
                DemoBanner(
                  controller: demoSessionController,
                  onExitDemo: () => _handleExitDemo(context),
                ),
                _WorkspaceTopBar(
                  title: pageTitle,
                  showMenuButton: !isDesktop,
                  onNotificationsTap: () => _showNotificationsSheet(context),
                ),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarContent extends StatelessWidget {
  final String currentLocation;
  final ValueChanged<String> onNavigate;
  final VoidCallback onLogoTap;
  final VoidCallback onExitDemo;
  final bool includeMobilePersonaSwitcher;

  const _SidebarContent({
    required this.currentLocation,
    required this.onNavigate,
    required this.onLogoTap,
    required this.onExitDemo,
    this.includeMobilePersonaSwitcher = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: demoSessionController,
      builder: (context, _) {
        final org = demoSessionController.activeOrganisation;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: GlBrandMark(onTap: onLogoTap),
            ),
            const Divider(),
            if (includeMobilePersonaSwitcher &&
                demoSessionController.isDemoActive) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DEMO PERSPECTIVE',
                      style: AppTypography.eyebrow(
                        color: AppColors.charcoalMuted,
                      ).copyWith(fontSize: 10),
                    ),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<DemoStakeholderPerspective>(
                      initialValue: demoSessionController.activePerspective,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      items: [
                        for (final p in DemoStakeholderPerspective.values)
                          DropdownMenuItem(
                            value: p,
                            child: Text(
                              p.label,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.label(fontSize: 13),
                            ),
                          ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          demoSessionController.switchPerspective(value);
                        }
                      },
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSubtle),
            ],
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, bottom: 10),
                    child: Text(
                      'WORKSPACE',
                      style: AppTypography.eyebrow(
                        color: AppColors.charcoalMuted,
                      ).copyWith(fontSize: 10),
                    ),
                  ),
                  for (final item in _shellNavItems) ...[
                    _SidebarNavTile(
                      item: item,
                      isActive: currentLocation == item.route ||
                          currentLocation.startsWith('${item.route}/'),
                      onTap: () => onNavigate(item.route),
                    ),
                    const SizedBox(height: 4),
                  ],
                ],
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    org.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.label(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    org.capabilities.join(' • '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 11),
                  ),
                  if (demoSessionController.isDemoActive) ...[
                    const SizedBox(height: 12),
                    GlButton(
                      label: 'Exit Demo',
                      variant: GlButtonVariant.outline,
                      fullWidth: true,
                      icon: Icons.logout,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      onPressed: onExitDemo,
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SidebarNavTile extends StatefulWidget {
  final _ShellNavItem item;
  final bool isActive;
  final VoidCallback onTap;

  const _SidebarNavTile({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_SidebarNavTile> createState() => _SidebarNavTileState();
}

class _SidebarNavTileState extends State<_SidebarNavTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.isActive
        ? AppColors.vermilion
        : _hovered
            ? AppColors.ivory
            : Colors.transparent;
    final fg = widget.isActive ? AppColors.white : AppColors.charcoal;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: widget.isActive
                ? Border.all(
                    color: AppColors.charcoal,
                    width: AppTokens.borderStandard,
                  )
                : null,
            boxShadow: widget.isActive ? AppTokens.hardShadowSm : null,
          ),
          child: Row(
            children: [
              Icon(widget.item.icon, size: 18, color: fg),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.item.label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.label(
                    fontSize: 14,
                    fontWeight:
                        widget.isActive ? FontWeight.w700 : FontWeight.w600,
                    color: fg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkspaceTopBar extends StatelessWidget {
  final String title;
  final bool showMenuButton;
  final VoidCallback onNotificationsTap;

  const _WorkspaceTopBar({
    required this.title,
    required this.showMenuButton,
    required this.onNotificationsTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return ListenableBuilder(
      listenable: demoSessionController,
      builder: (context, _) {
        final org = demoSessionController.activeOrganisation;
        final unread = demoSessionController.unreadCount;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? AppTokens.spaceMd : AppTokens.spaceLg,
            vertical: 12,
          ),
          decoration: const BoxDecoration(
            color: AppColors.white,
            border: Border(
              bottom: BorderSide(
                color: AppColors.charcoal,
                width: AppTokens.borderStandard,
              ),
            ),
          ),
          child: Row(
            children: [
              if (showMenuButton) ...[
                Builder(
                  builder: (ctx) => IconButton(
                    tooltip: 'Open workspace menu',
                    onPressed: () => Scaffold.of(ctx).openDrawer(),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.ivory,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                        side: const BorderSide(
                          color: AppColors.charcoal,
                          width: AppTokens.borderStandard,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.menu, color: AppColors.charcoal),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.subheading(
                    fontSize: isMobile ? 19 : 22,
                  ),
                ),
              ),
              if (!isMobile) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(
                      color: AppColors.charcoal,
                      width: AppTokens.borderThin,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.verified_outlined,
                        size: 15,
                        color: AppColors.vermilion,
                      ),
                      const SizedBox(width: 6),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 210),
                        child: Text(
                          org.name,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.label(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    tooltip: 'Notifications',
                    onPressed: onNotificationsTap,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.ivory,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                        side: const BorderSide(
                          color: AppColors.charcoal,
                          width: AppTokens.borderStandard,
                        ),
                      ),
                    ),
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: AppColors.charcoal,
                    ),
                  ),
                  if (unread > 0)
                    Positioned(
                      right: -3,
                      top: -3,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.vermilion,
                          borderRadius:
                              BorderRadius.circular(AppTokens.radiusPill),
                          border: Border.all(
                            color: AppColors.charcoal,
                            width: 1,
                          ),
                        ),
                        child: Text(
                          '$unread',
                          style: AppTypography.eyebrow(color: AppColors.white)
                              .copyWith(fontSize: 10),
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

