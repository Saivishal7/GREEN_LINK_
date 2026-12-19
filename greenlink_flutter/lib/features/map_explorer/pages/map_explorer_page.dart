import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/models/collection_models.dart';
import '../../collections/services/collections_controller.dart';
import '../../demo/demo_session_controller.dart';
import '../../marketplace/models/marketplace_models.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../../organisations/models/organisation_models.dart';
import '../data/map_demo_repository.dart';
import '../models/map_location_models.dart';
import '../services/location_utils.dart';
import '../widgets/map_canvas_view.dart';
import '../widgets/map_detail_panel.dart';

/// Location-Based Partner, Collection & Material Discovery (/map).
class MapExplorerPage extends StatefulWidget {
  const MapExplorerPage({super.key});

  @override
  State<MapExplorerPage> createState() => _MapExplorerPageState();
}

class _MapExplorerPageState extends State<MapExplorerPage> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  bool _isListView = false;

  MapMarkerKind? _kindFilter;
  FacilityType? _facilityFilter;
  String? _capabilityFilter;
  CollectionStatus? _collectionStatusFilter;
  MaterialCategory? _materialCategoryFilter;

  String? _selectedId;
  GeoPoint? _userLocation;
  GeoPoint? _pickedLocation;
  String? _locationError;
  bool _locating = false;
  int _fitBoundsVersion = 0;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _locateUser() async {
    setState(() {
      _locating = true;
      _locationError = null;
    });
    final res = await GeolocationService.getCurrentLocation();
    if (!mounted) return;
    setState(() {
      _locating = false;
      if (res.isSuccess) {
        _userLocation = res.point;
        _locationError = null;
      } else {
        _locationError = res.errorMessage;
      }
    });
  }

  List<MapExplorerItem> _applyFilters(List<MapExplorerItem> all) {
    final q = _searchQuery.trim().toLowerCase();
    return all.where((item) {
      if (q.isNotEmpty) {
        final hit = item.organisationName.toLowerCase().contains(q) ||
            item.city.toLowerCase().contains(q) ||
            item.pinCode.toLowerCase().contains(q) ||
            item.title.toLowerCase().contains(q);
        if (!hit) return false;
      }
      if (_kindFilter != null && item.kind != _kindFilter) return false;
      if (_facilityFilter != null && item.facilityType != _facilityFilter) {
        return false;
      }
      if (_capabilityFilter != null &&
          !item.capabilities.any(
            (c) => c.toLowerCase() == _capabilityFilter!.toLowerCase(),
          )) {
        return false;
      }
      if (_collectionStatusFilter != null &&
          item.collectionRequest?.status != _collectionStatusFilter) {
        return false;
      }
      if (_materialCategoryFilter != null &&
          item.materialListing?.category != _materialCategoryFilter) {
        return false;
      }
      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _searchCtrl.clear();
      _searchQuery = '';
      _kindFilter = null;
      _facilityFilter = null;
      _capabilityFilter = null;
      _collectionStatusFilter = null;
      _materialCategoryFilter = null;
    });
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
        collectionsController,
      ]),
      builder: (context, _) {
        final activeOrg = demoSessionController.activeOrganisation;
        final all = MapDemoRepository.buildAllItems(activeOrg);
        final filtered = _applyFilters(all);

        MapExplorerItem? selected;
        if (filtered.isNotEmpty) {
          selected = filtered.firstWhere(
            (e) => e.id == _selectedId,
            orElse: () => filtered.first,
          );
        }

        final isDesktop = Responsive.isDesktop(context);
        final allCaps = {
          for (final item in all) ...item.capabilities,
        }.toList()
          ..sort();

        return SingleChildScrollView(
          child: ResponsiveContainer(
            padding: EdgeInsets.all(pagePad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: AppTokens.spaceLg,
                  runSpacing: AppTokens.spaceMd,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: GlSectionHeader(
                        eyebrow:
                            'Location Explorer • ${filtered.length} Active Pins',
                        badgeTone: GlBadgeTone.blush,
                        title: 'Partner, Facility & Material Discovery',
                        subtitle:
                            'Locate collection centres, sorting hubs, repairers, recyclers, and available material lots across the network.',
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        GlButton(
                          key: const Key('map_use_location_btn'),
                          label: _locating ? 'Locating...' : 'My Location',
                          variant: GlButtonVariant.outline,
                          icon: Icons.my_location_rounded,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          onPressed: _locating ? null : _locateUser,
                        ),
                        if (!_isListView)
                          GlButton(
                            key: const Key('map_fit_markers_btn'),
                            label: 'Fit Markers',
                            variant: GlButtonVariant.outline,
                            icon: Icons.fit_screen_rounded,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            onPressed: () =>
                                setState(() => _fitBoundsVersion++),
                          ),
                        ChoiceChip(
                          key: const Key('map_view_toggle'),
                          label: const Text('Map View'),
                          selected: !_isListView,
                          selectedColor: AppColors.charcoal,
                          backgroundColor: AppColors.white,
                          labelStyle: AppTypography.label(
                            fontSize: 12,
                            color: !_isListView
                                ? AppColors.white
                                : AppColors.charcoal,
                          ),
                          side: const BorderSide(color: AppColors.charcoal),
                          onSelected: (_) =>
                              setState(() => _isListView = false),
                        ),
                        ChoiceChip(
                          key: const Key('list_view_toggle'),
                          label: const Text('List View'),
                          selected: _isListView,
                          selectedColor: AppColors.charcoal,
                          backgroundColor: AppColors.white,
                          labelStyle: AppTypography.label(
                            fontSize: 12,
                            color: _isListView
                                ? AppColors.white
                                : AppColors.charcoal,
                          ),
                          side: const BorderSide(color: AppColors.charcoal),
                          onSelected: (_) =>
                              setState(() => _isListView = true),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                // Search & unified filter bar
                GlCard(
                  backgroundColor: AppColors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              key: const Key('map_search_field'),
                              controller: _searchCtrl,
                              onChanged: (v) =>
                                  setState(() => _searchQuery = v),
                              decoration: const InputDecoration(
                                hintText:
                                    'Search by organisation, city, PIN code, or facility name...',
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
                          _MapFilterDropdown<MapMarkerKind?>(
                            key: const Key('map_filter_kind'),
                            label: 'Marker Type',
                            value: _kindFilter,
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('All Markers'),
                              ),
                              for (final k in MapMarkerKind.values)
                                DropdownMenuItem(
                                  value: k,
                                  child: Text(k.label),
                                ),
                            ],
                            onChanged: (v) => setState(() => _kindFilter = v),
                          ),
                          _MapFilterDropdown<FacilityType?>(
                            label: 'Facility Type',
                            value: _facilityFilter,
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('All Facilities'),
                              ),
                              for (final f in FacilityType.values)
                                DropdownMenuItem(
                                  value: f,
                                  child: Text(f.label),
                                ),
                            ],
                            onChanged: (v) =>
                                setState(() => _facilityFilter = v),
                          ),
                          _MapFilterDropdown<String?>(
                            label: 'Capability',
                            value: _capabilityFilter,
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('All Capabilities'),
                              ),
                              for (final c in allCaps)
                                DropdownMenuItem(value: c, child: Text(c)),
                            ],
                            onChanged: (v) =>
                                setState(() => _capabilityFilter = v),
                          ),
                          _MapFilterDropdown<CollectionStatus?>(
                            label: 'Collection Status',
                            value: _collectionStatusFilter,
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('All Collections'),
                              ),
                              for (final s in CollectionStatus.values)
                                DropdownMenuItem(
                                  value: s,
                                  child: Text(s.label),
                                ),
                            ],
                            onChanged: (v) =>
                                setState(() => _collectionStatusFilter = v),
                          ),
                          _MapFilterDropdown<MaterialCategory?>(
                            label: 'Material Category',
                            value: _materialCategoryFilter,
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('All Materials'),
                              ),
                              for (final m in MaterialCategory.values)
                                DropdownMenuItem(
                                  value: m,
                                  child: Text(m.label),
                                ),
                            ],
                            onChanged: (v) =>
                                setState(() => _materialCategoryFilter = v),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceLg),
                if (_locationError != null) ...[
                  GlCard(
                    backgroundColor: AppColors.errorSurface,
                    borderColor: AppColors.error,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_off_outlined,
                          color: AppColors.error,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _locationError!,
                            style: AppTypography.body(color: AppColors.charcoal),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                ],
                if (_pickedLocation != null || _userLocation != null) ...[
                  GlCard(
                    key: const Key('map_picked_point_bar'),
                    backgroundColor: AppColors.ivorySubtle,
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (_pickedLocation != null)
                          Text(
                            'Picked Coordinates: ${_pickedLocation!.formatted}',
                            style: AppTypography.label(fontSize: 13),
                          ),
                        if (_userLocation != null)
                          Text(
                            'Your Position: ${_userLocation!.formatted}',
                            style: AppTypography.label(fontSize: 13),
                          ),
                        if (_pickedLocation != null && _userLocation != null)
                          GlStatusBadge(
                            label:
                                '${LocationUtils.formatDistanceKm(LocationUtils.haversineDistanceKm(_userLocation!.latitude, _userLocation!.longitude, _pickedLocation!.latitude, _pickedLocation!.longitude))} away',
                            tone: GlBadgeTone.mustard,
                          ),
                        if (_pickedLocation != null)
                          TextButton(
                            onPressed: () =>
                                setState(() => _pickedLocation = null),
                            child: const Text('Clear Pick'),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                ],
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 7,
                        child: _isListView
                            ? _MapListView(
                                items: filtered,
                                selectedItem: selected,
                                referencePoint: _pickedLocation ?? _userLocation,
                                onSelect: (item) =>
                                    setState(() => _selectedId = item.id),
                              )
                            : MapCanvasView(
                                items: filtered,
                                selectedItem: selected,
                                userLocation: _userLocation,
                                pickedLocation: _pickedLocation,
                                fitBoundsRequestVersion: _fitBoundsVersion,
                                onMapPicked: (pt) =>
                                    setState(() => _pickedLocation = pt),
                                onSelectItem: (item) =>
                                    setState(() => _selectedId = item.id),
                              ),
                      ),
                      const SizedBox(width: AppTokens.spaceLg),
                      Expanded(
                        flex: 4,
                        child: MapDetailPanel(
                          item: selected,
                          referencePoint: _pickedLocation ?? _userLocation,
                        ),
                      ),
                    ],
                  )
                else
                  Column(
                    children: [
                      if (_isListView)
                        _MapListView(
                          items: filtered,
                          selectedItem: selected,
                          referencePoint: _pickedLocation ?? _userLocation,
                          onSelect: (item) =>
                              setState(() => _selectedId = item.id),
                        )
                      else
                        MapCanvasView(
                          items: filtered,
                          selectedItem: selected,
                          userLocation: _userLocation,
                          pickedLocation: _pickedLocation,
                          fitBoundsRequestVersion: _fitBoundsVersion,
                          onMapPicked: (pt) =>
                              setState(() => _pickedLocation = pt),
                          onSelectItem: (item) =>
                              setState(() => _selectedId = item.id),
                        ),
                      const SizedBox(height: AppTokens.spaceLg),
                      MapDetailPanel(
                        item: selected,
                        referencePoint: _pickedLocation ?? _userLocation,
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

class _MapListView extends StatelessWidget {
  final List<MapExplorerItem> items;
  final MapExplorerItem? selectedItem;
  final GeoPoint? referencePoint;
  final ValueChanged<MapExplorerItem> onSelect;

  const _MapListView({
    required this.items,
    required this.selectedItem,
    this.referencePoint,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return GlCard(
        backgroundColor: AppColors.white,
        child: Text(
          'No locations match the current search and filter criteria.',
          style: AppTypography.body(color: AppColors.charcoalMuted),
        ),
      );
    }

    return Column(
      children: [
        for (int i = 0; i < items.length; i++) ...[
          GlCard(
            key: Key('map_list_item_${items[i].id}'),
            backgroundColor: selectedItem?.id == items[i].id
                ? AppColors.blush
                : AppColors.white,
            onTap: () => onSelect(items[i]),
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: items[i].kind.color,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(color: AppColors.charcoal),
                  ),
                  child: Icon(
                    items[i].kind.icon,
                    size: 18,
                    color: (items[i].kind.color == AppColors.mustard ||
                            items[i].kind.color == AppColors.blush)
                        ? AppColors.charcoal
                        : AppColors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items[i].title,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.label(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${items[i].organisationName} • ${items[i].shortLocation}',
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body(
                          color: AppColors.charcoalMuted,
                        ).copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                GlStatusBadge(
                  label: items[i].operatingStatus,
                  tone: GlBadgeTone.ivory,
                ),
              ],
            ),
          ),
          if (i < items.length - 1) const SizedBox(height: AppTokens.spaceSm),
        ],
      ],
    );
  }
}

class _MapFilterDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _MapFilterDropdown({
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

