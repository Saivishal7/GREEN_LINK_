import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../models/profile_models.dart';

/// Frontend security demonstration: password change, active sessions, and sign-out.
class ProfileSecuritySection extends StatefulWidget {
  final List<DemoSecuritySession> sessions;
  final String lastPasswordUpdatedLabel;
  final VoidCallback onPasswordSimulated;
  final ValueChanged<String> onRevokeSession;

  const ProfileSecuritySection({
    super.key,
    required this.sessions,
    required this.lastPasswordUpdatedLabel,
    required this.onPasswordSimulated,
    required this.onRevokeSession,
  });

  @override
  State<ProfileSecuritySection> createState() => _ProfileSecuritySectionState();
}

class _ProfileSecuritySectionState extends State<ProfileSecuritySection> {
  final _pwdFormKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _showChangePassword = false;

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submitPassword() {
    if (!_pwdFormKey.currentState!.validate()) return;
    widget.onPasswordSimulated();
    _currentCtrl.clear();
    _newCtrl.clear();
    _confirmCtrl.clear();
    setState(() => _showChangePassword = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Password change simulated in Demo Mode (not connected to Serverpod auth).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlCard(
      key: const Key('profile_security_card'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Text(
                'Security & Sessions',
                style: AppTypography.subheading(fontSize: 20),
              ),
              const GlStatusBadge(
                label: 'Simulated Auth UI',
                tone: GlBadgeTone.blush,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Demo security controls. Real credential updates and JWT revocation will connect to Serverpod Auth.',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: AppTokens.spaceMd),

          // Password section
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.ivory,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(
                color: AppColors.charcoal,
                width: AppTokens.borderThin,
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Account Password & 2FA Status',
                      style: AppTypography.label(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Last rotated: ${widget.lastPasswordUpdatedLabel} • 2FA: Email OTP (Preview)',
                      style: AppTypography.body(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 12),
                    ),
                  ],
                ),
                GlButton(
                  key: const Key('profile_change_pwd_toggle_btn'),
                  label: _showChangePassword ? 'Close' : 'Change Password',
                  variant: GlButtonVariant.outline,
                  onPressed: () => setState(
                    () => _showChangePassword = !_showChangePassword,
                  ),
                ),
              ],
            ),
          ),

          if (_showChangePassword) ...[
            const SizedBox(height: AppTokens.spaceMd),
            Form(
              key: _pwdFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlTextField(
                    label: 'Current Password',
                    controller: _currentCtrl,
                    obscureText: true,
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'Enter your current password.'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  GlTextField(
                    label: 'New Password',
                    controller: _newCtrl,
                    obscureText: true,
                    validator: (v) => (v == null || v.length < 8)
                        ? 'Minimum 8 characters required.'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  GlTextField(
                    label: 'Confirm New Password',
                    controller: _confirmCtrl,
                    obscureText: true,
                    validator: (v) => v != _newCtrl.text
                        ? 'Passwords do not match.'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  GlButton(
                    key: const Key('profile_submit_pwd_btn'),
                    label: 'Update Password (Demo)',
                    onPressed: _submitPassword,
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: AppTokens.spaceLg),
          Text(
            'ACTIVE SESSIONS (${widget.sessions.length})',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 11),
          ),
          const SizedBox(height: 8),
          for (final session in widget.sessions) ...[
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppColors.ivorySubtle,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(
                  color: AppColors.borderSubtle,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    session.isCurrent
                        ? Icons.laptop_mac_rounded
                        : Icons.devices_other_rounded,
                    size: 18,
                    color: AppColors.charcoal,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          session.deviceLabel,
                          style: AppTypography.label(fontSize: 13),
                        ),
                        Text(
                          '${session.location} • ${session.lastActive}',
                          style:
                              AppTypography.body(color: AppColors.charcoalMuted)
                                  .copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  if (session.isCurrent)
                    const GlStatusBadge(
                      label: 'Current',
                      tone: GlBadgeTone.mustard,
                    )
                  else
                    TextButton(
                      onPressed: () {
                        widget.onRevokeSession(session.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Session revoked in Demo Mode.'),
                          ),
                        );
                      },
                      child: const Text('Revoke'),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppTokens.spaceMd),
          GlButton(
            key: const Key('profile_sign_out_btn'),
            label: 'Sign Out / Exit Demo Session',
            variant: GlButtonVariant.outline,
            icon: Icons.logout_rounded,
            onPressed: () {
              demoSessionController.exitDemo();
              context.go(AppRoutes.landing);
            },
          ),
        ],
      ),
    );
  }
}

