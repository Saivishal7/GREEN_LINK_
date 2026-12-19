import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../widgets/auth_layout.dart';

/// GreenLink Login Page (/login).
///
/// Frontend-only UI ready for Serverpod Email IDP integration.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;
  bool _isSubmitting = false;
  String? _statusMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isSubmitting = true;
      _statusMessage = null;
    });

    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
      _statusMessage =
          'Mock UI preview: Serverpod Email IDP login will connect here in backend integration. Use "Continue Exploring Demo" to enter the workspace.';
    });
  }

  void _continueDemo() {
    demoSessionController.enterDemo();
    context.go(AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'Account Access',
      title: 'Welcome back to GreenLink.',
      subtitle:
          'Sign in to coordinate collections, recovery batches, and verified secondary material lots.',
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
                      'Sign In',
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
                key: const Key('login_email_field'),
                controller: _emailController,
                label: 'Email Address',
                hintText: 'operations@organisation.in',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.mail_outline_rounded,
                validator: AuthValidators.email,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('login_password_field'),
                controller: _passwordController,
                label: 'Password',
                hintText: 'Enter your password',
                obscureText: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icons.lock_outline_rounded,
                validator: AuthValidators.password,
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        activeColor: AppColors.vermilion,
                        onChanged: (v) =>
                            setState(() => _rememberMe = v ?? false),
                      ),
                      Text(
                        'Remember me',
                        style: AppTypography.body().copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => context.go(AppRoutes.forgotPassword),
                    child: Text(
                      'Forgot password?',
                      style: AppTypography.label(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.vermilion,
                      ),
                    ),
                  ),
                ],
              ),
              if (_statusMessage != null) ...[
                const SizedBox(height: AppTokens.spaceMd),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(
                      color: AppColors.charcoal,
                      width: AppTokens.borderThin,
                    ),
                  ),
                  child: Text(
                    _statusMessage!,
                    style: AppTypography.body(color: AppColors.charcoal)
                        .copyWith(fontSize: 13),
                  ),
                ),
              ],
              const SizedBox(height: AppTokens.spaceLg),
              GlButton(
                key: const Key('login_submit_button'),
                label: 'Sign In',
                fullWidth: true,
                isLoading: _isSubmitting,
                icon: Icons.arrow_forward,
                onPressed: _submit,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlButton(
                key: const Key('login_continue_demo_button'),
                label: 'Continue Exploring Demo',
                variant: GlButtonVariant.outline,
                fullWidth: true,
                icon: Icons.play_arrow_rounded,
                onPressed: _continueDemo,
              ),
              const SizedBox(height: AppTokens.spaceLg),
              const Divider(color: AppColors.borderSubtle),
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                children: [
                  Text(
                    'New to GreenLink?',
                    style: AppTypography.body(color: AppColors.charcoalMuted),
                  ),
                  GestureDetector(
                    onTap: () => context.go(AppRoutes.register),
                    child: Text(
                      'Create an account',
                      style: AppTypography.label(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.vermilion,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

