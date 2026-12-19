import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../widgets/auth_layout.dart';

/// GreenLink Registration Page (/register).
///
/// Collects user and initial organisation details, validates all fields, and
/// transitions to Email Verification (/verify-email) in mock preview mode.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _orgNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _acceptedTerms = false;
  String? _termsError;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _orgNameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final formValid = _formKey.currentState?.validate() ?? false;
    setState(() {
      _termsError = _acceptedTerms
          ? null
          : 'You must accept the Terms & Conditions to continue';
    });

    if (!formValid || !_acceptedTerms) return;

    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    context.go(
      AppRoutes.verifyEmail,
      extra: {
        'email': _emailController.text.trim(),
        'organisationName': _orgNameController.text.trim(),
        'phone': _phoneController.text.trim(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'Organisation Registration',
      title: 'Join the circular material network.',
      subtitle:
          'Create your account and configure your organisation’s multi-capability profile.',
      maxFormWidth: 580,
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
                      'Create Account',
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
                key: const Key('register_full_name'),
                controller: _fullNameController,
                label: 'Full Name',
                hintText: 'Aarav Sharma',
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.person_outline_rounded,
                validator: (v) => AuthValidators.requiredField(v, 'Full name'),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('register_email'),
                controller: _emailController,
                label: 'Email Address',
                hintText: 'aarav@organisation.in',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.mail_outline_rounded,
                validator: AuthValidators.email,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('register_org_name'),
                controller: _orgNameController,
                label: 'Organisation Name',
                hintText: 'EcoCircuit Recovery Pvt. Ltd.',
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.apartment_rounded,
                validator: (v) =>
                    AuthValidators.requiredField(v, 'Organisation name'),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('register_phone'),
                controller: _phoneController,
                label: 'Phone Number',
                hintText: '+91 98765 43210',
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.phone_outlined,
                validator: AuthValidators.phone,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('register_password'),
                controller: _passwordController,
                label: 'Password',
                hintText: 'Minimum 8 characters',
                obscureText: true,
                textInputAction: TextInputAction.next,
                prefixIcon: Icons.lock_outline_rounded,
                validator: AuthValidators.password,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('register_confirm_password'),
                controller: _confirmPasswordController,
                label: 'Confirm Password',
                hintText: 'Re-enter your password',
                obscureText: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icons.lock_outline_rounded,
                validator: (v) => AuthValidators.confirmPassword(
                  v,
                  _passwordController.text,
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    key: const Key('register_terms_checkbox'),
                    value: _acceptedTerms,
                    activeColor: AppColors.vermilion,
                    onChanged: (v) => setState(() {
                      _acceptedTerms = v ?? false;
                      if (_acceptedTerms) _termsError = null;
                    }),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        'I accept the GreenLink Terms & Conditions and Circular Traceability Data Policy.',
                        style: AppTypography.body(color: AppColors.charcoalMuted)
                            .copyWith(fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
              if (_termsError != null) ...[
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 4),
                  child: Text(
                    _termsError!,
                    style: AppTypography.body(color: AppColors.error)
                        .copyWith(fontSize: 12),
                  ),
                ),
              ],
              const SizedBox(height: AppTokens.spaceLg),
              GlButton(
                key: const Key('register_submit_button'),
                label: 'Create Account & Continue',
                fullWidth: true,
                isLoading: _isSubmitting,
                icon: Icons.arrow_forward,
                onPressed: _submit,
              ),
              const SizedBox(height: AppTokens.spaceLg),
              const Divider(color: AppColors.borderSubtle),
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                children: [
                  Text(
                    'Already registered?',
                    style: AppTypography.body(color: AppColors.charcoalMuted),
                  ),
                  GestureDetector(
                    onTap: () => context.go(AppRoutes.login),
                    child: Text(
                      'Sign In',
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

