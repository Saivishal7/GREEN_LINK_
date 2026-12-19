import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../features/demo/demo_session_controller.dart';
import '../../features/demo/models/demo_persona.dart';
import '../../features/demo/widgets/demo_banner.dart';
import '../../features/notifications/services/notifications_controller.dart';
import '../../features/notifications/widgets/notification_preview_dialog.dart';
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
    label: 'Repair Services',
    route: AppRoutes.repairs,
    icon: Icons.build_circle_outlined,
  ),
  _ShellNavItem(
    label: 'Map Explorer',
    route: AppRoutes.mapExplorer,
    icon: Icons.map_outlined,
  ),
  _ShellNavItem(
    label: 'Green Rewards',
    route: AppRoutes.rewards,
    icon: Icons.workspace_premium_outlined,
  ),
  _ShellNavItem(
    label: 'Profile',
    route: AppRoutes.profile,
    icon: Icons.person_outline_rounded,
  ),
];

const List<_ShellNavItem> _adminNavItems = [
  _ShellNavItem(
    label: 'Overview',
    route: AppRoutes.dashboard,
    icon: Icons.grid_view_rounded,
  ),
  _ShellNavItem(
    label: 'Material Registry',
    route: AppRoutes.adminRegistry,
    icon: Icons.qr_code_2_rounded,
  ),
  _ShellNavItem(
    label: 'Transactions',
    route: AppRoutes.adminTransactions,
    icon: Icons.receipt_long_outlined,
  ),
  _ShellNavItem(
    label: 'Investigations',
    route: AppRoutes.adminInvestigations,
    icon: Icons.policy_outlined,
  ),
  _ShellNavItem(
    label: 'Organisation Verification',
    route: AppRoutes.adminVerification,
    icon: Icons.verified_user_outlined,
  ),
  _ShellNavItem(
    label: 'Audit Activity',
    route: AppRoutes.adminAudit,
    icon: Icons.history_edu_outlined,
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
    if (location == AppRoutes.notifications ||
        location.startsWith('${AppRoutes.notifications}/')) {
      return 'Notifications';
    }
    if (location.startsWith('/admin/passport/')) {
      return 'Material Passport';
    }
    for (final item in [..._adminNavItems, ..._shellNavItems]) {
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
    showDialog<void>(
      context: context,
      builder: (_) => const NotificationPreviewDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);
    final pageTitle = _pageTitleForLocation(currentLocation);

    return Scaffold(
      backgroundColor: AppColors.ivory,
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: isMobile
          ? _MobileBottomNav(
              currentLocation: currentLocation,
              onNavigate: (route) => context.go(route),
            )
          : null,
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
            child: SafeArea(
              top: isMobile,
              bottom: false,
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
                      'STAKEHOLDER VIEW',
                      style: AppTypography.eyebrow(
                        color: AppColors.charcoalMuted,
                      ).copyWith(fontSize: 12),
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
                      ).copyWith(fontSize: 12),
                    ),
                  ),
                  for (final item in (demoSessionController.activePerspective ==
                          DemoStakeholderPerspective.platformAdmin
                      ? _adminNavItems
                      : _shellNavItems)) ...[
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
                        .copyWith(fontSize: 12.5),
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
      listenable: Listenable.merge([
        demoSessionController,
        notificationsController,
      ]),
      builder: (context, _) {
        final org = demoSessionController.activeOrganisation;
        final unread = notificationsController
            .unreadCountFor(demoSessionController.activePerspective);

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
                    key: const Key('appshell_notifications_btn'),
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
                          key: const Key('appshell_unread_badge'),
                          style: AppTypography.eyebrow(color: AppColors.white)
                              .copyWith(fontSize: 12),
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

class _MobileBottomNav extends StatelessWidget {
  final String currentLocation;
  final ValueChanged<String> onNavigate;

  const _MobileBottomNav({
    required this.currentLocation,
    required this.onNavigate,
  });

  static const List<({String label, String route, IconData icon})> _tabs = [
    (
      label: 'Home',
      route: AppRoutes.dashboard,
      icon: Icons.home_outlined,
    ),
    (
      label: 'Collections',
      route: AppRoutes.collections,
      icon: Icons.local_shipping_outlined,
    ),
    (
      label: 'Marketplace',
      route: AppRoutes.marketplace,
      icon: Icons.storefront_outlined,
    ),
    (
      label: 'Map',
      route: AppRoutes.mapExplorer,
      icon: Icons.map_outlined,
    ),
    (
      label: 'Profile',
      route: AppRoutes.profile,
      icon: Icons.person_outline_rounded,
    ),
  ];

  static const List<({String label, String route, IconData icon})> _adminTabs = [
    (
      label: 'Overview',
      route: AppRoutes.dashboard,
      icon: Icons.grid_view_rounded,
    ),
    (
      label: 'Registry',
      route: AppRoutes.adminRegistry,
      icon: Icons.qr_code_2_rounded,
    ),
    (
      label: 'Txns',
      route: AppRoutes.adminTransactions,
      icon: Icons.receipt_long_outlined,
    ),
    (
      label: 'Alerts',
      route: AppRoutes.adminInvestigations,
      icon: Icons.policy_outlined,
    ),
    (
      label: 'Verify',
      route: AppRoutes.adminVerification,
      icon: Icons.verified_user_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final activeTabs = demoSessionController.activePerspective ==
            DemoStakeholderPerspective.platformAdmin
        ? _adminTabs
        : _tabs;
    return Container(
      key: const Key('mobile_bottom_nav'),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.charcoal,
            width: AppTokens.borderStandard,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Row(
            children: [
              for (final tab in activeTabs)
                Expanded(
                  child: _MobileNavTab(
                    label: tab.label,
                    icon: tab.icon,
                    active: currentLocation == tab.route ||
                        currentLocation.startsWith('${tab.route}/'),
                    onTap: () => onNavigate(tab.route),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileNavTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _MobileNavTab({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: Key('mobile_nav_${label.toLowerCase()}'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        decoration: BoxDecoration(
          color: active ? AppColors.mustard : Colors.transparent,
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          border: active
              ? Border.all(
                  color: AppColors.charcoal,
                  width: AppTokens.borderThin,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: AppColors.charcoal,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.label(
                fontSize: 12,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: AppColors.charcoal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


