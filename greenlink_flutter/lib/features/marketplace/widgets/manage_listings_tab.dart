import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/models/demo_persona.dart';
import '../models/marketplace_models.dart';

/// Seller listing management section (Create, Edit, Publish, Mark Unavailable).
class ManageListingsTab extends StatelessWidget {
  final DemoOrganisationContext activeOrg;
  final List<MaterialListing> allListings;
  final VoidCallback onCreateListing;
  final ValueChanged<MaterialListing> onEditListing;
  final void Function(String id, ListingStatus status) onUpdateStatus;

  const ManageListingsTab({
    super.key,
    required this.activeOrg,
    required this.allListings,
    required this.onCreateListing,
    required this.onEditListing,
    required this.onUpdateStatus,
  });

  @override
  Widget build(BuildContext context) {
    final owned = allListings.where((l) => l.sellerOrgId == activeOrg.id).toList();

    return GlCard(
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
                    'My Organisation Listings (${owned.length})',
                    style: AppTypography.subheading(fontSize: 22),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Draft, publish preview, edit, or mark listings unavailable for ${activeOrg.name}.',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 13),
                  ),
                ],
              ),
              GlButton(
                key: const Key('manage_create_listing_button'),
                label: 'Create Listing',
                icon: Icons.add,
                iconTrailing: false,
                onPressed: onCreateListing,
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          if (owned.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              decoration: BoxDecoration(
                color: AppColors.ivory,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Text(
                'No listings created yet under ${activeOrg.name}. Use Create Listing to add a recovered material lot.',
                style: AppTypography.body(color: AppColors.charcoalMuted),
              ),
            )
          else
            for (int i = 0; i < owned.length; i++) ...[
              _ManagedListingRow(
                listing: owned[i],
                onEdit: () => onEditListing(owned[i]),
                onPublish: () =>
                    onUpdateStatus(owned[i].id, ListingStatus.published),
                onMarkUnavailable: () =>
                    onUpdateStatus(owned[i].id, ListingStatus.unavailable),
              ),
              if (i < owned.length - 1)
                const Divider(color: AppColors.borderSubtle),
            ],
        ],
      ),
    );
  }
}

class _ManagedListingRow extends StatelessWidget {
  final MaterialListing listing;
  final VoidCallback onEdit;
  final VoidCallback onPublish;
  final VoidCallback onMarkUnavailable;

  const _ManagedListingRow({
    required this.listing,
    required this.onEdit,
    required this.onPublish,
    required this.onMarkUnavailable,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppTokens.spaceMd,
        runSpacing: AppTokens.spaceSm,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    listing.id,
                    style: AppTypography.eyebrow(color: AppColors.vermilion)
                        .copyWith(fontSize: 12),
                  ),
                  if (listing.batchId.isNotEmpty)
                    GlStatusBadge(
                      key: Key('manage_batch_id_${listing.id}'),
                      label: listing.batchId,
                      tone: GlBadgeTone.ivory,
                    ),
                  GlStatusBadge(
                    label: listing.status.label,
                    tone: listing.status == ListingStatus.published
                        ? GlBadgeTone.mustard
                        : GlBadgeTone.ivory,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                listing.name,
                style: AppTypography.label(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${listing.quantity.toStringAsFixed(0)} ${listing.unit} • ₹${listing.indicativePricePerUnitInr}/${listing.unit} • ${listing.grade}',
                style: AppTypography.body(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              GlButton(
                label: 'Edit',
                variant: GlButtonVariant.outline,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                onPressed: onEdit,
              ),
              if (listing.status != ListingStatus.published)
                GlButton(
                  label: 'Publish Preview',
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  onPressed: onPublish,
                ),
              if (listing.status != ListingStatus.unavailable)
                GlButton(
                  label: 'Mark Unavailable',
                  variant: GlButtonVariant.secondary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  onPressed: onMarkUnavailable,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

