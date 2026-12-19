import 'package:flutter/material.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/repair_models.dart';
import '../services/repairs_controller.dart';

class RepairRequestDialog extends StatefulWidget {
  final GlImagePickHandler? imagePickOverride;

  const RepairRequestDialog({
    super.key,
    this.imagePickOverride,
  });

  static Future<String?> show(
    BuildContext context, {
    GlImagePickHandler? imagePickOverride,
  }) {
    return showDialog<String>(
      context: context,
      builder: (_) => RepairRequestDialog(
        imagePickOverride: imagePickOverride,
      ),
    );
  }

  @override
  State<RepairRequestDialog> createState() => _RepairRequestDialogState();
}

class _RepairRequestDialogState extends State<RepairRequestDialog> {
  final _formKey = GlobalKey<FormState>();
  RepairItemCategory _category = RepairItemCategory.electronics;
  final _itemNameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _problemCtrl = TextEditingController();
  final _addressCtrl = TextEditingController(
    text: '14, 12th Main, Indiranagar, Bengaluru',
  );
  final _contactCtrl = TextEditingController(text: '+91 98450 11223');
  DateTime _preferredDate = DateTime.now().add(const Duration(days: 2));
  GlPickedImage? _photo;

  @override
  void dispose() {
    _itemNameCtrl.dispose();
    _descCtrl.dispose();
    _problemCtrl.dispose();
    _addressCtrl.dispose();
    _contactCtrl.dispose();
    super.dispose();
  }

  String _formatDate(DateTime dt) => '${dt.day}/${dt.month}/${dt.year}';

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _preferredDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
    );
    if (picked != null && mounted) {
      setState(() => _preferredDate = picked);
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final id = repairsController.createRepairRequest(
      itemCategory: _category,
      itemName: _itemNameCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      problemNeeded: _problemCtrl.text.trim(),
      photo: _photo,
      serviceAddress: _addressCtrl.text.trim(),
      preferredServiceDate: _preferredDate,
      contactDetails: _contactCtrl.text.trim(),
    );
    Navigator.of(context).pop(id);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      key: const Key('repair_request_dialog'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Request Repair Service (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: 4),
                Text(
                  'Extend item life with verified local repairers. Demo preview only.',
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 13),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'ITEM CATEGORY',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<RepairItemCategory>(
                  key: const Key('repair_category_dropdown'),
                  initialValue: _category,
                  isExpanded: true,
                  items: [
                    for (final c in RepairItemCategory.values)
                      DropdownMenuItem(value: c, child: Text(c.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('repair_item_name_field'),
                  controller: _itemNameCtrl,
                  label: 'Item Name',
                  hintText: 'e.g. Mixer Grinder, Office Chair, Laptop',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Item name'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('repair_desc_field'),
                  controller: _descCtrl,
                  label: 'Brief Description (Optional)',
                  hintText: 'Optional model, age, or brand details',
                  maxLines: 2,
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('repair_problem_field'),
                  controller: _problemCtrl,
                  label: 'Problem or Repair Needed',
                  hintText: 'Describe what is broken or needs fixing',
                  maxLines: 2,
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Problem description'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlImagePickerField(
                  label: 'Item Photograph',
                  helperText: 'Optional: take a photo or choose from gallery.',
                  value: _photo,
                  pickOverride: widget.imagePickOverride,
                  onChanged: (img) => setState(() => _photo = img),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('repair_address_field'),
                  controller: _addressCtrl,
                  label: 'Pickup / Service Address',
                  maxLines: 2,
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Service address'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Preferred Date (Optional): ${_formatDate(_preferredDate)}',
                      style: AppTypography.label(fontSize: 13.5),
                    ),
                    GlButton(
                      label: 'Change Date',
                      variant: GlButtonVariant.outline,
                      onPressed: _pickDate,
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('repair_contact_field'),
                  controller: _contactCtrl,
                  label: 'Contact Details',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Contact details'),
                ),
                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    GlButton(
                      label: 'Cancel',
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    GlButton(
                      key: const Key('repair_submit_btn'),
                      label: 'Submit Repair Request',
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

