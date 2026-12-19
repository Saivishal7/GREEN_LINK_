import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_routes.dart';
import '../features/business_model/pages/business_model_page.dart';
import '../features/landing/landing_page.dart';
import '../shared/layouts/app_shell.dart';
import '../shared/widgets/module_placeholder_page.dart';
import '../shared/widgets/widgets.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';

/// Application GoRouter configuration with ShellRoute for the workspace modules.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.landing,
  routes: [
    GoRoute(
      path: AppRoutes.landing,
      builder: (context, state) => const LandingPage(),
    ),

    // Authentication & Onboarding routes (Step 9)
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const _AuthRouteStub(
        title: 'Sign In',
        subtitle:
            'Serverpod Email IDP login and OTP authentication interface will be completed in Step 9.',
      ),
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) => const _AuthRouteStub(
        title: 'Create Account',
        subtitle:
            'Serverpod registration and organisation onboarding flow will be completed in Step 9.',
      ),
    ),
    GoRoute(
      path: AppRoutes.verifyEmail,
      builder: (context, state) => const _AuthRouteStub(
        title: 'Verify Email',
        subtitle:
            'Email verification code confirmation will be completed in Step 9.',
      ),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      builder: (context, state) => const _AuthRouteStub(
        title: 'Forgot Password',
        subtitle: 'Password reset request flow will be completed in Step 9.',
      ),
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      builder: (context, state) => const _AuthRouteStub(
        title: 'Reset Password',
        subtitle: 'Password reset confirmation flow will be completed in Step 9.',
      ),
    ),
    GoRoute(
      path: AppRoutes.roleSelection,
      builder: (context, state) => const _AuthRouteStub(
        title: 'Organisation & Role Setup',
        subtitle:
            'Multi-capability organisation and stakeholder onboarding will be completed in Step 9.',
      ),
    ),

    // Workspace ShellRoute (Modules A–H)
    ShellRoute(
      builder: (context, state, child) => AppShell(
        currentLocation: state.uri.path,
        child: child,
      ),
      routes: [
        GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Module A • Overview',
            title: 'Circular Operations Dashboard',
            description:
                'Cross-ecosystem metrics, active handoffs, and stakeholder activity overview.',
            plannedStep: 'Scheduled: Step 4',
            badgeTone: GlBadgeTone.vermilion,
          ),
        ),
        GoRoute(
          path: AppRoutes.organisations,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Module B • Organisations',
            title: 'Organisation & Capability Management',
            description:
                'Multi-capability profiles, facility locations, team members, and assigned roles.',
            plannedStep: 'Scheduled: Step 4',
            badgeTone: GlBadgeTone.rose,
          ),
        ),
        GoRoute(
          path: AppRoutes.marketplace,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Module C • Marketplace',
            title: 'Recovered Material Marketplace',
            description:
                'Browse verified secondary material lots, filter by condition and location, and submit enquiries.',
            plannedStep: 'Scheduled: Step 5',
            badgeTone: GlBadgeTone.mustard,
          ),
        ),
        GoRoute(
          path: AppRoutes.marketplaceDetail,
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? 'lot';
            return ModulePlaceholderPage(
              eyebrow: 'Module C • Lot #$id',
              title: 'Material Listing Detail',
              description:
                  'Detailed specifications, seller organisation profile, and enquiry workflow.',
              plannedStep: 'Scheduled: Step 5',
              badgeTone: GlBadgeTone.mustard,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.collections,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Module D • Collections',
            title: 'Collection Coordination',
            description:
                'Pickup requests, scheduling, assigned collection partners, and chain-of-custody logs.',
            plannedStep: 'Scheduled: Step 6',
            badgeTone: GlBadgeTone.vermilion,
          ),
        ),
        GoRoute(
          path: AppRoutes.recovery,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Module E • Recovery',
            title: 'Material Recovery Workflows',
            description:
                'Reception, inventory, segregation, repair, refurbishment, dismantling, and recycling paths.',
            plannedStep: 'Scheduled: Step 7',
            badgeTone: GlBadgeTone.rose,
          ),
        ),
        GoRoute(
          path: AppRoutes.mapExplorer,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Module F • Map Explorer',
            title: 'Location-Based Partner Discovery',
            description:
                'Explore collection centres, segregators, repairers, dismantlers, recyclers, and buyers.',
            plannedStep: 'Scheduled: Step 8',
            badgeTone: GlBadgeTone.blush,
          ),
        ),
        GoRoute(
          path: AppRoutes.businessModel,
          builder: (context, state) => const BusinessModelPage(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => const ModulePlaceholderPage(
            eyebrow: 'Account • Profile',
            title: 'User Profile & Preferences',
            description:
                'Manage personal profile details, linked organisations, and session preferences.',
            plannedStep: 'Scheduled: Step 9',
            badgeTone: GlBadgeTone.charcoal,
          ),
        ),
      ],
    ),
  ],
);

class _AuthRouteStub extends StatelessWidget {
  final String title;
  final String subtitle;

  const _AuthRouteStub({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: GlCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GlStatusBadge(
                    label: 'Authentication • Step 9',
                    tone: GlBadgeTone.mustard,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Text(title, style: AppTypography.heading(fontSize: 32)),
                  const SizedBox(height: AppTokens.spaceSm),
                  Text(
                    subtitle,
                    style: AppTypography.body(color: AppColors.charcoalMuted),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  Wrap(
                    spacing: AppTokens.spaceSm,
                    runSpacing: AppTokens.spaceSm,
                    children: [
                      GlButton(
                        label: 'Back to Landing',
                        variant: GlButtonVariant.outline,
                        icon: Icons.arrow_back,
                        iconTrailing: false,
                        onPressed: () => context.go(AppRoutes.landing),
                      ),
                      GlButton(
                        label: 'Explore GreenLink Demo',
                        icon: Icons.arrow_forward,
                        onPressed: () => context.go(AppRoutes.dashboard),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
