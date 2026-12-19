import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/marketplace_models.dart';

/// Displays buyer enquiries and purchase requests with Demo Mode status updates.
class EnquiriesTab extends StatelessWidget {
  final List<BuyerEnquiry> enquiries;
  final bool canManageSellerEnquiries;
  final void Function(String enquiryId, EnquiryStatus status) onStatusChanged;

  const EnquiriesTab({
    super.key,
    required this.enquiries,
    required this.canManageSellerEnquiries,
    required this.onStatusChanged,
  });

  GlBadgeTone _toneFor(EnquiryStatus s) {
    return switch (s) {
      EnquiryStatus.pending => GlBadgeTone.mustard,
      EnquiryStatus.accepted => GlBadgeTone.blush,
      EnquiryStatus.rejected => GlBadgeTone.vermilion,
      EnquiryStatus.negotiation => GlBadgeTone.rose,
      EnquiryStatus.completed => GlBadgeTone.charcoal,
    };
  }

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Buyer Enquiries & Purchase Requests (${enquiries.length})',
                    style: AppTypography.subheading(fontSize: 22),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Simulated B2B negotiation & purchase request tracking. No live payment or binding order is created.',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 13),
                  ),
                ],
              ),
              const GlStatusBadge(
                label: 'Simulated Workflow',
                tone: GlBadgeTone.ivory,
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          if (enquiries.isEmpty)
            Text(
              'No enquiries or purchase requests recorded yet.',
              style: AppTypography.body(color: AppColors.charcoalMuted),
            )
          else
            for (int i = 0; i < enquiries.length; i++) ...[
              _EnquiryRow(
                enquiry: enquiries[i],
                tone: _toneFor(enquiries[i].status),
                canUpdateStatus: canManageSellerEnquiries,
                onStatusChanged: (s) => onStatusChanged(enquiries[i].id, s),
              ),
              if (i < enquiries.length - 1)
                const Divider(color: AppColors.borderSubtle),
            ],
        ],
      ),
    );
  }
}

class _EnquiryRow extends StatelessWidget {
  final BuyerEnquiry enquiry;
  final GlBadgeTone tone;
  final bool canUpdateStatus;
  final ValueChanged<EnquiryStatus> onStatusChanged;

  const _EnquiryRow({
    required this.enquiry,
    required this.tone,
    required this.canUpdateStatus,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    enquiry.id,
                    style: AppTypography.eyebrow(color: AppColors.vermilion)
                        .copyWith(fontSize: 10),
                  ),
                  GlStatusBadge(
                    label: enquiry.isPurchaseRequest
                        ? 'Purchase Request'
                        : 'Enquiry',
                    tone: GlBadgeTone.ivory,
                  ),
                  GlStatusBadge(label: enquiry.status.label, tone: tone),
                ],
              ),
              if (canUpdateStatus)
                SizedBox(
                  width: 170,
                  child: DropdownButtonFormField<EnquiryStatus>(
                    initialValue: enquiry.status,
                    isExpanded: true,
                    isDense: true,
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                    items: [
                      for (final s in EnquiryStatus.values)
                        DropdownMenuItem(
                          value: s,
                          child: Text(
                            s.label,
                            style: AppTypography.label(fontSize: 12),
                          ),
                        ),
                    ],
                    onChanged: (v) {
                      if (v != null) onStatusChanged(v);
                    },
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            enquiry.listingName,
            style: AppTypography.label(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Requested: ${enquiry.requestedQuantity.toStringAsFixed(0)} ${enquiry.unit} @ ₹${enquiry.indicativePricePerUnitInr}/${enquiry.unit} • Seller: ${enquiry.sellerOrgName}',
            style: AppTypography.body(color: AppColors.charcoal)
                .copyWith(fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            'Buyer: ${enquiry.buyerOrgName} (${enquiry.contactInfo})',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            '"${enquiry.message}"',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

