import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../demo/demo_session_controller.dart';
import 'widgets/ecosystem_section.dart';
import 'widgets/footer_section.dart';
import 'widgets/hero_section.dart';
import 'widgets/marketplace_section.dart';
import 'widgets/recovery_workflow_section.dart';

/// GreenLink public landing page combining editorial layout, circular
/// transformation visual, ecosystem overview, workflow, and marketplace preview.
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scrollController = ScrollController();
  final _ecosystemKey = GlobalKey();
  final _workflowKey = GlobalKey();
  final _marketplaceKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  void _enterDemoMode() {
    demoSessionController.enterDemo();
    context.go(AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    final navItems = [
      GlNavItem(
        label: 'Ecosystem',
        onTap: () => _scrollToSection(_ecosystemKey),
      ),
      GlNavItem(
        label: 'Recovery',
        onTap: () => _scrollToSection(_workflowKey),
      ),
      GlNavItem(
        label: 'Marketplace',
        onTap: () => _scrollToSection(_marketplaceKey),
      ),
      GlNavItem(
        label: 'Open Workspace',
        onTap: _enterDemoMode,
      ),
    ];

    return Scaffold(
      endDrawer: GlMobileNavDrawer(
        items: navItems,
        onLoginTap: () => context.go(AppRoutes.login),
        onGetStartedTap: () => context.go(AppRoutes.register),
      ),
      body: Column(
        children: [
          GlNavBar(
            items: navItems,
            onLogoTap: _scrollToTop,
            onLoginTap: () => context.go(AppRoutes.login),
            onGetStartedTap: () => context.go(AppRoutes.register),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeroSection(
                    onExploreDemo: _enterDemoMode,
                    onStartJourney: () => context.go(AppRoutes.register),
                    onExploreEcosystem: () => _scrollToSection(_ecosystemKey),
                  ),
                  KeyedSubtree(
                    key: _ecosystemKey,
                    child: const EcosystemSection(),
                  ),
                  KeyedSubtree(
                    key: _workflowKey,
                    child: const RecoveryWorkflowSection(),
                  ),
                  KeyedSubtree(
                    key: _marketplaceKey,
                    child: MarketplaceSection(
                      onStartJourney: () => context.go(AppRoutes.register),
                    ),
                  ),
                  FooterSection(
                    onExploreEcosystem: () => _scrollToSection(_ecosystemKey),
                    onExploreWorkflow: () => _scrollToSection(_workflowKey),
                    onExploreMarketplace: () =>
                        _scrollToSection(_marketplaceKey),
                    onLogin: () => context.go(AppRoutes.login),
                    onRegister: () => context.go(AppRoutes.register),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

