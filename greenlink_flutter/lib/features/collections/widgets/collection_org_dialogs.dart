import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/collection_operations_models.dart';

class AssignCollectorAndScheduleResult {
  final CollectionStaffMember collector;
  final DateTime pickupDate;
  final String timeSlot;
  final String instructions;

  const AssignCollectorAndScheduleResult({
    required this.collector,
    required this.pickupDate,
    required this.timeSlot,
    required this.instructions,
  });
}

class AssignCollectorAndScheduleDialog extends StatefulWidget {
  final List<CollectionStaffMember> staff;
  final CollectionStaffMember? initialCollector;
  final DateTime? initialDate;
  final String? initialTimeSlot;
  final String? initialInstructions;
  final bool isReschedule;

  const AssignCollectorAndScheduleDialog({
    super.key,
    required this.staff,
    this.initialCollector,
    this.initialDate,
    this.initialTimeSlot,
    this.initialInstructions,
    this.isReschedule = false,
  });

  static Future<AssignCollectorAndScheduleResult?> show(
    BuildContext context, {
    required List<CollectionStaffMember> staff,
    CollectionStaffMember? initialCollector,
    DateTime? initialDate,
    String? initialTimeSlot,
    String? initialInstructions,
    bool isReschedule = false,
  }) {
    return showDialog<AssignCollectorAndScheduleResult>(
      context: context,
      builder: (_) => AssignCollectorAndScheduleDialog(
        staff: staff,
        initialCollector: initialCollector,
        initialDate: initialDate,
        initialTimeSlot: initialTimeSlot,
        initialInstructions: initialInstructions,
        isReschedule: isReschedule,
      ),
    );
  }

  @override
  State<AssignCollectorAndScheduleDialog> createState() =>
      _AssignCollectorAndScheduleDialogState();
}

class _AssignCollectorAndScheduleDialogState
    extends State<AssignCollectorAndScheduleDialog> {
  static const List<String> _slots = [
    '09:00 AM – 11:00 AM',
    '11:00 AM – 01:00 PM',
    '02:00 PM – 04:00 PM',
    '04:00 PM – 06:00 PM',
  ];

  late CollectionStaffMember _collector;
  late DateTime _pickupDate;
  late String _timeSlot;
  late final TextEditingController _instructionsCtrl;

  @override
  void initState() {
    super.initState();
    _collector = widget.initialCollector ?? widget.staff.first;
    _pickupDate =
        widget.initialDate ?? DateTime.now().add(const Duration(days: 1));
    _timeSlot = widget.initialTimeSlot ?? _slots.first;
    _instructionsCtrl =
        TextEditingController(text: widget.initialInstructions ?? '');
  }

  @override
  void dispose() {
    _instructionsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _pickupDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
    );
    if (picked != null && mounted) {
      setState(() => _pickupDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      key: const Key('col_assign_schedule_dialog'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.isReschedule
                    ? 'Reschedule & Reassign Collector'
                    : 'Assign Internal Collector & Schedule',
                style: AppTypography.subheading(fontSize: 20),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(
                'INTERNAL COLLECTOR',
                style: AppTypography.eyebrow().copyWith(fontSize: 12),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<CollectionStaffMember>(
                key: const Key('col_staff_dropdown'),
                initialValue: _collector,
                isExpanded: true,
                items: [
                  for (final s in widget.staff)
                    DropdownMenuItem(
                      value: s,
                      child: Text('${s.name} • ${s.roleTitle}'),
                    ),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _collector = v);
                },
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Pickup Date: ${_pickupDate.day}/${_pickupDate.month}/${_pickupDate.year}',
                    style: AppTypography.label(fontSize: 14),
                  ),
                  GlButton(
                    label: 'Pick Date',
                    variant: GlButtonVariant.outline,
                    onPressed: _pickDate,
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(
                'TIME SLOT',
                style: AppTypography.eyebrow().copyWith(fontSize: 12),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                key: const Key('col_timeslot_dropdown'),
                initialValue: _timeSlot,
                isExpanded: true,
                items: [
                  for (final slot in _slots)
                    DropdownMenuItem(value: slot, child: Text(slot)),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _timeSlot = v);
                },
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlTextField(
                key: const Key('col_schedule_instructions'),
                controller: _instructionsCtrl,
                label: 'Collection Instructions (Optional)',
                hintText: 'Gate pass, weighment instructions, etc.',
                maxLines: 2,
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
                    key: const Key('col_assign_schedule_confirm'),
                    label: widget.isReschedule ? 'Save Schedule' : 'Confirm',
                    onPressed: () => Navigator.of(context).pop(
                      AssignCollectorAndScheduleResult(
                        collector: _collector,
                        pickupDate: _pickupDate,
                        timeSlot: _timeSlot,
                        instructions: _instructionsCtrl.text.trim(),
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

class RecordCollectionResult {
  final double qty;
  final String discrepancyNote;
  final String note;
  final GlPickedImage? photo;

  const RecordCollectionResult({
    required this.qty,
    required this.discrepancyNote,
    required this.note,
    this.photo,
  });
}

class RecordCollectionCompletionDialog extends StatefulWidget {
  final double estimatedQty;
  final String unit;
  final GlImagePickHandler? imagePickOverride;

  const RecordCollectionCompletionDialog({
    super.key,
    required this.estimatedQty,
    required this.unit,
    this.imagePickOverride,
  });

  static Future<RecordCollectionResult?> show(
    BuildContext context, {
    required double estimatedQty,
    required String unit,
    GlImagePickHandler? imagePickOverride,
  }) {
    return showDialog<RecordCollectionResult>(
      context: context,
      builder: (_) => RecordCollectionCompletionDialog(
        estimatedQty: estimatedQty,
        unit: unit,
        imagePickOverride: imagePickOverride,
      ),
    );
  }

  @override
  State<RecordCollectionCompletionDialog> createState() =>
      _RecordCollectionCompletionDialogState();
}

class _RecordCollectionCompletionDialogState
    extends State<RecordCollectionCompletionDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _qtyCtrl;
  final _discrepancyCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  GlPickedImage? _photo;

  @override
  void initState() {
    super.initState();
    _qtyCtrl =
        TextEditingController(text: widget.estimatedQty.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _discrepancyCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Confirm Material Received',
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: 4),
                Text(
                  'Estimated: ${widget.estimatedQty.toStringAsFixed(1)} ${widget.unit}. Final amount calculates from verified quantity.',
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 13),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('col_verified_qty_field'),
                  controller: _qtyCtrl,
                  label: 'Verified Collected Quantity (${widget.unit})',
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final p = double.tryParse((v ?? '').trim());
                    if (p == null || p <= 0) return 'Enter a value > 0';
                    return null;
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('col_discrepancy_field'),
                  controller: _discrepancyCtrl,
                  label: 'Discrepancy Note (Optional)',
                  hintText: 'e.g. Moisture loss or missing cartons',
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlImagePickerField(
                  label: 'Collection Proof Photo',
                  helperText: 'Optional: attach weighment or handover photo.',
                  value: _photo,
                  pickOverride: widget.imagePickOverride,
                  onChanged: (img) => setState(() => _photo = img),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  controller: _noteCtrl,
                  label: 'Handover Notes (Optional)',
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
                      key: const Key('col_confirm_collected_btn'),
                      label: 'Confirm Collected',
                      onPressed: () {
                        if (!(_formKey.currentState?.validate() ?? false)) {
                          return;
                        }
                        Navigator.of(context).pop(
                          RecordCollectionResult(
                            qty: double.parse(_qtyCtrl.text.trim()),
                            discrepancyNote: _discrepancyCtrl.text.trim(),
                            note: _noteCtrl.text.trim(),
                            photo: _photo,
                          ),
                        );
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

class RecordPaymentResult {
  final CollectionPaymentMethod method;
  final double amountInr;
  final String note;

  const RecordPaymentResult({
    required this.method,
    required this.amountInr,
    required this.note,
  });
}

class RecordPaymentDialog extends StatefulWidget {
  final double outstandingInr;

  const RecordPaymentDialog({super.key, required this.outstandingInr});

  static Future<RecordPaymentResult?> show(
    BuildContext context, {
    required double outstandingInr,
  }) {
    return showDialog<RecordPaymentResult>(
      context: context,
      builder: (_) => RecordPaymentDialog(outstandingInr: outstandingInr),
    );
  }

  @override
  State<RecordPaymentDialog> createState() => _RecordPaymentDialogState();
}

class _RecordPaymentDialogState extends State<RecordPaymentDialog> {
  final _formKey = GlobalKey<FormState>();
  CollectionPaymentMethod _method = CollectionPaymentMethod.upi;
  late final TextEditingController _amountCtrl;
  final _noteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _amountCtrl =
        TextEditingController(text: widget.outstandingInr.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Record Collection Payment (Demo)',
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: 4),
                Text(
                  'Outstanding balance: ₹${widget.outstandingInr.toStringAsFixed(0)}',
                  style: AppTypography.body(color: AppColors.charcoalMuted),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                DropdownButtonFormField<CollectionPaymentMethod>(
                  key: const Key('col_payment_method_dropdown'),
                  initialValue: _method,
                  isExpanded: true,
                  items: [
                    for (final m in CollectionPaymentMethod.values)
                      DropdownMenuItem(value: m, child: Text(m.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _method = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('col_payment_amount_field'),
                  controller: _amountCtrl,
                  label: 'Amount Paid (₹)',
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final p = double.tryParse((v ?? '').trim());
                    if (p == null || p <= 0) return 'Enter amount > 0';
                    return null;
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  controller: _noteCtrl,
                  label: 'Reference / Note (Optional)',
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
                      key: const Key('col_payment_submit_btn'),
                      label: 'Save Payment',
                      onPressed: () {
                        if (!(_formKey.currentState?.validate() ?? false)) {
                          return;
                        }
                        Navigator.of(context).pop(
                          RecordPaymentResult(
                            method: _method,
                            amountInr: double.parse(_amountCtrl.text.trim()),
                            note: _noteCtrl.text.trim(),
                          ),
                        );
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

