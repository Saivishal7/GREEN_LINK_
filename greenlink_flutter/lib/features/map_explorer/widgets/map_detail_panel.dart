import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/map_location_models.dart';
import '../services/location_utils.dart';

/// Detail panel displaying facility, material listing, or collection request
/// specifics for the currently selected map marker.
class MapDetailPanel extends StatelessWidget {
  final MapExplorerItem? item;
  final GeoPoint? referencePoint;

  const MapDetailPanel({
    super.key,
    required this.item,
    this.referencePoint,
  });

  @override
  Widget build(BuildContext context) {
    if (item == null) {
      return GlCard(
        backgroundColor: AppColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlStatusBadge(
              label: 'Location Inspector',
              tone: GlBadgeTone.ivory,
            ),
            const SizedBox(height: AppTokens.spaceMd),
            Text(
              'Select a marker or list item',
              style: AppTypography.subheading(fontSize: 20),
            ),
            const SizedBox(height: 6),
            Text(
              'Click any facility, collection pickup, or recovered material pin to inspect capabilities, coordinates, and live actions.',
              style: AppTypography.body(color: AppColors.charcoalMuted),
            ),
          ],
        ),
      );
    }

    final current = item!;
    final listing = current.materialListing;
    final collection = current.collectionRequest;

    return GlCard(
      key: const Key('map_detail_panel'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              GlStatusBadge(
                label: current.kind.label,
                tone: GlBadgeTone.mustard,
                icon: current.kind.icon,
              ),
              GlStatusBadge(
                label: current.operatingStatus,
                tone: GlBadgeTone.ivory,
              ),
              if (current.isCurrentDemoOrg)
                const GlStatusBadge(
                  label: 'Active Demo Org',
                  tone: GlBadgeTone.vermilion,
                ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            current.title,
            style: AppTypography.subheading(fontSize: 21),
          ),
          const SizedBox(height: 4),
          Text(
            current.organisationName,
            style: AppTypography.label(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.vermilion,
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _DetailRow('Address', '${current.address}, ${current.shortLocation}'),
          _DetailRow('Contact', current.contactInfo),
          _DetailRow(
            'Coordinates',
            '${current.latitude.toStringAsFixed(4)}, ${current.longitude.toStringAsFixed(4)}',
          ),
          if (referencePoint != null)
            _DetailRow(
              'Straight-Line Distance',
              '${LocationUtils.formatDistanceKm(LocationUtils.haversineDistanceKm(referencePoint!.latitude, referencePoint!.longitude, current.latitude, current.longitude))} from ${referencePoint!.label ?? 'Reference'}',
            ),
          if (current.facilityType != null)
            _DetailRow('Facility Type', current.facilityType!.label),
          if (listing != null) ...[
            const Divider(color: AppColors.borderSubtle),
            _DetailRow(
              'Quantity',
              '${listing.quantity.toStringAsFixed(0)} ${listing.unit}',
            ),
            _DetailRow('Grade', listing.grade),
            _DetailRow(
              'Indicative',
              '₹${listing.indicativePricePerUnitInr}/${listing.unit}',
            ),
          ],
          if (collection != null) ...[
            const Divider(color: AppColors.borderSubtle),
            _DetailRow('Request ID', collection.id),
            _DetailRow('Category', collection.materialCategory),
            _DetailRow('Pickup Status', collection.status.label),
            if (collection.scheduledPickupDate != null)
              _DetailRow(
                'Scheduled',
                '${collection.scheduledPickupDate!.day}/${collection.scheduledPickupDate!.month}/${collection.scheduledPickupDate!.year}',
              ),
            if (collection.assignment != null)
              _DetailRow('Partner', collection.assignment!.partnerOrgName),
          ],
          if (current.recentActivitySummary != null)
            _DetailRow('Activity', current.recentActivitySummary!),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            'CAPABILITIES & SERVICES',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final cap in current.capabilities)
                GlStatusBadge(label: cap, tone: GlBadgeTone.blush),
              for (final svc in current.services)
                GlStatusBadge(label: svc, tone: GlBadgeTone.ivory),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          if (listing != null)
            GlButton(
              key: const Key('map_open_listing_button'),
              label: 'Open Marketplace Listing',
              fullWidth: true,
              icon: Icons.storefront_outlined,
              onPressed: () => context.go('/marketplace/${listing.id}'),
            )
          else if (collection != null)
            GlButton(
              key: const Key('map_open_collection_button'),
              label: 'Open Collection Request',
              fullWidth: true,
              icon: Icons.local_shipping_outlined,
              onPressed: () => context.go(AppRoutes.collections),
            )
          else
            GlButton(
              key: const Key('map_open_org_button'),
              label: 'View Organisation Profile',
              variant: GlButtonVariant.outline,
              fullWidth: true,
              icon: Icons.apartment_rounded,
              onPressed: () => context.go(AppRoutes.organisations),
            ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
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

