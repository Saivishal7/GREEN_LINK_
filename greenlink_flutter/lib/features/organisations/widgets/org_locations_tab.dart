import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../map_explorer/models/selected_location_result.dart';
import '../../map_explorer/widgets/gl_location_picker.dart';
import '../models/organisation_models.dart';

class OrgLocationsTab extends StatelessWidget {
  final List<OrganisationFacilityModel> facilities;
  final ValueChanged<OrganisationFacilityModel> onAddFacility;
  final ValueChanged<OrganisationFacilityModel> onEditFacility;

  const OrgLocationsTab({
    super.key,
    required this.facilities,
    required this.onAddFacility,
    required this.onEditFacility,
  });

  Future<void> _showFacilityDialog(
    BuildContext context, {
    OrganisationFacilityModel? existing,
  }) async {
    final model = await showDialog<OrganisationFacilityModel>(
      context: context,
      builder: (_) => _FacilityDialog(existing: existing),
    );
    if (model != null) {
      if (existing == null) {
        onAddFacility(model);
      } else {
        onEditFacility(model);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppTokens.spaceMd,
                runSpacing: AppTokens.spaceSm,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Locations & Facilities (${facilities.length})',
                        style: AppTypography.subheading(fontSize: 22),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Organisations can operate multiple facility types across regions.',
                        style: AppTypography.body(color: AppColors.charcoalMuted)
                            .copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                  GlButton(
                    key: const Key('add_facility_button'),
                    label: 'Add Facility',
                    icon: Icons.add_location_alt_outlined,
                    iconTrailing: false,
                    onPressed: () => _showFacilityDialog(context),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceLg),
              LayoutBuilder(
                builder: (context, constraints) {
                  const gap = AppTokens.spaceMd;
                  final cardWidth =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;

                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final facility in facilities)
                        SizedBox(
                          width: cardWidth,
                          child: _FacilityCard(
                            facility: facility,
                            onEdit: () => _showFacilityDialog(
                              context,
                              existing: facility,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FacilityCard extends StatelessWidget {
  final OrganisationFacilityModel facility;
  final VoidCallback onEdit;

  const _FacilityCard({
    required this.facility,
    required this.onEdit,
  });

  GlBadgeTone _statusTone(FacilityOperationalStatus status) {
    return switch (status) {
      FacilityOperationalStatus.operational => GlBadgeTone.mustard,
      FacilityOperationalStatus.maintenance => GlBadgeTone.vermilion,
      FacilityOperationalStatus.standby => GlBadgeTone.ivory,
    };
  }

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.ivory,
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              GlStatusBadge(
                label: facility.type.label,
                tone: GlBadgeTone.charcoal,
              ),
              GlStatusBadge(
                label: facility.status.label,
                tone: _statusTone(facility.status),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            facility.name,
            style: AppTypography.subheading(fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text(
            facility.address,
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            facility.contact,
            style: AppTypography.label(
              fontSize: 12,
              color: AppColors.charcoal,
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final cap in facility.supportedCapabilities)
                GlStatusBadge(label: cap.label, tone: GlBadgeTone.blush),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          GlButton(
            label: 'Edit Facility',
            variant: GlButtonVariant.outline,
            icon: Icons.edit_outlined,
            iconTrailing: false,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}

class _FacilityDialog extends StatefulWidget {
  final OrganisationFacilityModel? existing;

  const _FacilityDialog({this.existing});

  @override
  State<_FacilityDialog> createState() => _FacilityDialogState();
}

class _FacilityDialogState extends State<_FacilityDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _contactCtrl;
  late FacilityType _selectedType;
  late FacilityOperationalStatus _selectedStatus;
  late Set<OrganisationCapability> _selectedCaps;
  SelectedLocationResult? _pickedLocation;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.name ?? '');
    _addressCtrl = TextEditingController(text: widget.existing?.address ?? '');
    _contactCtrl = TextEditingController(text: widget.existing?.contact ?? '');
    _selectedType = widget.existing?.type ?? FacilityType.collectionCentre;
    _selectedStatus =
        widget.existing?.status ?? FacilityOperationalStatus.operational;
    _selectedCaps = {
      ...(widget.existing?.supportedCapabilities ??
          [OrganisationCapability.collection]),
    };
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _contactCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.existing == null
                      ? 'Add Facility (Demo)'
                      : 'Edit Facility (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('facility_name_field'),
                  controller: _nameCtrl,
                  label: 'Facility Name',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Facility name'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'FACILITY TYPE',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<FacilityType>(
                  initialValue: _selectedType,
                  isExpanded: true,
                  items: [
                    for (final t in FacilityType.values)
                      DropdownMenuItem(value: t, child: Text(t.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedType = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('facility_address_field'),
                  controller: _addressCtrl,
                  label: 'Address',
                  validator: (v) => AuthValidators.requiredField(v, 'Address'),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    GlButton(
                      key: const Key('facility_pick_location_btn'),
                      label: 'Pick on Map',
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
                  key: const Key('facility_contact_field'),
                  controller: _contactCtrl,
                  label: 'Contact Information',
                  validator: (v) => AuthValidators.requiredField(v, 'Contact'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'OPERATIONAL STATUS',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<FacilityOperationalStatus>(
                  initialValue: _selectedStatus,
                  isExpanded: true,
                  items: [
                    for (final s in FacilityOperationalStatus.values)
                      DropdownMenuItem(value: s, child: Text(s.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedStatus = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'SUPPORTED CAPABILITIES',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final cap in OrganisationCapability.values)
                      FilterChip(
                        label: Text(cap.label),
                        selected: _selectedCaps.contains(cap),
                        selectedColor: AppColors.blush,
                        onSelected: (checked) {
                          setState(() {
                            if (checked) {
                              _selectedCaps.add(cap);
                            } else if (_selectedCaps.length > 1) {
                              _selectedCaps.remove(cap);
                            }
                          });
                        },
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GlButton(
                      label: 'Cancel',
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    GlButton(
                      key: const Key('facility_save_button'),
                      label: widget.existing == null ? 'Add Facility' : 'Save',
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          Navigator.of(context).pop(
                            OrganisationFacilityModel(
                              id: widget.existing?.id ??
                                  'fac-${DateTime.now().millisecondsSinceEpoch}',
                              name: _nameCtrl.text.trim(),
                              type: _selectedType,
                              address: _addressCtrl.text.trim(),
                              contact: _contactCtrl.text.trim(),
                              supportedCapabilities: _selectedCaps.toList(),
                              status: _selectedStatus,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

