import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_tokens.dart';
import '../../demo/demo_session_controller.dart';
import '../services/profile_controller.dart';
import '../widgets/profile_organisation_context.dart';
import '../widgets/profile_personal_section.dart';
import '../widgets/profile_preferences_section.dart';
import '../widgets/profile_security_section.dart';

/// Complete User Profile, Preferences, Organisation Context, and Security page.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return ListenableBuilder(
      listenable: Listenable.merge([
        demoSessionController,
        profileController,
      ]),
      builder: (context, _) {
        final perspective = demoSessionController.activePerspective;
        final org = demoSessionController.activeOrganisation;
        final profile = profileController.profileFor(perspective);

        return SingleChildScrollView(
          padding: EdgeInsets.all(
            isMobile ? AppTokens.spaceMd : AppTokens.spaceLg,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const GlSectionHeader(
                    eyebrow: 'Account • Profile',
                    title: 'User Profile & Preferences',
                    subtitle:
                        'Manage your personal identity, notification preferences, active organisation context, and simulated security controls.',
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  ProfilePersonalSection(
                    profile: profile,
                    organisation: org,
                    onSave: ({
                      required fullName,
                      required email,
                      required phone,
                      required designation,
                    }) {
                      profileController.updateProfile(
                        perspective,
                        fullName: fullName,
                        email: email,
                        phone: phone,
                        designation: designation,
                      );
                    },
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              ProfilePreferencesSection(
                                profile: profile,
                                onChanged: (updated) =>
                                    profileController.updatePreferences(
                                  perspective,
                                  updated,
                                ),
                              ),
                              const SizedBox(height: AppTokens.spaceLg),
                              ProfileSecuritySection(
                                sessions: profileController.sessions,
                                lastPasswordUpdatedLabel:
                                    profileController.lastPasswordUpdatedLabel,
                                onPasswordSimulated:
                                    profileController.simulatePasswordChange,
                                onRevokeSession:
                                    profileController.revokeSession,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceLg),
                        Expanded(
                          child: ProfileOrganisationContext(
                            organisation: org,
                            memberRole: profile.memberRole,
                            activePerspective: perspective,
                          ),
                        ),
                      ],
                    )
                  else ...[
                    ProfileOrganisationContext(
                      organisation: org,
                      memberRole: profile.memberRole,
                      activePerspective: perspective,
                    ),
                    const SizedBox(height: AppTokens.spaceLg),
                    ProfilePreferencesSection(
                      profile: profile,
                      onChanged: (updated) =>
                          profileController.updatePreferences(
                        perspective,
                        updated,
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceLg),
                    ProfileSecuritySection(
                      sessions: profileController.sessions,
                      lastPasswordUpdatedLabel:
                          profileController.lastPasswordUpdatedLabel,
                      onPasswordSimulated:
                          profileController.simulatePasswordChange,
                      onRevokeSession: profileController.revokeSession,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

