/// Centralized route paths for the GreenLink application.
abstract final class AppRoutes {
  // Public & Auth
  static const String landing = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String roleSelection = '/role-selection';

  // Workspace (ShellRoute)
  static const String dashboard = '/dashboard';
  static const String organisations = '/organisations';
  static const String marketplace = '/marketplace';
  static const String marketplaceDetail = '/marketplace/:id';
  static const String collections = '/collections';
  static const String recovery = '/recovery';
  static const String mapExplorer = '/map';
  static const String businessModel = '/business-model';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
  static const String rewards = '/rewards';
  static const String repairs = '/repairs';

  // Admin Material Intelligence
  static const String adminRegistry = '/admin/registry';
  static const String adminPassport = '/admin/passport/:batchId';
  static const String adminTransactions = '/admin/transactions';
  static const String adminInvestigations = '/admin/investigations';
  static const String adminVerification = '/admin/verification';
  static const String adminAudit = '/admin/audit';
}
