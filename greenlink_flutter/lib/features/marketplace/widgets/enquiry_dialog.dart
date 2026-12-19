import 'package:flutter/material.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/models/demo_persona.dart';
import '../models/marketplace_models.dart';

/// Dialog for submitting a Buyer Enquiry or Purchase Request (Demo Mode).
class EnquiryDialog extends StatefulWidget {
  final MaterialListing listing;
  final DemoOrganisationContext buyerOrg;
  final bool isPurchaseRequest;

  const EnquiryDialog({
    super.key,
    required this.listing,
    required this.buyerOrg,
    required this.isPurchaseRequest,
  });

  static Future<BuyerEnquiry?> show(
    BuildContext context, {
    required MaterialListing listing,
    required DemoOrganisationContext buyerOrg,
    required bool isPurchaseRequest,
  }) {
    return showDialog<BuyerEnquiry>(
      context: context,
      builder: (_) => EnquiryDialog(
        listing: listing,
        buyerOrg: buyerOrg,
        isPurchaseRequest: isPurchaseRequest,
      ),
    );
  }

  @override
  State<EnquiryDialog> createState() => _EnquiryDialogState();
}

class _EnquiryDialogState extends State<EnquiryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _contactCtrl;
  final _messageCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _qtyCtrl = TextEditingController(
      text: (widget.listing.quantity * 0.5).clamp(1, widget.listing.quantity).toStringAsFixed(0),
    );
    _contactCtrl = TextEditingController(
      text: 'procurement@${widget.buyerOrg.id.replaceAll('org-demo-', '')}.demo',
    );
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _contactCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final qty = double.parse(_qtyCtrl.text.trim());
    Navigator.of(context).pop(
      BuyerEnquiry(
        id: 'ENQ-${DateTime.now().millisecondsSinceEpoch % 10000}',
        listingId: widget.listing.id,
        listingName: widget.listing.name,
        sellerOrgName: widget.listing.sellerOrgName,
        buyerOrgName: widget.buyerOrg.name,
        contactInfo: _contactCtrl.text.trim(),
        requestedQuantity: qty,
        unit: widget.listing.unit,
        message: _messageCtrl.text.trim(),
        indicativePricePerUnitInr: widget.listing.indicativePricePerUnitInr,
        isPurchaseRequest: widget.isPurchaseRequest,
        status: EnquiryStatus.pending,
        createdAt: DateTime.now(),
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
                GlStatusBadge(
                  label: widget.isPurchaseRequest
                      ? 'Purchase Request (Simulated)'
                      : 'Buyer Enquiry (Simulated)',
                  tone: GlBadgeTone.mustard,
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  widget.listing.name,
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: 4),
                Text(
                  'Seller: ${widget.listing.sellerOrgName} • ₹${widget.listing.indicativePricePerUnitInr}/${widget.listing.unit}',
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 13),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('enquiry_qty_field'),
                  controller: _qtyCtrl,
                  label: 'Requested Quantity (${widget.listing.unit})',
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Quantity is required';
                    }
                    final parsed = double.tryParse(v.trim());
                    if (parsed == null || parsed <= 0) {
                      return 'Enter a positive quantity';
                    }
                    if (parsed > widget.listing.quantity) {
                      return 'Exceeds available (${widget.listing.quantity.toStringAsFixed(0)} ${widget.listing.unit})';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('enquiry_contact_field'),
                  controller: _contactCtrl,
                  label: 'Buyer Contact Information',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Contact info'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('enquiry_message_field'),
                  controller: _messageCtrl,
                  label: 'Message / Delivery Notes',
                  hintText: 'Specify assay requirements, pickup schedule, or terms',
                  maxLines: 3,
                  validator: (v) => AuthValidators.requiredField(v, 'Message'),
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
                      key: const Key('enquiry_submit_button'),
                      label: widget.isPurchaseRequest
                          ? 'Submit Request'
                          : 'Send Enquiry',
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

