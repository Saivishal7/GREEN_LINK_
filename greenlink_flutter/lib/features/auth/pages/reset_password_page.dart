import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../widgets/auth_layout.dart';

/// Reset Password Page (/reset-password).
class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _completed = false;

  @override
  void dispose() {
    _codeController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _completed = true);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'Password Recovery',
      title: 'Set a new password.',
      subtitle:
          'Enter the verification code and choose a strong password for your account.',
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
                      'Reset Password',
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
                key: const Key('reset_code_field'),
                controller: _codeController,
                label: 'Verification Code',
                hintText: 'Enter 6-digit code',
                validator: (v) =>
                    AuthValidators.requiredField(v, 'Verification code'),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('reset_password_field'),
                controller: _passwordController,
                label: 'New Password',
                hintText: 'Minimum 8 characters',
                obscureText: true,
                validator: AuthValidators.password,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('reset_confirm_field'),
                controller: _confirmController,
                label: 'Confirm New Password',
                hintText: 'Re-enter new password',
                obscureText: true,
                validator: (v) => AuthValidators.confirmPassword(
                  v,
                  _passwordController.text,
                ),
              ),
              if (_completed) ...[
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
                    'Password updated (mock preview). You can now return to Sign In.',
                    style: AppTypography.label(
                      fontSize: 13,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppTokens.spaceLg),
              GlButton(
                key: const Key('reset_submit_button'),
                label: 'Update Password',
                fullWidth: true,
                icon: Icons.check_circle_outline,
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

