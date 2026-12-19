import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/organisation_models.dart';

class OrgProfileTab extends StatefulWidget {
  final OrganisationProfileModel profile;
  final ValueChanged<OrganisationProfileModel> onSave;

  const OrgProfileTab({
    super.key,
    required this.profile,
    required this.onSave,
  });

  @override
  State<OrgProfileTab> createState() => _OrgProfileTabState();
}

class _OrgProfileTabState extends State<OrgProfileTab> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _initialsCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _websiteCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _stateCtrl;
  late final TextEditingController _pinCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.profile.name);
    _initialsCtrl = TextEditingController(text: widget.profile.initials);
    _descCtrl = TextEditingController(text: widget.profile.description);
    _emailCtrl = TextEditingController(text: widget.profile.email);
    _phoneCtrl = TextEditingController(text: widget.profile.phone);
    _websiteCtrl = TextEditingController(text: widget.profile.website);
    _addressCtrl = TextEditingController(text: widget.profile.address);
    _cityCtrl = TextEditingController(text: widget.profile.city);
    _stateCtrl = TextEditingController(text: widget.profile.state);
    _pinCtrl = TextEditingController(text: widget.profile.pinCode);
  }

  @override
  void didUpdateWidget(covariant OrgProfileTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.profile.id != widget.profile.id) {
      _nameCtrl.text = widget.profile.name;
      _initialsCtrl.text = widget.profile.initials;
      _descCtrl.text = widget.profile.description;
      _emailCtrl.text = widget.profile.email;
      _phoneCtrl.text = widget.profile.phone;
      _websiteCtrl.text = widget.profile.website;
      _addressCtrl.text = widget.profile.address;
      _cityCtrl.text = widget.profile.city;
      _stateCtrl.text = widget.profile.state;
      _pinCtrl.text = widget.profile.pinCode;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _initialsCtrl.dispose();
    _descCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _websiteCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final updated = widget.profile.copyWith(
      name: _nameCtrl.text.trim(),
      initials: _initialsCtrl.text.trim().toUpperCase(),
      description: _descCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      website: _websiteCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
      city: _cityCtrl.text.trim(),
      state: _stateCtrl.text.trim(),
      pinCode: _pinCtrl.text.trim(),
    );
    widget.onSave(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Demo Mode: Organisation profile updated locally (not persisted to backend).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return GlCard(
      backgroundColor: AppColors.white,
      child: Form(
        key: _formKey,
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
                  'Edit Organisation Profile',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const GlStatusBadge(
                  label: 'Simulated Save',
                  tone: GlBadgeTone.mustard,
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceLg),
            if (isDesktop)
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: GlTextField(
                      key: const Key('org_profile_name'),
                      controller: _nameCtrl,
                      label: 'Organisation Name',
                      validator: (v) =>
                          AuthValidators.requiredField(v, 'Organisation name'),
                    ),
                  ),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    flex: 1,
                    child: GlTextField(
                      key: const Key('org_profile_initials'),
                      controller: _initialsCtrl,
                      label: 'Avatar Initials',
                      validator: (v) =>
                          AuthValidators.requiredField(v, 'Initials'),
                    ),
                  ),
                ],
              )
            else ...[
              GlTextField(
                key: const Key('org_profile_name'),
                controller: _nameCtrl,
                label: 'Organisation Name',
                validator: (v) =>
                    AuthValidators.requiredField(v, 'Organisation name'),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('org_profile_initials'),
                controller: _initialsCtrl,
                label: 'Avatar Initials',
                validator: (v) => AuthValidators.requiredField(v, 'Initials'),
              ),
            ],
            const SizedBox(height: AppTokens.spaceMd),
            GlTextField(
              controller: _descCtrl,
              label: 'Description',
              maxLines: 3,
              validator: (v) => AuthValidators.requiredField(v, 'Description'),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            GlTextField(
              controller: _emailCtrl,
              label: 'Contact Email',
              keyboardType: TextInputType.emailAddress,
              validator: AuthValidators.email,
            ),
            const SizedBox(height: AppTokens.spaceMd),
            GlTextField(
              controller: _phoneCtrl,
              label: 'Phone Number',
              keyboardType: TextInputType.phone,
              validator: AuthValidators.phone,
            ),
            const SizedBox(height: AppTokens.spaceMd),
            GlTextField(
              controller: _websiteCtrl,
              label: 'Website',
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: AppTokens.spaceMd),
            GlTextField(
              controller: _addressCtrl,
              label: 'Street Address',
              validator: (v) => AuthValidators.requiredField(v, 'Address'),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Wrap(
              spacing: AppTokens.spaceMd,
              runSpacing: AppTokens.spaceMd,
              children: [
                SizedBox(
                  width: isDesktop ? 220 : double.infinity,
                  child: GlTextField(
                    controller: _cityCtrl,
                    label: 'City',
                    validator: (v) => AuthValidators.requiredField(v, 'City'),
                  ),
                ),
                SizedBox(
                  width: isDesktop ? 160 : double.infinity,
                  child: GlTextField(
                    controller: _stateCtrl,
                    label: 'State',
                    validator: (v) => AuthValidators.requiredField(v, 'State'),
                  ),
                ),
                SizedBox(
                  width: isDesktop ? 160 : double.infinity,
                  child: GlTextField(
                    controller: _pinCtrl,
                    label: 'PIN Code',
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                        AuthValidators.requiredField(v, 'PIN Code'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.spaceLg),
            GlButton(
              key: const Key('org_profile_save_button'),
              label: 'Save Changes (Demo)',
              icon: Icons.check_circle_outline,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

