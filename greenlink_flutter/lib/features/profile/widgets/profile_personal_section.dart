import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/models/demo_persona.dart';
import '../models/profile_models.dart';

/// Displays personal profile details with inline editing, validation, and Demo Mode feedback.
class ProfilePersonalSection extends StatefulWidget {
  final UserProfileModel profile;
  final DemoOrganisationContext organisation;
  final void Function({
    required String fullName,
    required String email,
    required String phone,
    required String designation,
  }) onSave;

  const ProfilePersonalSection({
    super.key,
    required this.profile,
    required this.organisation,
    required this.onSave,
  });

  @override
  State<ProfilePersonalSection> createState() => _ProfilePersonalSectionState();
}

class _ProfilePersonalSectionState extends State<ProfilePersonalSection> {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;

  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _designationCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.profile.fullName);
    _emailCtrl = TextEditingController(text: widget.profile.email);
    _phoneCtrl = TextEditingController(text: widget.profile.phone);
    _designationCtrl = TextEditingController(text: widget.profile.designation);
  }

  @override
  void didUpdateWidget(covariant ProfilePersonalSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.profile.fullName != widget.profile.fullName ||
        oldWidget.profile.email != widget.profile.email) {
      _nameCtrl.text = widget.profile.fullName;
      _emailCtrl.text = widget.profile.email;
      _phoneCtrl.text = widget.profile.phone;
      _designationCtrl.text = widget.profile.designation;
      _isEditing = false;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _designationCtrl.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSave(
      fullName: _nameCtrl.text,
      email: _emailCtrl.text,
      phone: _phoneCtrl.text,
      designation: _designationCtrl.text,
    );
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Profile details updated.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.profile;

    return GlCard(
      key: const Key('profile_personal_card'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.vermilion,
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                      border: Border.all(
                        color: AppColors.charcoal,
                        width: AppTokens.borderStandard,
                      ),
                    ),
                    child: Text(
                      p.initials,
                      style: AppTypography.heading(
                        color: AppColors.white,
                        fontSize: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.fullName,
                          style: AppTypography.subheading(fontSize: 22),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          p.designation,
                          style: AppTypography.body(
                            color: AppColors.charcoalMuted,
                          ).copyWith(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              GlButton(
                key: const Key('profile_edit_toggle_btn'),
                label: _isEditing ? 'Cancel Edit' : 'Edit Profile',
                variant: _isEditing
                    ? GlButtonVariant.outline
                    : GlButtonVariant.primary,
                icon: _isEditing ? Icons.close : Icons.edit_outlined,
                onPressed: () => setState(() => _isEditing = !_isEditing),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const Divider(),
          const SizedBox(height: AppTokens.spaceMd),
          if (_isEditing)
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlTextField(
                    key: const Key('profile_name_field'),
                    label: 'Full Name',
                    controller: _nameCtrl,
                    validator: (v) => (v == null || v.trim().length < 2)
                        ? 'Enter your full name (min 2 characters).'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  GlTextField(
                    key: const Key('profile_email_field'),
                    label: 'Email Address',
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'Enter a valid email address.'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  GlTextField(
                    key: const Key('profile_phone_field'),
                    label: 'Phone Number',
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    validator: (v) => (v == null || v.trim().length < 8)
                        ? 'Enter a valid phone number.'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  GlTextField(
                    key: const Key('profile_designation_field'),
                    label: 'Designation',
                    controller: _designationCtrl,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Designation is required.'
                        : null,
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  GlButton(
                    key: const Key('profile_save_btn'),
                    label: 'Save Personal Details (Demo)',
                    icon: Icons.check_rounded,
                    onPressed: _handleSave,
                  ),
                ],
              ),
            )
          else
            Wrap(
              spacing: 28,
              runSpacing: 14,
              children: [
                _InfoField(label: 'Email', value: p.email),
                _InfoField(label: 'Phone', value: p.phone),
                _InfoField(
                  label: 'Active Organisation',
                  value: widget.organisation.name,
                ),
                _InfoField(label: 'Member Role', value: p.memberRole.label),
                _InfoField(
                  label: 'Account Created',
                  value: p.accountCreatedDate,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _InfoField extends StatelessWidget {
  final String label;
  final String value;

  const _InfoField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: AppTypography.label(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

