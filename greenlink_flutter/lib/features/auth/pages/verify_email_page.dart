import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../widgets/auth_layout.dart';

/// Email Verification Pending Screen (/verify-email).
///
/// Displays target email address, resend verification action, and Continue
/// button to proceed to Organisation Onboarding in demo preview mode.
class VerifyEmailPage extends StatefulWidget {
  final String email;
  final String? organisationName;
  final String? phone;

  const VerifyEmailPage({
    super.key,
    required this.email,
    this.organisationName,
    this.phone,
  });

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  bool _resent = false;

  void _resendVerification() {
    setState(() => _resent = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Mock preview: Verification code resent to ${widget.email}.',
        ),
      ),
    );
  }

  void _continueToOnboarding() {
    context.go(
      AppRoutes.roleSelection,
      extra: {
        'organisationName': widget.organisationName,
        'contact': widget.phone ?? widget.email,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'Email Verification',
      title: 'Verify your email address.',
      subtitle:
          'Confirming your inbox protects chain-of-custody records and organisation approvals.',
      child: GlCard(
        backgroundColor: AppColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: const [
                GlStatusBadge(
                  label: 'Verification Pending',
                  tone: GlBadgeTone.mustard,
                  icon: Icons.mark_email_unread_outlined,
                ),
                GlStatusBadge(
                  label: 'Demo Behaviour',
                  tone: GlBadgeTone.ivory,
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceLg),
            Text(
              'Check your inbox',
              style: AppTypography.subheading(fontSize: 24),
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Text(
              'We sent a verification link / code to:',
              style: AppTypography.body(color: AppColors.charcoalMuted),
            ),
            const SizedBox(height: AppTokens.spaceSm),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.ivory,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(
                  color: AppColors.charcoal,
                  width: AppTokens.borderStandard,
                ),
              ),
              child: Text(
                widget.email,
                style: AppTypography.label(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Text(
              'In this frontend-only preview, no email is dispatched. Select Continue to proceed to Organisation Onboarding.',
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 13),
            ),
            if (_resent) ...[
              const SizedBox(height: AppTokens.spaceMd),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.successSurface,
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(color: AppColors.success),
                ),
                child: Text(
                  'Verification request refreshed (mock preview).',
                  style: AppTypography.label(
                    fontSize: 13,
                    color: AppColors.success,
                  ),
                ),
              ),
            ],
            const SizedBox(height: AppTokens.spaceLg),
            GlButton(
              key: const Key('verify_email_continue_button'),
              label: 'Continue to Organisation Setup',
              fullWidth: true,
              icon: Icons.arrow_forward,
              onPressed: _continueToOnboarding,
            ),
            const SizedBox(height: AppTokens.spaceSm),
            GlButton(
              key: const Key('verify_email_resend_button'),
              label: 'Resend Verification',
              variant: GlButtonVariant.outline,
              fullWidth: true,
              icon: Icons.refresh,
              onPressed: _resendVerification,
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Center(
              child: TextButton(
                onPressed: () => context.go(AppRoutes.login),
                child: Text(
                  'Back to Sign In',
                  style: AppTypography.label(
                    fontSize: 13,
                    color: AppColors.charcoalMuted,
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

