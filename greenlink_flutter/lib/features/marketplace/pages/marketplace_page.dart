import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../models/marketplace_models.dart';
import '../services/marketplace_controller.dart';
import '../widgets/enquiries_tab.dart';
import '../widgets/listing_card.dart';
import '../widgets/listing_form_dialog.dart';
import '../widgets/manage_listings_tab.dart';

enum _MarketplaceTab {
  discover('Discover Lots'),
  myListings('Manage Listings'),
  enquiries('Enquiries & Requests');

  final String label;
  const _MarketplaceTab(this.label);
}

/// B2B Recovered Material Marketplace (/marketplace).
class MarketplacePage extends StatefulWidget {
  const MarketplacePage({super.key});

  @override
  State<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage> {
  _MarketplaceTab _activeTab = _MarketplaceTab.discover;
  final _searchCtrl = TextEditingController();

  String _searchQuery = '';
  MaterialCategory? _categoryFilter;
  ListingStatus? _statusFilter;
  ProcessingStatus? _processingFilter;
  String? _cityFilter;
  String? _sellerFilter;
  double? _maxPriceFilter;
  double? _minQuantityFilter;
  MarketplaceSortOption _sortOption = MarketplaceSortOption.recentlyListed;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<MaterialListing> _filteredListings(List<MaterialListing> all) {
    final q = _searchQuery.trim().toLowerCase();
    final filtered = all.where((item) {
      if (q.isNotEmpty) {
        final matches = item.name.toLowerCase().contains(q) ||
            item.category.label.toLowerCase().contains(q) ||
            item.sellerOrgName.toLowerCase().contains(q) ||
            item.grade.toLowerCase().contains(q);
        if (!matches) return false;
      }
      if (_categoryFilter != null && item.category != _categoryFilter) {
        return false;
      }
      if (_statusFilter != null && item.status != _statusFilter) {
        return false;
      }
      if (_processingFilter != null &&
          item.processingStatus != _processingFilter) {
        return false;
      }
      if (_cityFilter != null && item.location.city != _cityFilter) {
        return false;
      }
      if (_sellerFilter != null && item.sellerOrgName != _sellerFilter) {
        return false;
      }
      if (_maxPriceFilter != null &&
          item.indicativePricePerUnitInr > _maxPriceFilter!) {
        return false;
      }
      if (_minQuantityFilter != null && item.quantity < _minQuantityFilter!) {
        return false;
      }
      return true;
    }).toList();

    switch (_sortOption) {
      case MarketplaceSortOption.recentlyListed:
        filtered.sort((a, b) => b.listingDate.compareTo(a.listingDate));
      case MarketplaceSortOption.priceLowToHigh:
        filtered.sort(
          (a, b) => a.indicativePricePerUnitInr
              .compareTo(b.indicativePricePerUnitInr),
        );
      case MarketplaceSortOption.priceHighToLow:
        filtered.sort(
          (a, b) => b.indicativePricePerUnitInr
              .compareTo(a.indicativePricePerUnitInr),
        );
      case MarketplaceSortOption.quantityAvailable:
        filtered.sort((a, b) => b.quantity.compareTo(a.quantity));
    }

    return filtered;
  }

  void _clearFilters() {
    setState(() {
      _searchCtrl.clear();
      _searchQuery = '';
      _categoryFilter = null;
      _statusFilter = null;
      _processingFilter = null;
      _cityFilter = null;
      _sellerFilter = null;
      _maxPriceFilter = null;
      _minQuantityFilter = null;
    });
  }

  Future<void> _openCreateListing() async {
    final org = demoSessionController.activeOrganisation;
    final created = await ListingFormDialog.show(context, activeOrg: org);
    if (created != null) {
      marketplaceController.addListing(created);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Demo Mode: Listing "${created.name}" saved as ${created.status.label}.',
          ),
        ),
      );
    }
  }

  Future<void> _openEditListing(MaterialListing listing) async {
    final org = demoSessionController.activeOrganisation;
    final updated = await ListingFormDialog.show(
      context,
      activeOrg: org,
      existing: listing,
    );
    if (updated != null) {
      marketplaceController.updateListing(updated);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Demo Mode: Listing updated locally.'),
        ),
      );
    }
  }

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
        final org = demoSessionController.activeOrganisation;
        final canCreate = marketplaceController.canCreateListings(org);
        final allListings = marketplaceController.listings;
        final filtered = _filteredListings(allListings);
        final publishedCount = allListings
            .where((l) => l.status == ListingStatus.published)
            .length;

        final cities = allListings.map((l) => l.location.city).toSet().toList()
          ..sort();
        final sellers =
            allListings.map((l) => l.sellerOrgName).toSet().toList()..sort();

        // Reset tab if active persona cannot manage listings
        if (_activeTab == _MarketplaceTab.myListings && !canCreate) {
          _activeTab = _MarketplaceTab.discover;
        }

        return SingleChildScrollView(
          child: ResponsiveContainer(
            padding: EdgeInsets.all(pagePad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: AppTokens.spaceLg,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: GlSectionHeader(
                        eyebrow: 'B2B Material Exchange • $publishedCount Published Lots',
                        badgeTone: GlBadgeTone.mustard,
                        title: 'Recovered Material Marketplace',
                        subtitle:
                            'Discover verified secondary raw materials, inspect grade & recovery provenance, and submit buyer enquiries.',
                      ),
                    ),
                    if (canCreate)
                      GlButton(
                        key: const Key('marketplace_create_listing_button'),
                        label: 'Create Listing',
                        icon: Icons.add,
                        iconTrailing: false,
                        onPressed: _openCreateListing,
                      ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                // Sub-navigation tabs
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final tab in _MarketplaceTab.values)
                        if (tab != _MarketplaceTab.myListings || canCreate) ...[
                          _TabButton(
                            label: tab == _MarketplaceTab.enquiries
                                ? '${tab.label} (${marketplaceController.enquiries.length})'
                                : tab.label,
                            isActive: _activeTab == tab,
                            onTap: () => setState(() => _activeTab = tab),
                          ),
                          const SizedBox(width: 8),
                        ],
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceLg),
                if (_activeTab == _MarketplaceTab.discover)
                  _buildDiscoveryView(context, filtered, cities, sellers)
                else if (_activeTab == _MarketplaceTab.myListings)
                  ManageListingsTab(
                    activeOrg: org,
                    allListings: allListings,
                    onCreateListing: _openCreateListing,
                    onEditListing: _openEditListing,
                    onUpdateStatus: (id, status) {
                      marketplaceController.updateListingStatus(id, status);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Demo Mode: Listing $id marked ${status.label}.',
                          ),
                        ),
                      );
                    },
                  )
                else
                  EnquiriesTab(
                    enquiries: marketplaceController.enquiries,
                    canManageSellerEnquiries: canCreate,
                    onStatusChanged: (id, status) {
                      marketplaceController.updateEnquiryStatus(id, status);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Demo Mode: Enquiry $id updated to ${status.label}.',
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDiscoveryView(
    BuildContext context,
    List<MaterialListing> filtered,
    List<String> cities,
    List<String> sellers,
  ) {
    final columns = Responsive.value<int>(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search, Filters & Sorting panel
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const Key('marketplace_search_field'),
                      controller: _searchCtrl,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      decoration: const InputDecoration(
                        hintText:
                            'Search by material, category, grade, or seller organisation...',
                        prefixIcon: Icon(Icons.search, size: 18),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GlButton(
                    label: 'Reset',
                    variant: GlButtonVariant.outline,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    onPressed: _clearFilters,
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _FilterDropdown<MaterialCategory?>(
                    key: const Key('filter_category'),
                    label: 'Category',
                    value: _categoryFilter,
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Categories'),
                      ),
                      for (final c in MaterialCategory.values)
                        DropdownMenuItem(value: c, child: Text(c.label)),
                    ],
                    onChanged: (v) => setState(() => _categoryFilter = v),
                  ),
                  _FilterDropdown<ListingStatus?>(
                    key: const Key('filter_status'),
                    label: 'Availability',
                    value: _statusFilter,
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Statuses'),
                      ),
                      for (final s in ListingStatus.values)
                        DropdownMenuItem(value: s, child: Text(s.label)),
                    ],
                    onChanged: (v) => setState(() => _statusFilter = v),
                  ),
                  _FilterDropdown<ProcessingStatus?>(
                    label: 'Processing',
                    value: _processingFilter,
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Processing'),
                      ),
                      for (final p in ProcessingStatus.values)
                        DropdownMenuItem(value: p, child: Text(p.label)),
                    ],
                    onChanged: (v) => setState(() => _processingFilter = v),
                  ),
                  _FilterDropdown<String?>(
                    label: 'Location',
                    value: _cityFilter,
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Cities'),
                      ),
                      for (final city in cities)
                        DropdownMenuItem(value: city, child: Text(city)),
                    ],
                    onChanged: (v) => setState(() => _cityFilter = v),
                  ),
                  _FilterDropdown<String?>(
                    label: 'Seller',
                    value: _sellerFilter,
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('All Sellers'),
                      ),
                      for (final s in sellers)
                        DropdownMenuItem(value: s, child: Text(s)),
                    ],
                    onChanged: (v) => setState(() => _sellerFilter = v),
                  ),
                  _FilterDropdown<double?>(
                    label: 'Max Price',
                    value: _maxPriceFilter,
                    items: const [
                      DropdownMenuItem(value: null, child: Text('Any Price')),
                      DropdownMenuItem(value: 100, child: Text('≤ ₹100/unit')),
                      DropdownMenuItem(value: 500, child: Text('≤ ₹500/unit')),
                      DropdownMenuItem(value: 1000, child: Text('≤ ₹1000/unit')),
                    ],
                    onChanged: (v) => setState(() => _maxPriceFilter = v),
                  ),
                  _FilterDropdown<double?>(
                    label: 'Min Qty',
                    value: _minQuantityFilter,
                    items: const [
                      DropdownMenuItem(value: null, child: Text('Any Quantity')),
                      DropdownMenuItem(value: 1000, child: Text('≥ 1,000')),
                      DropdownMenuItem(value: 5000, child: Text('≥ 5,000')),
                    ],
                    onChanged: (v) => setState(() => _minQuantityFilter = v),
                  ),
                  _FilterDropdown<MarketplaceSortOption>(
                    key: const Key('marketplace_sort'),
                    label: 'Sort By',
                    value: _sortOption,
                    items: [
                      for (final s in MarketplaceSortOption.values)
                        DropdownMenuItem(value: s, child: Text(s.label)),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _sortOption = v);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        Text(
          'SHOWING ${filtered.length} RECOVERED MATERIAL LOTS (SIMULATED)',
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 11),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        if (filtered.isEmpty)
          GlCard(
            backgroundColor: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No matching material lots',
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: 4),
                Text(
                  'Adjust your search or filter criteria to inspect available lots.',
                  style: AppTypography.body(color: AppColors.charcoalMuted),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlButton(
                  label: 'Clear Filters',
                  variant: GlButtonVariant.outline,
                  onPressed: _clearFilters,
                ),
              ],
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = AppTokens.spaceLg;
              final cardWidth =
                  (constraints.maxWidth - gap * (columns - 1)) / columns;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final listing in filtered)
                    SizedBox(
                      width: cardWidth,
                      child: ListingCard(
                        listing: listing,
                        isSaved: marketplaceController.isSaved(listing.id),
                        onTap: () =>
                            context.go('/marketplace/${listing.id}'),
                        onToggleSave: () =>
                            marketplaceController.toggleSaved(listing.id),
                      ),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppColors.charcoal : AppColors.white,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: Border.all(
              color: AppColors.charcoal,
              width: AppTokens.borderStandard,
            ),
            boxShadow: isActive ? AppTokens.hardShadowSm : null,
          ),
          child: Text(
            label,
            style: AppTypography.label(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: isActive ? AppColors.white : AppColors.charcoal,
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _FilterDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 185,
      child: DropdownButtonFormField<T>(
        initialValue: value,
        isExpanded: true,
        isDense: true,
        decoration: InputDecoration(
          labelText: label,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 10,
          ),
        ),
        items: items,
        onChanged: onChanged,
      ),
    );
  }
}

