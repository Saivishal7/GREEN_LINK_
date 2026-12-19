import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../auth/widgets/auth_layout.dart';
import '../../demo/demo_session_controller.dart';
import '../../map_explorer/models/selected_location_result.dart';
import '../../map_explorer/widgets/gl_location_picker.dart';
import '../models/onboarding_models.dart';

/// Three-step Organisation Onboarding flow:
/// 1. Organisation Information
/// 2. Multi-Capability Selection (non-exclusive)
/// 3. Review & Confirmation
class OrganisationOnboardingPage extends StatefulWidget {
  final String? initialOrgName;
  final String? initialContact;

  const OrganisationOnboardingPage({
    super.key,
    this.initialOrgName,
    this.initialContact,
  });

  @override
  State<OrganisationOnboardingPage> createState() =>
      _OrganisationOnboardingPageState();
}

class _OrganisationOnboardingPageState
    extends State<OrganisationOnboardingPage> {
  final _step1FormKey = GlobalKey<FormState>();
  late final TextEditingController _orgNameCtrl;
  final _descriptionCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  late final TextEditingController _contactCtrl;
  final _websiteCtrl = TextEditingController();

  int _currentStep = 0;
  SelectedLocationResult? _pickedLocation;
  final Set<OrganisationCapabilityOption> _selectedCapabilities = {
    OrganisationCapabilityOption.collection,
  };
  String? _capabilityError;
  bool _confirmed = false;

  @override
  void initState() {
    super.initState();
    _orgNameCtrl = TextEditingController(text: widget.initialOrgName ?? '');
    _contactCtrl = TextEditingController(text: widget.initialContact ?? '');
  }

  @override
  void dispose() {
    _orgNameCtrl.dispose();
    _descriptionCtrl.dispose();
    _addressCtrl.dispose();
    _contactCtrl.dispose();
    _websiteCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (!(_step1FormKey.currentState?.validate() ?? false)) return;
      setState(() => _currentStep = 1);
      return;
    }

    if (_currentStep == 1) {
      if (_selectedCapabilities.isEmpty) {
        setState(() {
          _capabilityError = 'Select at least one capability to continue.';
        });
        return;
      }
      setState(() {
        _capabilityError = null;
        _currentStep = 2;
      });
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    }
  }

  void _toggleCapability(OrganisationCapabilityOption option) {
    setState(() {
      if (_selectedCapabilities.contains(option)) {
        _selectedCapabilities.remove(option);
      } else {
        _selectedCapabilities.add(option);
      }
      if (_selectedCapabilities.isNotEmpty) {
        _capabilityError = null;
      }
    });
  }

  void _confirmOnboarding() {
    setState(() => _confirmed = true);
  }

  void _enterDemoWorkspace() {
    demoSessionController.enterDemo();
    context.go(AppRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      eyebrow: 'Organisation Onboarding',
      title: 'Configure your organisation profile.',
      subtitle:
          'GreenLink supports multi-capability organisations across collection, sorting, repair, dismantling, recycling, and procurement.',
      maxFormWidth: 680,
      child: GlCard(
        backgroundColor: AppColors.white,
        child: _confirmed
            ? _buildConfirmedState()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StepProgressHeader(currentStep: _currentStep),
                  const SizedBox(height: AppTokens.spaceLg),
                  const Divider(color: AppColors.borderSubtle),
                  const SizedBox(height: AppTokens.spaceLg),
                  if (_currentStep == 0) _buildStep1Info(),
                  if (_currentStep == 1) _buildStep2Capabilities(),
                  if (_currentStep == 2) _buildStep3Review(),
                  const SizedBox(height: AppTokens.spaceXl),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppTokens.spaceSm,
                      runSpacing: AppTokens.spaceSm,
                      children: [
                        if (_currentStep > 0)
                          GlButton(
                            key: const Key('onboarding_back_button'),
                            label: 'Back',
                            variant: GlButtonVariant.outline,
                            icon: Icons.arrow_back,
                            iconTrailing: false,
                            onPressed: _previousStep,
                          )
                        else
                          const SizedBox.shrink(),
                        if (_currentStep < 2)
                          GlButton(
                            key: const Key('onboarding_next_button'),
                            label: 'Continue',
                            icon: Icons.arrow_forward,
                            onPressed: _nextStep,
                          )
                        else
                          GlButton(
                            key: const Key('onboarding_confirm_button'),
                            label: 'Confirm Setup (Preview)',
                            icon: Icons.check_circle_outline,
                            onPressed: _confirmOnboarding,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildStep1Info() {
    return Form(
      key: _step1FormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step 1: Organisation Information',
            style: AppTypography.subheading(fontSize: 22),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlTextField(
            key: const Key('onboarding_org_name'),
            controller: _orgNameCtrl,
            label: 'Organisation Name',
            hintText: 'Meridian Circular Systems',
            validator: (v) =>
                AuthValidators.requiredField(v, 'Organisation name'),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlTextField(
            key: const Key('onboarding_description'),
            controller: _descriptionCtrl,
            label: 'Description',
            hintText:
                'Describe your facility, operational scope, and target materials.',
            maxLines: 3,
            validator: (v) => AuthValidators.requiredField(v, 'Description'),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlTextField(
            key: const Key('onboarding_address'),
            controller: _addressCtrl,
            label: 'Facility / Registered Address',
            hintText: 'Plot 42, Electronic City Phase II, Bengaluru',
            validator: (v) => AuthValidators.requiredField(v, 'Address'),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              GlButton(
                key: const Key('onboarding_pick_location_btn'),
                label: 'Pick Location on Map',
                variant: GlButtonVariant.outline,
                icon: Icons.map_outlined,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                onPressed: () async {
                  final picked = await GlLocationPickerDialog.show(
                    context,
                    initialLocation: _pickedLocation,
                  );
                  if (picked != null && mounted) {
                    setState(() {
                      _pickedLocation = picked;
                      _addressCtrl.text = picked.formattedSummary;
                    });
                  }
                },
              ),
              if (_pickedLocation != null)
                GlStatusBadge(
                  label:
                      '${_pickedLocation!.latitude.toStringAsFixed(4)}, ${_pickedLocation!.longitude.toStringAsFixed(4)}',
                  tone: GlBadgeTone.ivory,
                ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlTextField(
            key: const Key('onboarding_contact'),
            controller: _contactCtrl,
            label: 'Contact Information',
            hintText: '+91 98765 43210 • ops@meridiancircular.in',
            validator: (v) =>
                AuthValidators.requiredField(v, 'Contact information'),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlTextField(
            key: const Key('onboarding_website'),
            controller: _websiteCtrl,
            label: 'Website (Optional)',
            hintText: 'https://meridiancircular.in',
            keyboardType: TextInputType.url,
          ),
        ],
      ),
    );
  }

  Widget _buildStep2Capabilities() {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step 2: Select Organisation Capabilities',
          style: AppTypography.subheading(fontSize: 22),
        ),
        const SizedBox(height: 6),
        Text(
          'Select all capabilities your organisation performs. Multiple selections are supported.',
          style: AppTypography.body(color: AppColors.charcoalMuted),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        LayoutBuilder(
          builder: (context, constraints) {
            const gap = AppTokens.spaceSm;
            final itemWidth =
                (constraints.maxWidth - gap * (columns - 1)) / columns;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final option in OrganisationCapabilityOption.values)
                  SizedBox(
                    width: itemWidth,
                    child: _CapabilityTile(
                      option: option,
                      selected: _selectedCapabilities.contains(option),
                      onTap: () => _toggleCapability(option),
                    ),
                  ),
              ],
            );
          },
        ),
        if (_capabilityError != null) ...[
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            _capabilityError!,
            style: AppTypography.body(color: AppColors.error)
                .copyWith(fontSize: 13),
          ),
        ],
      ],
    );
  }

  Widget _buildStep3Review() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step 3: Review & Confirmation',
          style: AppTypography.subheading(fontSize: 22),
        ),
        const SizedBox(height: 6),
        Text(
          'Confirm your details below. Backend persistence will connect in Serverpod integration.',
          style: AppTypography.body(color: AppColors.charcoalMuted),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          decoration: BoxDecoration(
            color: AppColors.ivory,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: Border.all(
              color: AppColors.charcoal,
              width: AppTokens.borderStandard,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ReviewRow(label: 'ORGANISATION', value: _orgNameCtrl.text),
              _ReviewRow(label: 'DESCRIPTION', value: _descriptionCtrl.text),
              _ReviewRow(label: 'ADDRESS', value: _addressCtrl.text),
              _ReviewRow(label: 'CONTACT', value: _contactCtrl.text),
              if (_websiteCtrl.text.trim().isNotEmpty)
                _ReviewRow(label: 'WEBSITE', value: _websiteCtrl.text.trim()),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                'SELECTED CAPABILITIES (${_selectedCapabilities.length})',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 10),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final cap in _selectedCapabilities)
                    GlStatusBadge(
                      label: cap.label,
                      tone: GlBadgeTone.mustard,
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmedState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GlStatusBadge(
          label: 'Onboarding Preview Saved',
          tone: GlBadgeTone.mustard,
          icon: Icons.check_circle_outline,
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          '${_orgNameCtrl.text} is ready.',
          style: AppTypography.heading(fontSize: 28),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        Text(
          'Mock preview complete with ${_selectedCapabilities.length} selected capabilities. Backend organisation creation will connect when Serverpod integration is enabled.',
          style: AppTypography.body(color: AppColors.charcoalMuted),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        Wrap(
          spacing: AppTokens.spaceMd,
          runSpacing: AppTokens.spaceMd,
          children: [
            GlButton(
              label: 'Explore GreenLink Demo',
              icon: Icons.play_arrow_rounded,
              onPressed: _enterDemoWorkspace,
            ),
            GlButton(
              label: 'Go to Sign In',
              variant: GlButtonVariant.outline,
              onPressed: () => context.go(AppRoutes.login),
            ),
          ],
        ),
      ],
    );
  }
}

class _StepProgressHeader extends StatelessWidget {
  final int currentStep;

  const _StepProgressHeader({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    const labels = ['01 Info', '02 Capabilities', '03 Review'];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (int i = 0; i < labels.length; i++)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: i == currentStep
                  ? AppColors.vermilion
                  : (i < currentStep ? AppColors.mustard : AppColors.ivory),
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(
                color: AppColors.charcoal,
                width: AppTokens.borderThin,
              ),
            ),
            child: Text(
              labels[i].toUpperCase(),
              style: AppTypography.eyebrow(
                color: i == currentStep ? AppColors.white : AppColors.charcoal,
              ).copyWith(fontSize: 11),
            ),
          ),
      ],
    );
  }
}

class _CapabilityTile extends StatelessWidget {
  final OrganisationCapabilityOption option;
  final bool selected;
  final VoidCallback onTap;

  const _CapabilityTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? AppColors.blush : AppColors.ivory,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: Border.all(
              color: AppColors.charcoal,
              width: selected
                  ? AppTokens.borderThick
                  : AppTokens.borderStandard,
            ),
            boxShadow: selected ? AppTokens.hardShadowSm : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                selected
                    ? Icons.check_box_rounded
                    : Icons.check_box_outline_blank_rounded,
                size: 20,
                color: selected ? AppColors.vermilion : AppColors.charcoal,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(option.icon, size: 15, color: AppColors.charcoal),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            option.label,
                            style: AppTypography.label(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      option.description,
                      style: AppTypography.body(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReviewRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: AppTypography.body(color: AppColors.charcoal),
          ),
        ],
      ),
    );
  }
}

