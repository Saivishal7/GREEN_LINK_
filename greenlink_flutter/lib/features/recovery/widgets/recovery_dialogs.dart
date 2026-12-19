import 'package:flutter/material.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../models/recovery_models.dart';

class InspectionResult {
  final String inspectorName;
  final String conditionSummary;
  final double contaminationPercent;
  final RecoveryPath selectedPath;
  final String notes;

  const InspectionResult({
    required this.inspectorName,
    required this.conditionSummary,
    required this.contaminationPercent,
    required this.selectedPath,
    required this.notes,
  });
}

/// Dialog for recording material inspection & selecting a branching recovery path.
class InspectAndRouteDialog extends StatefulWidget {
  const InspectAndRouteDialog({super.key});

  static Future<InspectionResult?> show(BuildContext context) {
    return showDialog<InspectionResult>(
      context: context,
      builder: (_) => const InspectAndRouteDialog(),
    );
  }

  @override
  State<InspectAndRouteDialog> createState() => _InspectAndRouteDialogState();
}

class _InspectAndRouteDialogState extends State<InspectAndRouteDialog> {
  final _formKey = GlobalKey<FormState>();
  final _inspectorCtrl = TextEditingController(text: 'R. Deshpande');
  final _conditionCtrl = TextEditingController();
  final _contaminationCtrl = TextEditingController(text: '5');
  final _notesCtrl = TextEditingController();
  RecoveryPath _selectedPath = RecoveryPath.recycling;

  @override
  void dispose() {
    _inspectorCtrl.dispose();
    _conditionCtrl.dispose();
    _contaminationCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final contam = double.tryParse(_contaminationCtrl.text.trim()) ?? 0;
    Navigator.of(context).pop(
      InspectionResult(
        inspectorName: _inspectorCtrl.text.trim(),
        conditionSummary: _conditionCtrl.text.trim(),
        contaminationPercent: contam.clamp(0, 100),
        selectedPath: _selectedPath,
        notes: _notesCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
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
                Text(
                  'Inspection & Recovery Path (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  controller: _inspectorCtrl,
                  label: 'Inspector Name',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Inspector'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('rec_inspect_condition'),
                  controller: _conditionCtrl,
                  label: 'Condition Assessment',
                  hintText: 'e.g. Clean sorted frames; non-repairable',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Condition'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  controller: _contaminationCtrl,
                  label: 'Contamination (%)',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'RECOVERY PATH',
                  style: AppTypography.eyebrow().copyWith(fontSize: 12.5),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<RecoveryPath>(
                  key: const Key('rec_inspect_path'),
                  initialValue: _selectedPath,
                  isExpanded: true,
                  items: [
                    for (final p in RecoveryPath.values)
                      DropdownMenuItem(value: p, child: Text(p.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedPath = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  controller: _notesCtrl,
                  label: 'Inspection Notes (Optional)',
                  maxLines: 2,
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
                      key: const Key('rec_inspect_submit'),
                      label: 'Confirm Path',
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

/// Dialog for recording a recovered output fraction or residue from a batch.
class AddOutputDialog extends StatefulWidget {
  final String defaultUnit;

  const AddOutputDialog({super.key, required this.defaultUnit});

  static Future<({RecoveredMaterialOutput output, double loss})?> show(
    BuildContext context, {
    required String defaultUnit,
  }) {
    return showDialog<({RecoveredMaterialOutput output, double loss})>(
      context: context,
      builder: (_) => AddOutputDialog(defaultUnit: defaultUnit),
    );
  }

  @override
  State<AddOutputDialog> createState() => _AddOutputDialogState();
}

class _AddOutputDialogState extends State<AddOutputDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  late final TextEditingController _unitCtrl;
  final _gradeCtrl = TextEditingController();
  final _purityCtrl = TextEditingController();
  final _priceCtrl = TextEditingController(text: '150');
  final _lossCtrl = TextEditingController(text: '0');

  MaterialCategory _category = MaterialCategory.nonFerrousMetals;
  bool _isResidue = false;

  @override
  void initState() {
    super.initState();
    _unitCtrl = TextEditingController(text: widget.defaultUnit);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _unitCtrl.dispose();
    _gradeCtrl.dispose();
    _purityCtrl.dispose();
    _priceCtrl.dispose();
    _lossCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final qty = double.parse(_qtyCtrl.text.trim());
    final price =
        _isResidue ? 0 : (int.tryParse(_priceCtrl.text.trim()) ?? 0);
    final purity = _category.supportsPurityPercent &&
            _purityCtrl.text.trim().isNotEmpty
        ? double.tryParse(_purityCtrl.text.trim())
        : null;
    final loss = double.tryParse(_lossCtrl.text.trim()) ?? 0;

    Navigator.of(context).pop((
      output: RecoveredMaterialOutput(
        id: 'OUT-${DateTime.now().millisecondsSinceEpoch % 10000}',
        materialName: _nameCtrl.text.trim(),
        category: _category,
        quantity: qty,
        unit: _unitCtrl.text.trim(),
        grade: _gradeCtrl.text.trim(),
        purityPercent: purity,
        indicativePricePerUnitInr: price,
        isNonRecoverableResidue: _isResidue,
      ),
      loss: loss,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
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
                Text(
                  'Record Recovered Output (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('rec_out_name'),
                  controller: _nameCtrl,
                  label: 'Output Material Name',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Output name'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                DropdownButtonFormField<MaterialCategory>(
                  initialValue: _category,
                  isExpanded: true,
                  items: [
                    for (final c in MaterialCategory.values)
                      DropdownMenuItem(value: c, child: Text(c.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: GlTextField(
                        key: const Key('rec_out_qty'),
                        controller: _qtyCtrl,
                        label: 'Output Quantity',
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
                  key: const Key('rec_out_grade'),
                  controller: _gradeCtrl,
                  label: 'Grade',
                  validator: (v) => AuthValidators.requiredField(v, 'Grade'),
                ),
                if (_category.supportsPurityPercent) ...[
                  const SizedBox(height: AppTokens.spaceMd),
                  GlTextField(
                    controller: _purityCtrl,
                    label: 'Purity % (Optional)',
                    keyboardType: TextInputType.number,
                  ),
                ],
                const SizedBox(height: AppTokens.spaceMd),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Mark as Non-Recoverable Residue',
                    style: AppTypography.label(fontSize: 13),
                  ),
                  value: _isResidue,
                  onChanged: (v) => setState(() => _isResidue = v),
                ),
                if (!_isResidue) ...[
                  const SizedBox(height: AppTokens.spaceSm),
                  GlTextField(
                    controller: _priceCtrl,
                    label: 'Indicative Price per Unit (₹)',
                    keyboardType: TextInputType.number,
                  ),
                ],
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  controller: _lossCtrl,
                  label: 'Additional Process Loss (${widget.defaultUnit})',
                  keyboardType: TextInputType.number,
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
                      key: const Key('rec_out_submit'),
                      label: 'Add Output',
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

