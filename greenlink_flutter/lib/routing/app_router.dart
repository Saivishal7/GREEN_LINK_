import 'package:go_router/go_router.dart';

import '../core/constants/app_routes.dart';
import '../features/admin/pages/admin_audit_page.dart';
import '../features/admin/pages/admin_batch_registry_page.dart';
import '../features/admin/pages/admin_investigations_page.dart';
import '../features/admin/pages/admin_transactions_page.dart';
import '../features/admin/pages/admin_verification_page.dart';
import '../features/admin/pages/material_passport_page.dart';
import '../features/auth/pages/forgot_password_page.dart';
import '../features/auth/pages/login_page.dart';
import '../features/auth/pages/register_page.dart';
import '../features/auth/pages/reset_password_page.dart';
import '../features/auth/pages/verify_email_page.dart';
import '../features/business_model/pages/business_model_page.dart';
import '../features/collections/pages/collections_page.dart';
import '../features/dashboard/pages/dashboard_page.dart';
import '../features/landing/landing_page.dart';
import '../features/map_explorer/pages/map_explorer_page.dart';
import '../features/marketplace/pages/marketplace_page.dart';
import '../features/marketplace/pages/material_detail_page.dart';
import '../features/notifications/pages/notifications_page.dart';
import '../features/onboarding/pages/organisation_onboarding_page.dart';
import '../features/organisations/pages/organisations_page.dart';
import '../features/profile/pages/profile_page.dart';
import '../features/recovery/pages/recovery_page.dart';
import '../features/repairs/pages/household_repairs_page.dart';
import '../features/rewards/pages/green_rewards_page.dart';
import '../shared/layouts/app_shell.dart';

/// Application GoRouter configuration with ShellRoute for the workspace modules.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.landing,
  routes: [
    GoRoute(
      path: AppRoutes.landing,
      builder: (context, state) => const LandingPage(),
    ),

    // Authentication & Onboarding routes (Step 4)
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: AppRoutes.verifyEmail,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return VerifyEmailPage(
          email: (extra?['email'] as String?) ?? 'operations@organisation.in',
          organisationName: extra?['organisationName'] as String?,
          phone: extra?['phone'] as String?,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      builder: (context, state) => const ForgotPasswordPage(),
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      builder: (context, state) => const ResetPasswordPage(),
    ),
    GoRoute(
      path: AppRoutes.roleSelection,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return OrganisationOnboardingPage(
          initialOrgName: extra?['organisationName'] as String?,
          initialContact: extra?['contact'] as String?,
        );
      },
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
          builder: (context, state) => const DashboardPage(),
        ),
        GoRoute(
          path: AppRoutes.organisations,
          builder: (context, state) => const OrganisationsPage(),
        ),
        GoRoute(
          path: AppRoutes.marketplace,
          builder: (context, state) => const MarketplacePage(),
        ),
        GoRoute(
          path: AppRoutes.marketplaceDetail,
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? 'MAT-101';
            return MaterialDetailPage(listingId: id);
          },
        ),
        GoRoute(
          path: AppRoutes.collections,
          builder: (context, state) => const CollectionsPage(),
        ),
        GoRoute(
          path: AppRoutes.recovery,
          builder: (context, state) => const RecoveryPage(),
        ),
        GoRoute(
          path: AppRoutes.mapExplorer,
          builder: (context, state) => const MapExplorerPage(),
        ),
        GoRoute(
          path: AppRoutes.businessModel,
          builder: (context, state) => const BusinessModelPage(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: AppRoutes.notifications,
          builder: (context, state) => const NotificationsPage(),
        ),
        GoRoute(
          path: AppRoutes.rewards,
          builder: (context, state) => const GreenRewardsPage(),
        ),
        GoRoute(
          path: AppRoutes.repairs,
          builder: (context, state) => const HouseholdRepairsPage(),
        ),
        GoRoute(
          path: AppRoutes.adminRegistry,
          builder: (context, state) => const AdminBatchRegistryPage(),
        ),
        GoRoute(
          path: AppRoutes.adminPassport,
          builder: (context, state) {
            final batchId = state.pathParameters['batchId'] ?? '';
            return MaterialPassportPage(batchId: batchId);
          },
        ),
        GoRoute(
          path: AppRoutes.adminTransactions,
          builder: (context, state) => const AdminTransactionsPage(),
        ),
        GoRoute(
          path: AppRoutes.adminInvestigations,
          builder: (context, state) => const AdminInvestigationsPage(),
        ),
        GoRoute(
          path: AppRoutes.adminVerification,
          builder: (context, state) => const AdminVerificationPage(),
        ),
        GoRoute(
          path: AppRoutes.adminAudit,
          builder: (context, state) => const AdminAuditPage(),
        ),
      ],
    ),
  ],
);
