import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/marketplace_models.dart';

/// Industrial B2B material listing card with visual header, grade/purity,
/// quantity, indicative pricing, seller, and location.
class ListingCard extends StatelessWidget {
  final MaterialListing listing;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;

  const ListingCard({
    super.key,
    required this.listing,
    required this.isSaved,
    required this.onTap,
    required this.onToggleSave,
  });

  GlBadgeTone _statusTone(ListingStatus status) {
    return switch (status) {
      ListingStatus.published => GlBadgeTone.mustard,
      ListingStatus.reserved => GlBadgeTone.blush,
      ListingStatus.sold => GlBadgeTone.charcoal,
      ListingStatus.draft => GlBadgeTone.ivory,
      ListingStatus.pendingReview => GlBadgeTone.rose,
      ListingStatus.unavailable => GlBadgeTone.vermilion,
    };
  }

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Industrial visual header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            decoration: const BoxDecoration(
              color: AppColors.ivorySubtle,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppTokens.radiusMd - 1.5),
              ),
              border: Border(
                bottom: BorderSide(
                  color: AppColors.charcoal,
                  width: AppTokens.borderStandard,
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.charcoal,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  ),
                  child: Icon(
                    listing.category.icon,
                    size: 20,
                    color: AppColors.mustard,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listing.category.label.toUpperCase(),
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.eyebrow(
                          color: AppColors.charcoalMuted,
                        ).copyWith(fontSize: 12),
                      ),
                      Text(
                        listing.batchId.isNotEmpty
                            ? '${listing.id} • ${listing.batchId}'
                            : listing.id,
                        style: AppTypography.label(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: isSaved ? 'Remove from saved' : 'Save listing',
                  onPressed: onToggleSave,
                  icon: Icon(
                    isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: isSaved ? AppColors.vermilion : AppColors.charcoal,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    GlStatusBadge(
                      label: listing.status.label,
                      tone: _statusTone(listing.status),
                    ),
                    GlStatusBadge(
                      label: listing.processingStatus.label,
                      tone: GlBadgeTone.ivory,
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceSm),
                Text(
                  listing.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.subheading(fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text(
                  listing.purityPercent != null
                      ? 'Grade: ${listing.grade} • ${listing.purityPercent!.toStringAsFixed(1)}% purity'
                      : 'Grade: ${listing.grade}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 12),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.borderSubtle),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AVAILABLE',
                              style: AppTypography.eyebrow(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 12),
                            ),
                            Text(
                              '${listing.quantity.toStringAsFixed(0)} ${listing.unit}',
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.metric(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'INDICATIVE',
                              style: AppTypography.eyebrow(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 12),
                            ),
                            Text(
                              '₹${listing.indicativePricePerUnitInr}/${listing.unit}',
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.metric(
                                fontSize: 18,
                                color: AppColors.vermilion,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Row(
                  children: [
                    const Icon(
                      Icons.apartment_rounded,
                      size: 14,
                      color: AppColors.charcoalMuted,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        listing.sellerOrgName,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.label(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.charcoalMuted,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        listing.location.shortLabel,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body(color: AppColors.charcoalMuted)
                            .copyWith(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

