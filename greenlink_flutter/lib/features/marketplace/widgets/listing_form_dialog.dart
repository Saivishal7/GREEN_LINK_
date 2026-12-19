import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/models/demo_persona.dart';
import '../../map_explorer/models/selected_location_result.dart';
import '../../map_explorer/widgets/gl_location_picker.dart';
import '../models/marketplace_models.dart';
import '../services/marketplace_controller.dart';

/// Create or edit a recovered material listing in Demo Mode.
class ListingFormDialog extends StatefulWidget {
  final DemoOrganisationContext activeOrg;
  final MaterialListing? existing;

  const ListingFormDialog({
    super.key,
    required this.activeOrg,
    this.existing,
  });

  static Future<MaterialListing?> show(
    BuildContext context, {
    required DemoOrganisationContext activeOrg,
    MaterialListing? existing,
  }) {
    return showDialog<MaterialListing>(
      context: context,
      builder: (_) => ListingFormDialog(
        activeOrg: activeOrg,
        existing: existing,
      ),
    );
  }

  @override
  State<ListingFormDialog> createState() => _ListingFormDialogState();
}

class _ListingFormDialogState extends State<ListingFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _unitCtrl;
  late final TextEditingController _gradeCtrl;
  late final TextEditingController _purityCtrl;
  late final TextEditingController _sourceCtrl;
  late final TextEditingController _methodCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _cityCtrl;

  late MaterialCategory _category;
  late ProcessingStatus _processingStatus;
  GlPickedImage? _photo;
  SelectedLocationResult? _pickedLocation;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _descCtrl = TextEditingController(text: e?.description ?? '');
    _qtyCtrl = TextEditingController(
      text: e != null ? e.quantity.toStringAsFixed(0) : '',
    );
    _unitCtrl = TextEditingController(text: e?.unit ?? 'kg');
    _gradeCtrl = TextEditingController(text: e?.grade ?? '');
    _purityCtrl = TextEditingController(
      text: e?.purityPercent != null ? e!.purityPercent!.toStringAsFixed(1) : '',
    );
    _sourceCtrl = TextEditingController(text: e?.sourceMaterialInfo ?? '');
    _methodCtrl = TextEditingController(text: e?.recoveryMethod ?? '');
    _priceCtrl = TextEditingController(
      text: e != null ? '${e.indicativePricePerUnitInr}' : '',
    );
    _cityCtrl = TextEditingController(
      text: e?.location.city ?? widget.activeOrg.city.split(',').first.trim(),
    );
    _category = e?.category ?? MaterialCategory.nonFerrousMetals;
    _processingStatus = e?.processingStatus ?? ProcessingStatus.sorted;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _qtyCtrl.dispose();
    _unitCtrl.dispose();
    _gradeCtrl.dispose();
    _purityCtrl.dispose();
    _sourceCtrl.dispose();
    _methodCtrl.dispose();
    _priceCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  String? _positiveNumber(String? v, String label) {
    if (v == null || v.trim().isEmpty) return '$label is required';
    final parsed = double.tryParse(v.trim());
    if (parsed == null || parsed <= 0) return 'Enter a positive number';
    return null;
  }

  String? _nonNegativePrice(String? v, String label) {
    if (v == null || v.trim().isEmpty) return '$label is required';
    final parsed = double.tryParse(v.trim());
    if (parsed == null || parsed < 0) return 'Enter a valid non-negative price';
    return null;
  }

  void _save(ListingStatus targetStatus) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final qty = double.parse(_qtyCtrl.text.trim());
    final price = int.parse(double.parse(_priceCtrl.text.trim()).round().toString());
    final purity = _category.supportsPurityPercent &&
            _purityCtrl.text.trim().isNotEmpty
        ? double.tryParse(_purityCtrl.text.trim())
        : null;

    final existing = widget.existing;
    final rawName = _nameCtrl.text.trim();
    final listingName = rawName.isNotEmpty ? rawName : '${_category.label} Lot';
    final unit = _unitCtrl.text.trim().isNotEmpty ? _unitCtrl.text.trim() : 'kg';
    final grade =
        _gradeCtrl.text.trim().isNotEmpty ? _gradeCtrl.text.trim() : 'Standard';
    final sourceInfo = _sourceCtrl.text.trim().isNotEmpty
        ? _sourceCtrl.text.trim()
        : 'Direct Supply';
    final recoveryMethod = _methodCtrl.text.trim().isNotEmpty
        ? _methodCtrl.text.trim()
        : 'Sorted Lot';
    final rawCity = _cityCtrl.text.trim();
    final city = rawCity.isNotEmpty
        ? rawCity
        : widget.activeOrg.city.split(',').first.trim();
    final location = MaterialLocation(
      facilityName: _pickedLocation?.address.isNotEmpty == true
          ? _pickedLocation!.address
          : (existing?.location.facilityName ?? '$city Recovery Hub'),
      address: _pickedLocation?.formattedSummary ??
          existing?.location.address ??
          'Industrial Zone, $city',
      city: _pickedLocation?.city.isNotEmpty == true
          ? _pickedLocation!.city
          : city,
      state: _pickedLocation?.state.isNotEmpty == true
          ? _pickedLocation!.state
          : (existing?.location.state ?? 'IN'),
      pinCode: _pickedLocation?.pinCode ??
          existing?.location.pinCode ??
          '560100',
      latitude: _pickedLocation?.latitude ??
          existing?.location.latitude ??
          12.9716,
      longitude: _pickedLocation?.longitude ??
          existing?.location.longitude ??
          77.5946,
    );

    final result = existing != null
        ? existing.copyWith(
            name: listingName,
            category: _category,
            description: _descCtrl.text.trim(),
            quantity: qty,
            unit: unit,
            grade: grade,
            purityPercent: purity,
            clearPurity: purity == null,
            processingStatus: _processingStatus,
            sourceMaterialInfo: sourceInfo,
            recoveryMethod: recoveryMethod,
            location: location,
            indicativePricePerUnitInr: price,
            status: targetStatus,
          )
        : MaterialListing(
            id: 'MAT-${DateTime.now().millisecondsSinceEpoch % 10000}',
            batchId: marketplaceController.generateBatchId(),
            name: listingName,
            category: _category,
            description: _descCtrl.text.trim(),
            quantity: qty,
            unit: unit,
            grade: grade,
            purityPercent: purity,
            processingStatus: _processingStatus,
            sourceMaterialInfo: sourceInfo,
            recoveryMethod: recoveryMethod,
            sellerOrgId: widget.activeOrg.id,
            sellerOrgName: widget.activeOrg.name,
            location: location,
            indicativePricePerUnitInr: price,
            listingDate: DateTime.now(),
            status: targetStatus,
            galleryLabels: const ['Batch Preview', 'Grade Log'],
            certifications: const ['Demo Traceable'],
          );

    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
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
                      ? 'Create Material Listing (Demo)'
                      : 'Edit Material Listing (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('listing_name_field'),
                  controller: _nameCtrl,
                  label: 'Material Name / Title (Optional)',
                  hintText: 'e.g. Shredded Copper Winding Wire',
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'MATERIAL TYPE *',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<MaterialCategory>(
                  key: const Key('listing_category_dropdown'),
                  initialValue: _category,
                  isExpanded: true,
                  validator: (v) =>
                      v == null ? 'Material type is required' : null,
                  items: [
                    for (final c in MaterialCategory.values)
                      DropdownMenuItem(value: c, child: Text(c.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('listing_desc_field'),
                  controller: _descCtrl,
                  label: 'Description (Optional)',
                  hintText: 'Optional notes on lot condition or packaging',
                  maxLines: 2,
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlImagePickerField(
                  label: 'Listing Photo',
                  helperText: 'Optional: take a photo or choose from gallery.',
                  value: _photo,
                  onChanged: (img) => setState(() => _photo = img),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: GlTextField(
                        key: const Key('listing_qty_field'),
                        controller: _qtyCtrl,
                        label: 'Quantity',
                        keyboardType: TextInputType.number,
                        validator: (v) => _positiveNumber(v, 'Quantity'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GlTextField(
                        key: const Key('listing_unit_field'),
                        controller: _unitCtrl,
                        label: 'Unit (Optional)',
                        hintText: 'kg / units / tonnes',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: GlTextField(
                        key: const Key('listing_grade_field'),
                        controller: _gradeCtrl,
                        label: 'Material Grade (Optional)',
                      ),
                    ),
                    if (_category.supportsPurityPercent) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: GlTextField(
                          key: const Key('listing_purity_field'),
                          controller: _purityCtrl,
                          label: 'Purity % (Optional)',
                          hintText: 'e.g. 98.5',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'PROCESSING STATUS',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<ProcessingStatus>(
                  initialValue: _processingStatus,
                  isExpanded: true,
                  items: [
                    for (final s in ProcessingStatus.values)
                      DropdownMenuItem(value: s, child: Text(s.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _processingStatus = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('listing_price_field'),
                  controller: _priceCtrl,
                  label: 'Indicative Price per Unit (₹) *',
                  keyboardType: TextInputType.number,
                  validator: (v) => _nonNegativePrice(v, 'Price'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('listing_source_field'),
                  controller: _sourceCtrl,
                  label: 'Source Material Info (Optional)',
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('listing_method_field'),
                  controller: _methodCtrl,
                  label: 'Recovery Method (Optional)',
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('listing_city_field'),
                  controller: _cityCtrl,
                  label: 'Facility City (Optional)',
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    GlButton(
                      key: const Key('listing_pick_location_btn'),
                      label: 'Pick Facility Location on Map',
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
                            if (picked.city.isNotEmpty) {
                              _cityCtrl.text = picked.city;
                            } else if (picked.address.isNotEmpty) {
                              _cityCtrl.text = picked.address;
                            }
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
                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlButton(
                      label: 'Cancel',
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    GlButton(
                      key: const Key('listing_save_draft_button'),
                      label: 'Save Draft',
                      variant: GlButtonVariant.secondary,
                      onPressed: () => _save(ListingStatus.draft),
                    ),
                    GlButton(
                      key: const Key('listing_publish_button'),
                      label: 'Publish Preview',
                      onPressed: () => _save(ListingStatus.published),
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

