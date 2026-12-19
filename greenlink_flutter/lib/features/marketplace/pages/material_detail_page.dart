import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../models/marketplace_models.dart';
import '../services/marketplace_controller.dart';
import '../widgets/enquiry_dialog.dart';
import '../widgets/listing_form_dialog.dart';

/// Material Detail Page (/marketplace/:id).
class MaterialDetailPage extends StatelessWidget {
  final String listingId;

  const MaterialDetailPage({
    super.key,
    required this.listingId,
  });

  @override
  Widget build(BuildContext context) {
    final pagePad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return ListenableBuilder(
      listenable: Listenable.merge([
        demoSessionController,
        marketplaceController,
      ]),
      builder: (context, _) {
        final listing = marketplaceController.findById(listingId);
        if (listing == null) {
          return ResponsiveContainer(
            padding: EdgeInsets.all(pagePad),
            child: GlErrorState(
              title: 'Listing Not Found',
              message: 'No material lot found for ID "$listingId".',
              onRetry: () => context.go(AppRoutes.marketplace),
            ),
          );
        }

        final org = demoSessionController.activeOrganisation;
        final isSaved = marketplaceController.isSaved(listing.id);
        final isOwner = listing.sellerOrgId == org.id;
        final canEnquire = marketplaceController.canSendEnquiries(org);
        final isDesktop = Responsive.isDesktop(context);

        Future<void> handleEnquiry(bool isPurchase) async {
          final enquiry = await EnquiryDialog.show(
            context,
            listing: listing,
            buyerOrg: org,
            isPurchaseRequest: isPurchase,
          );
          if (enquiry != null) {
            marketplaceController.submitEnquiry(enquiry);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isPurchase
                      ? 'Purchase request ${enquiry.id} submitted.'
                      : 'Enquiry ${enquiry.id} sent to ${listing.sellerOrgName}.',
                ),
              ),
            );
          }
        }

        Future<void> handleEdit() async {
          final updated = await ListingFormDialog.show(
            context,
            activeOrg: org,
            existing: listing,
          );
          if (updated != null) {
            marketplaceController.updateListing(updated);
          }
        }

        return SingleChildScrollView(
          child: ResponsiveContainer(
            padding: EdgeInsets.all(pagePad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlButton(
                  label: 'Back to Marketplace',
                  variant: GlButtonVariant.outline,
                  icon: Icons.arrow_back,
                  iconTrailing: false,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  onPressed: () => context.go(AppRoutes.marketplace),
                ),
                const SizedBox(height: AppTokens.spaceLg),
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 6,
                        child: _MainSpecsColumn(listing: listing),
                      ),
                      const SizedBox(width: AppTokens.spaceXl),
                      Expanded(
                        flex: 4,
                        child: _ActionAndSellerColumn(
                          listing: listing,
                          isSaved: isSaved,
                          isOwner: isOwner,
                          canEnquire: canEnquire,
                          onToggleSave: () =>
                              marketplaceController.toggleSaved(listing.id),
                          onSendEnquiry: () => handleEnquiry(false),
                          onPurchaseRequest: () => handleEnquiry(true),
                          onEdit: handleEdit,
                        ),
                      ),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _MainSpecsColumn(listing: listing),
                      const SizedBox(height: AppTokens.spaceLg),
                      _ActionAndSellerColumn(
                        listing: listing,
                        isSaved: isSaved,
                        isOwner: isOwner,
                        canEnquire: canEnquire,
                        onToggleSave: () =>
                            marketplaceController.toggleSaved(listing.id),
                        onSendEnquiry: () => handleEnquiry(false),
                        onPurchaseRequest: () => handleEnquiry(true),
                        onEdit: handleEdit,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MainSpecsColumn extends StatelessWidget {
  final MaterialListing listing;

  const _MainSpecsColumn({required this.listing});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Gallery placeholder strip
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GlStatusBadge(
                    label: listing.category.label,
                    tone: GlBadgeTone.vermilion,
                    icon: listing.category.icon,
                  ),
                  GlStatusBadge(
                    label: listing.status.label,
                    tone: GlBadgeTone.mustard,
                  ),
                  GlStatusBadge(
                    label: listing.processingStatus.label,
                    tone: GlBadgeTone.ivory,
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(
                listing.name,
                style: AppTypography.heading(
                  fontSize: Responsive.isMobile(context) ? 26 : 34,
                ),
              ),
              if (listing.description.trim().isNotEmpty) ...[
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  listing.description,
                  style: AppTypography.bodyLarge(color: AppColors.charcoalMuted),
                ),
              ],
              const SizedBox(height: AppTokens.spaceLg),
              Text(
                'VISUAL INSPECTION GALLERY',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final label in listing.galleryLabels)
                    Container(
                      width: 150,
                      height: 96,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.ivory,
                        borderRadius:
                            BorderRadius.circular(AppTokens.radiusSm),
                        border: Border.all(
                          color: AppColors.charcoal,
                          width: AppTokens.borderStandard,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            listing.category.icon,
                            size: 24,
                            color: AppColors.charcoal,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            label,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.label(fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'QUALITY, PROVENANCE & CERTIFICATIONS',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              _SpecRow(label: 'Listing ID', value: listing.id),
              if (listing.batchId.isNotEmpty)
                _SpecRow(
                  key: const Key('detail_batch_id'),
                  label: 'Batch ID',
                  value: listing.batchId,
                ),
              _SpecRow(label: 'Material Grade', value: listing.grade),
              if (listing.purityPercent != null)
                _SpecRow(
                  label: 'Purity',
                  value: '${listing.purityPercent!.toStringAsFixed(1)}%',
                ),
              _SpecRow(
                label: 'Processing Status',
                value: listing.processingStatus.label,
              ),
              _SpecRow(
                label: 'Source Stream',
                value: listing.sourceMaterialInfo,
              ),
              _SpecRow(
                label: 'Recovery Method',
                value: listing.recoveryMethod,
              ),
              _SpecRow(
                label: 'Listed Date',
                value:
                    '${listing.listingDate.day}/${listing.listingDate.month}/${listing.listingDate.year}',
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final cert in listing.certifications)
                    GlStatusBadge(
                      label: cert,
                      tone: GlBadgeTone.blush,
                      icon: Icons.verified_outlined,
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionAndSellerColumn extends StatelessWidget {
  final MaterialListing listing;
  final bool isSaved;
  final bool isOwner;
  final bool canEnquire;
  final VoidCallback onToggleSave;
  final VoidCallback onSendEnquiry;
  final VoidCallback onPurchaseRequest;
  final VoidCallback onEdit;

  const _ActionAndSellerColumn({
    required this.listing,
    required this.isSaved,
    required this.isOwner,
    required this.canEnquire,
    required this.onToggleSave,
    required this.onSendEnquiry,
    required this.onPurchaseRequest,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'INDICATIVE PRICING & QUANTITY',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                '₹${listing.indicativePricePerUnitInr} / ${listing.unit}',
                style: AppTypography.metric(
                  fontSize: 34,
                  color: AppColors.vermilion,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Available: ${listing.quantity.toStringAsFixed(0)} ${listing.unit}',
                style: AppTypography.label(fontSize: 15),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              if (canEnquire && !isOwner) ...[
                GlButton(
                  key: const Key('detail_request_purchase_button'),
                  label: 'Request Purchase',
                  fullWidth: true,
                  icon: Icons.handshake_outlined,
                  onPressed: onPurchaseRequest,
                ),
                const SizedBox(height: AppTokens.spaceSm),
                GlButton(
                  key: const Key('detail_send_enquiry_button'),
                  label: 'Send Enquiry',
                  variant: GlButtonVariant.secondary,
                  fullWidth: true,
                  icon: Icons.mail_outline_rounded,
                  onPressed: onSendEnquiry,
                ),
                const SizedBox(height: AppTokens.spaceSm),
              ] else if (isOwner) ...[
                GlButton(
                  key: const Key('detail_edit_listing_button'),
                  label: 'Edit Own Listing',
                  fullWidth: true,
                  icon: Icons.edit_outlined,
                  onPressed: onEdit,
                ),
                const SizedBox(height: AppTokens.spaceSm),
              ],
              GlButton(
                key: const Key('detail_save_listing_button'),
                label: isSaved ? 'Saved' : 'Save Listing',
                variant: GlButtonVariant.outline,
                fullWidth: true,
                icon: isSaved ? Icons.bookmark : Icons.bookmark_border,
                onPressed: onToggleSave,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spaceLg),
        GlCard(
          backgroundColor: AppColors.ivorySubtle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SELLER ORGANISATION & FACILITY',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                listing.sellerOrgName,
                style: AppTypography.subheading(fontSize: 19),
              ),
              const SizedBox(height: 6),
              _SpecRow(
                label: 'Facility',
                value: listing.location.facilityName,
              ),
              _SpecRow(
                label: 'Address',
                value:
                    '${listing.location.address}, ${listing.location.city}, ${listing.location.state} ${listing.location.pinCode}',
              ),
              _SpecRow(
                label: 'Coordinates',
                value:
                    '${listing.location.latitude.toStringAsFixed(4)}, ${listing.location.longitude.toStringAsFixed(4)} (Demo)',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;

  const _SpecRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: AppTypography.label(
                fontSize: 12,
                color: AppColors.charcoalMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.body(color: AppColors.charcoal)
                  .copyWith(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

