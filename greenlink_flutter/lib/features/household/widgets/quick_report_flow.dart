import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/services/collections_controller.dart';
import '../../demo/demo_session_controller.dart';
import '../../map_explorer/models/selected_location_result.dart';
import '../../map_explorer/services/location_utils.dart';
import '../../map_explorer/services/photon_geocoding_provider.dart';
import '../../map_explorer/widgets/gl_location_picker.dart';

/// Frictionless material reporting dialog for household users.
///
/// Primary inputs: Material Type and Quantity (+ Unit).
/// Pickup location, schedule, and photo are strictly optional.
class QuickReportFlowDialog extends StatefulWidget {
  final Future<GeolocationResult> Function()? currentLocationFetcher;
  final PhotonGeocodingProvider? geocodingProvider;

  const QuickReportFlowDialog({
    super.key,
    this.currentLocationFetcher,
    this.geocodingProvider,
  });

  static Future<bool?> show(
    BuildContext context, {
    Future<GeolocationResult> Function()? currentLocationFetcher,
    PhotonGeocodingProvider? geocodingProvider,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => QuickReportFlowDialog(
        currentLocationFetcher: currentLocationFetcher,
        geocodingProvider: geocodingProvider,
      ),
    );
  }

  @override
  State<QuickReportFlowDialog> createState() => _QuickReportFlowDialogState();
}

class _QuickReportFlowDialogState extends State<QuickReportFlowDialog> {
  final _formKey = GlobalKey<FormState>();

  static const List<({String label, IconData icon})> _materials = [
    (label: 'Paper', icon: Icons.description_outlined),
    (label: 'Plastic', icon: Icons.local_drink_outlined),
    (label: 'Metal', icon: Icons.settings_outlined),
    (label: 'Glass', icon: Icons.wine_bar_outlined),
    (label: 'E-waste', icon: Icons.devices_other_outlined),
    (label: 'Other', icon: Icons.category_outlined),
  ];

  static const List<String> _units = ['kg', 'Items', 'Bags'];

  static const List<({String label, int daysAhead})> _schedules = [
    (label: 'Flexible (Next available)', daysAhead: 2),
    (label: 'Tomorrow Morning (9 AM – 12 PM)', daysAhead: 1),
    (label: 'Tomorrow Afternoon (2 PM – 5 PM)', daysAhead: 1),
    (label: 'Weekend Slot (Sat 10 AM – 1 PM)', daysAhead: 3),
  ];

  String _selectedMaterial = 'E-waste';
  final _qtyCtrl = TextEditingController(text: '5');
  String _selectedUnit = 'kg';

  final _addressCtrl = TextEditingController();
  SelectedLocationResult? _pickedLocation;
  bool _locating = false;
  String? _locationNotice;

  int _scheduleIdx = 0;
  GlPickedImage? _photo;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _useCurrentLocation() async {
    setState(() {
      _locating = true;
      _locationNotice = null;
    });

    final fetcher =
        widget.currentLocationFetcher ?? GeolocationService.getCurrentLocation;
    final res = await fetcher();
    if (!mounted) return;

    if (res.isSuccess && res.point != null) {
      final pt = res.point!;
      final loc = SelectedLocationResult(
        address: 'Current Location',
        city: '',
        state: '',
        pinCode: null,
        latitude: pt.latitude,
        longitude: pt.longitude,
      );
      setState(() {
        _locating = false;
        _pickedLocation = loc;
        _locationNotice = null;
        if (_addressCtrl.text.trim().isEmpty) {
          _addressCtrl.text =
              'Current Location (${pt.latitude.toStringAsFixed(4)}, ${pt.longitude.toStringAsFixed(4)})';
        }
      });
    } else {
      setState(() {
        _locating = false;
        _locationNotice = res.errorMessage ??
            'Location unavailable. You can still submit without an address.';
      });
    }
  }

  Future<void> _openMapPicker() async {
    final picked = await GlLocationPickerDialog.show(
      context,
      initialLocation: _pickedLocation,
      geocodingProvider: widget.geocodingProvider,
      currentLocationFetcher: widget.currentLocationFetcher,
    );
    if (picked != null && mounted) {
      setState(() {
        _pickedLocation = picked;
        _locationNotice = null;
        final summary = picked.formattedSummary;
        _addressCtrl.text = summary.isNotEmpty
            ? summary
            : 'Pinned Location (${picked.latitude.toStringAsFixed(4)}, ${picked.longitude.toStringAsFixed(4)})';
      });
    }
  }

  String _resolvedPickupAddress() {
    final typed = _addressCtrl.text.trim();
    final picked = _pickedLocation;
    if (picked != null) {
      final coordTag =
          '(${picked.latitude.toStringAsFixed(4)}, ${picked.longitude.toStringAsFixed(4)})';
      if (typed.isEmpty) {
        return 'Pinned Location $coordTag';
      }
      if (!typed.contains(picked.latitude.toStringAsFixed(4))) {
        return '$typed $coordTag';
      }
      return typed;
    }
    if (typed.isNotEmpty) return typed;
    return 'Pickup location not specified';
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final qty = double.parse(_qtyCtrl.text.trim());
    final org = demoSessionController.activeOrganisation;
    final schedule = _schedules[_scheduleIdx];

    collectionsController.createRequest(
      materialTitle:
          'Household $_selectedMaterial (${qty.toStringAsFixed(0)} $_selectedUnit)',
      materialCategory: _selectedMaterial,
      description: 'Household pickup • ${schedule.label}',
      estimatedQuantity: qty,
      unit: _selectedUnit,
      sourceOrg: org,
      pickupAddress: _resolvedPickupAddress(),
      contactInfo: '+91 98451 11223',
      preferredPickupDate:
          DateTime.now().add(Duration(days: schedule.daysAhead)),
    );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      key: const Key('household_quick_report_dialog'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Quick Material Report',
                        style: AppTypography.subheading(fontSize: 22),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.close, color: AppColors.charcoal),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Select your material and quantity to request a pickup.',
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 14),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                // 1. Material Type (Required)
                Text(
                  'MATERIAL TYPE',
                  style: AppTypography.eyebrow(color: AppColors.charcoal),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  key: const Key('hh_material_dropdown'),
                  initialValue: _selectedMaterial,
                  isExpanded: true,
                  items: [
                    for (final mat in _materials)
                      DropdownMenuItem(
                        value: mat.label,
                        child: Row(
                          children: [
                            Icon(mat.icon, size: 18, color: AppColors.charcoal),
                            const SizedBox(width: 8),
                            Text(mat.label),
                          ],
                        ),
                      ),
                  ],
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Select a material type'
                      : null,
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedMaterial = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),

                // 2. Quantity + Unit
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: GlTextField(
                        key: const Key('hh_qty_field'),
                        controller: _qtyCtrl,
                        label: 'Quantity',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final n = double.tryParse((v ?? '').trim());
                          if (n == null || n <= 0) return 'Enter > 0';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'UNIT',
                            style: AppTypography.eyebrow(
                              color: AppColors.charcoal,
                            ),
                          ),
                          const SizedBox(height: AppTokens.spaceSm),
                          DropdownButtonFormField<String>(
                            key: const Key('hh_unit_dropdown'),
                            initialValue: _selectedUnit,
                            isExpanded: true,
                            items: [
                              for (final u in _units)
                                DropdownMenuItem(value: u, child: Text(u)),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _selectedUnit = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),

                // 3. Optional Pickup Location
                Text(
                  'PICKUP LOCATION (OPTIONAL)',
                  style: AppTypography.eyebrow(color: AppColors.charcoalMuted),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlButton(
                      key: const Key('hh_use_current_location_btn'),
                      label: _locating ? 'Locating...' : 'Use Current Location',
                      variant: GlButtonVariant.outline,
                      icon: Icons.my_location_rounded,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      onPressed: _locating ? null : _useCurrentLocation,
                    ),
                    GlButton(
                      key: const Key('hh_pick_map_btn'),
                      label: 'Pick on Map',
                      variant: GlButtonVariant.outline,
                      icon: Icons.map_outlined,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      onPressed: _openMapPicker,
                    ),
                  ],
                ),
                if (_pickedLocation != null) ...[
                  const SizedBox(height: 8),
                  GlStatusBadge(
                    key: const Key('hh_location_coords_badge'),
                    label:
                        'Pin: ${_pickedLocation!.latitude.toStringAsFixed(4)}, ${_pickedLocation!.longitude.toStringAsFixed(4)}',
                    tone: GlBadgeTone.mustard,
                  ),
                ],
                if (_locationNotice != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    key: const Key('hh_location_notice'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.ivorySubtle,
                      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                      border: Border.all(color: AppColors.charcoal),
                    ),
                    child: Text(
                      _locationNotice!,
                      style: AppTypography.body(color: AppColors.charcoal)
                          .copyWith(fontSize: 13),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                GlTextField(
                  key: const Key('hh_address_field'),
                  controller: _addressCtrl,
                  label: 'Pickup Address (Optional)',
                  hintText: 'Leave blank or pick on map',
                  maxLines: 2,
                ),
                const SizedBox(height: AppTokens.spaceMd),

                // 4. Optional Schedule & Photo
                DropdownButtonFormField<int>(
                  key: const Key('hh_schedule_dropdown'),
                  initialValue: _scheduleIdx,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Preferred Pickup Window (Optional)',
                  ),
                  items: [
                    for (int i = 0; i < _schedules.length; i++)
                      DropdownMenuItem(
                        value: i,
                        child: Text(_schedules[i].label),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _scheduleIdx = v);
                  },
                ),
                const SizedBox(height: 10),
                GlImagePickerField(
                  label: 'Material Photo',
                  helperText: 'Optional: take a photo or choose from gallery.',
                  value: _photo,
                  onChanged: (img) => setState(() => _photo = img),
                ),
                const SizedBox(height: AppTokens.spaceLg),
                GlButton(
                  key: const Key('hh_report_submit_btn'),
                  label: 'Submit Pickup Request',
                  icon: Icons.check_circle_outline,
                  fullWidth: true,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
