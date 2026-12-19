import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../widgets/auth_layout.dart';

/// Forgot Password Page (/forgot-password).
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _submitted = true);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'Password Recovery',
      title: 'Reset your password.',
      subtitle:
          'Enter your registered email address to request a password reset code.',
      child: GlCard(
        backgroundColor: AppColors.white,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Forgot Password',
                      style: AppTypography.subheading(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const GlStatusBadge(
                    label: 'Mock Preview',
                    tone: GlBadgeTone.ivory,
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceLg),
              GlTextField(
                key: const Key('forgot_email_field'),
                controller: _emailController,
                label: 'Email Address',
                hintText: 'operations@organisation.in',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.mail_outline_rounded,
                validator: AuthValidators.email,
                onSubmitted: (_) => _submit(),
              ),
              if (_submitted) ...[
                const SizedBox(height: AppTokens.spaceMd),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.successSurface,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.success),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Reset instructions prepared (mock preview) for ${_emailController.text.trim()}.',
                        style: AppTypography.label(
                          fontSize: 13,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlButton(
                        key: const Key('forgot_to_reset_button'),
                        label: 'Proceed to Reset Password',
                        variant: GlButtonVariant.outline,
                        icon: Icons.arrow_forward,
                        onPressed: () => context.go(AppRoutes.resetPassword),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppTokens.spaceLg),
              GlButton(
                key: const Key('forgot_submit_button'),
                label: 'Send Reset Code',
                fullWidth: true,
                icon: Icons.send_outlined,
                onPressed: _submit,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Center(
                child: TextButton(
                  onPressed: () => context.go(AppRoutes.login),
                  child: Text(
                    'Back to Sign In',
                    style: AppTypography.label(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.vermilion,
                    ),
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

