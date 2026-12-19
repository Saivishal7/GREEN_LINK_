import '../../organisations/models/organisation_models.dart';

/// User profile model for Demo Mode & future Serverpod UserProfile integration.
class UserProfileModel {
  final String fullName;
  final String email;
  final String phone;
  final String designation;
  final OrganisationPermission memberRole;
  final String accountCreatedDate;
  final String language;
  final String themePreference;
  final bool emailDigestEnabled;
  final bool pushNotificationsEnabled;
  final bool smsAlertsEnabled;
  final bool weeklyComplianceSummary;

  const UserProfileModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.designation,
    required this.memberRole,
    required this.accountCreatedDate,
    this.language = 'English (India)',
    this.themePreference = 'Warm Ivory Editorial (Default)',
    this.emailDigestEnabled = true,
    this.pushNotificationsEnabled = true,
    this.smsAlertsEnabled = false,
    this.weeklyComplianceSummary = true,
  });

  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'GL';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  UserProfileModel copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? designation,
    OrganisationPermission? memberRole,
    String? accountCreatedDate,
    String? language,
    String? themePreference,
    bool? emailDigestEnabled,
    bool? pushNotificationsEnabled,
    bool? smsAlertsEnabled,
    bool? weeklyComplianceSummary,
  }) {
    return UserProfileModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      designation: designation ?? this.designation,
      memberRole: memberRole ?? this.memberRole,
      accountCreatedDate: accountCreatedDate ?? this.accountCreatedDate,
      language: language ?? this.language,
      themePreference: themePreference ?? this.themePreference,
      emailDigestEnabled: emailDigestEnabled ?? this.emailDigestEnabled,
      pushNotificationsEnabled:
          pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      smsAlertsEnabled: smsAlertsEnabled ?? this.smsAlertsEnabled,
      weeklyComplianceSummary:
          weeklyComplianceSummary ?? this.weeklyComplianceSummary,
    );
  }
}

/// Simulated active session entry for the Profile Security tab.
class DemoSecuritySession {
  final String id;
  final String deviceLabel;
  final String location;
  final String lastActive;
  final bool isCurrent;

  const DemoSecuritySession({
    required this.id,
    required this.deviceLabel,
    required this.location,
    required this.lastActive,
    this.isCurrent = false,
  });
}

