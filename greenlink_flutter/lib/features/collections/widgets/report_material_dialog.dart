import 'package:flutter/material.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../map_explorer/models/selected_location_result.dart';
import '../../map_explorer/widgets/gl_location_picker.dart';

class ReportMaterialResult {
  final String title;
  final String category;
  final String description;
  final double quantity;
  final String unit;
  final String address;
  final String contact;
  final DateTime preferredDate;
  final GlPickedImage? photo;

  const ReportMaterialResult({
    required this.title,
    required this.category,
    required this.description,
    required this.quantity,
    required this.unit,
    required this.address,
    required this.contact,
    required this.preferredDate,
    this.photo,
  });
}

/// Dialog for Material Providers to report material and request collection.
class ReportMaterialDialog extends StatefulWidget {
  const ReportMaterialDialog({super.key});

  static Future<ReportMaterialResult?> show(BuildContext context) {
    return showDialog<ReportMaterialResult>(
      context: context,
      builder: (_) => const ReportMaterialDialog(),
    );
  }

  @override
  State<ReportMaterialDialog> createState() => _ReportMaterialDialogState();
}

class _ReportMaterialDialogState extends State<ReportMaterialDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _unitCtrl = TextEditingController(text: 'kg');
  final _addressCtrl = TextEditingController();
  final _contactCtrl = TextEditingController(text: '+91 80 4120 9800');
  String _category = 'E-Waste';
  GlPickedImage? _photo;
  SelectedLocationResult? _pickedLocation;

  static const _categories = [
    'E-Waste',
    'Automotive Parts',
    'Tyres',
    'Wood',
    'Glass',
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _qtyCtrl.dispose();
    _unitCtrl.dispose();
    _addressCtrl.dispose();
    _contactCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      ReportMaterialResult(
        title: _titleCtrl.text.trim(),
        category: _category,
        description: _descCtrl.text.trim(),
        quantity: double.parse(_qtyCtrl.text.trim()),
        unit: _unitCtrl.text.trim(),
        address: _addressCtrl.text.trim(),
        contact: _contactCtrl.text.trim(),
        preferredDate: DateTime.now().add(const Duration(days: 2)),
        photo: _photo,
      ),
    );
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
                  'Report Material for Collection (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('col_report_title'),
                  controller: _titleCtrl,
                  label: 'Material Title',
                  hintText: 'e.g. Retired Campus Network Switches',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Material title'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'CATEGORY',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  isExpanded: true,
                  items: [
                    for (final c in _categories)
                      DropdownMenuItem(value: c, child: Text(c)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('col_report_desc'),
                  controller: _descCtrl,
                  label: 'Description (Optional)',
                  hintText: 'Optional notes about packaging or condition',
                  maxLines: 2,
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlImagePickerField(
                  label: 'Material Lot Photo',
                  helperText: 'Optional: attach photo of the material lot.',
                  value: _photo,
                  onChanged: (img) => setState(() => _photo = img),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: GlTextField(
                        key: const Key('col_report_qty'),
                        controller: _qtyCtrl,
                        label: 'Estimated Quantity',
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          final p = double.tryParse((v ?? '').trim());
                          if (p == null || p <= 0) return 'Enter > 0';
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GlTextField(
                        controller: _unitCtrl,
                        label: 'Unit',
                        validator: (v) =>
                            AuthValidators.requiredField(v, 'Unit'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('col_report_address'),
                  controller: _addressCtrl,
                  label: 'Pickup Address',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Pickup address'),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    GlButton(
                      key: const Key('col_report_pick_location_btn'),
                      label: 'Pick Pickup Location on Map',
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
                  controller: _contactCtrl,
                  label: 'Contact Information',
                  validator: (v) => AuthValidators.requiredField(v, 'Contact'),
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
                      key: const Key('col_report_submit'),
                      label: 'Submit Request',
                      onPressed: _submit,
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

