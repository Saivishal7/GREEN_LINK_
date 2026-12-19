import 'dart:async';

import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/selected_location_result.dart';
import '../services/location_utils.dart';
import '../services/map_config.dart';
import '../services/photon_geocoding_provider.dart';

/// Reusable address search, MapLibre pin adjuster, and geolocation picker.
///
/// Uses [PhotonGeocodingProvider] by default (or any [AddressAutocompleteProvider]
/// / custom [PhotonGeocodingProvider]) and OpenFreeMap via MapLibre.
class GlLocationPicker extends StatefulWidget {
  final SelectedLocationResult? initialLocation;
  final ValueChanged<SelectedLocationResult> onLocationChanged;
  final PhotonGeocodingProvider? geocodingProvider;
  final Future<GeolocationResult> Function()? currentLocationFetcher;
  final Duration debounceDuration;
  final double mapHeight;

  const GlLocationPicker({
    super.key,
    this.initialLocation,
    required this.onLocationChanged,
    this.geocodingProvider,
    this.currentLocationFetcher,
    this.debounceDuration = const Duration(milliseconds: 400),
    this.mapHeight = 220,
  });

  @override
  State<GlLocationPicker> createState() => _GlLocationPickerState();
}

class _GlLocationPickerState extends State<GlLocationPicker> {
  late final PhotonGeocodingProvider _provider;
  late final TextEditingController _searchCtrl;

  Timer? _debounce;
  bool _searching = false;
  bool _locating = false;
  bool _hasSearched = false;
  String? _searchError;
  String? _locationError;
  List<SelectedLocationResult> _suggestions = const [];

  late SelectedLocationResult _selected;
  MapLibreMapController? _mapController;
  bool _styleLoaded = false;

  @override
  void initState() {
    super.initState();
    _provider = widget.geocodingProvider ?? PhotonGeocodingProvider();
    _selected = widget.initialLocation ??
        const SelectedLocationResult(
          address: '',
          city: '',
          state: '',
          pinCode: null,
          latitude: 12.9716,
          longitude: 77.5946,
        );
    _searchCtrl = TextEditingController(
      text: widget.initialLocation?.formattedSummary ?? '',
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearchChanged(String raw) {
    _debounce?.cancel();
    final trimmed = raw.trim();

    if (trimmed.length < PhotonGeocodingProvider.minQueryLength) {
      setState(() {
        _searching = false;
        _hasSearched = false;
        _searchError = null;
        _suggestions = const [];
      });
      return;
    }

    _debounce = Timer(widget.debounceDuration, () => _executeSearch(trimmed));
  }

  Future<void> _executeSearch(String query) async {
    if (!mounted) return;
    setState(() {
      _searching = true;
      _searchError = null;
    });

    try {
      final results = await _provider.searchSuggestions(query);
      if (!mounted) return;
      setState(() {
        _searching = false;
        _hasSearched = true;
        _suggestions = results;
      });
    } on GeocodingException catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _hasSearched = true;
        _searchError = e.message;
        _suggestions = const [];
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _hasSearched = true;
        _searchError = 'Search failed: $e';
        _suggestions = const [];
      });
    }
  }

  void _selectSuggestion(SelectedLocationResult item) {
    setState(() {
      _selected = item;
      _suggestions = const [];
      _hasSearched = false;
      _searchError = null;
      _searchCtrl.text = item.formattedSummary;
    });
    widget.onLocationChanged(item);
    _syncMapPin(moveCamera: true);
  }

  void _adjustPin(double lat, double lng) {
    final updated = _selected.copyWith(
      latitude: lat,
      longitude: lng,
      address: _selected.address.isNotEmpty
          ? _selected.address
          : 'Adjusted Map Pin',
    );
    setState(() => _selected = updated);
    widget.onLocationChanged(updated);
    _syncMapPin(moveCamera: false);
  }

  Future<void> _useCurrentLocation() async {
    setState(() {
      _locating = true;
      _locationError = null;
    });

    final fetcher =
        widget.currentLocationFetcher ?? GeolocationService.getCurrentLocation;
    final res = await fetcher();
    if (!mounted) return;

    if (res.isSuccess && res.point != null) {
      final pt = res.point!;
      final updated = _selected.copyWith(
        latitude: pt.latitude,
        longitude: pt.longitude,
        address: _selected.address.isNotEmpty
            ? _selected.address
            : 'Current Device Location',
      );
      setState(() {
        _locating = false;
        _selected = updated;
        _locationError = null;
      });
      widget.onLocationChanged(updated);
      await _syncMapPin(moveCamera: true);
    } else {
      setState(() {
        _locating = false;
        _locationError =
            res.errorMessage ?? 'Unable to access current location.';
      });
    }
  }

  Future<void> _syncMapPin({required bool moveCamera}) async {
    final ctrl = _mapController;
    if (ctrl == null || !_styleLoaded) return;
    await ctrl.clearCircles();
    await ctrl.addCircle(
      CircleOptions(
        geometry: LatLng(_selected.latitude, _selected.longitude),
        circleRadius: 9.0,
        circleColor: '#E43D12',
        circleStrokeColor: '#242321',
        circleStrokeWidth: 2.5,
      ),
    );
    if (moveCamera) {
      await ctrl.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(_selected.latitude, _selected.longitude),
          13.5,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 340,
              child: TextField(
                key: const Key('gl_location_search_field'),
                controller: _searchCtrl,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  labelText: 'Search Address, City or PIN Code',
                  hintText: 'Type at least 3 characters (e.g. Electronic City, 560100)',
                  prefixIcon: const Icon(Icons.search, size: 18),
                  suffixIcon: _searching
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : (_searchCtrl.text.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchCtrl.clear();
                                _onSearchChanged('');
                              },
                              icon: const Icon(Icons.close, size: 18),
                            )
                          : null),
                ),
              ),
            ),
            GlButton(
              key: const Key('gl_location_my_pos_btn'),
              label: _locating ? 'Locating...' : 'Use Current Location',
              variant: GlButtonVariant.outline,
              icon: Icons.my_location_rounded,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              onPressed: _locating ? null : _useCurrentLocation,
            ),
          ],
        ),
        if (_searchError != null) ...[
          const SizedBox(height: AppTokens.spaceSm),
          Container(
            key: const Key('gl_location_search_error'),
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.errorSurface,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(color: AppColors.error),
            ),
            child: Text(
              _searchError!,
              style: AppTypography.body(color: AppColors.charcoal)
                  .copyWith(fontSize: 13),
            ),
          ),
        ],
        if (_locationError != null) ...[
          const SizedBox(height: AppTokens.spaceSm),
          Container(
            key: const Key('gl_location_permission_error'),
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.errorSurface,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(color: AppColors.error),
            ),
            child: Text(
              _locationError!,
              style: AppTypography.body(color: AppColors.charcoal)
                  .copyWith(fontSize: 13),
            ),
          ),
        ],
        if (_suggestions.isNotEmpty) ...[
          const SizedBox(height: AppTokens.spaceSm),
          Container(
            key: const Key('gl_location_suggestions_list'),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(
                color: AppColors.charcoal,
                width: AppTokens.borderStandard,
              ),
            ),
            child: Column(
              children: [
                for (int i = 0; i < _suggestions.length; i++) ...[
                  if (i > 0) const Divider(height: 1, color: AppColors.borderSubtle),
                  InkWell(
                    key: Key('gl_location_suggestion_$i'),
                    onTap: () => _selectSuggestion(_suggestions[i]),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 18,
                            color: AppColors.vermilion,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _suggestions[i].formattedSummary,
                              style: AppTypography.body(color: AppColors.charcoal)
                                  .copyWith(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ] else if (_hasSearched && !_searching && _searchError == null) ...[
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            key: const Key('gl_location_empty_state'),
            'No matching addresses found. Try another query or click the map below to set the pin manually.',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
        ],
        const SizedBox(height: AppTokens.spaceMd),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          child: Container(
            height: widget.mapHeight,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.charcoal,
                width: AppTokens.borderStandard,
              ),
            ),
            child: MapConfig.useFallbackPreview
                ? _PickerFallbackMap(
                    selected: _selected,
                    onAdjustPin: _adjustPin,
                  )
                : Stack(
                    children: [
                      MapLibreMap(
                        key: const Key('gl_location_maplibre'),
                        styleString: MapConfig.openFreeMapStyleUrl,
                        initialCameraPosition: CameraPosition(
                          target: LatLng(_selected.latitude, _selected.longitude),
                          zoom: 12.0,
                        ),
                        onMapCreated: (ctrl) => _mapController = ctrl,
                        onStyleLoadedCallback: () {
                          if (!mounted) return;
                          setState(() => _styleLoaded = true);
                          _syncMapPin(moveCamera: false);
                        },
                        onMapClick: (point, coords) =>
                            _adjustPin(coords.latitude, coords.longitude),
                      ),
                      if (!_styleLoaded)
                        Container(
                          color: AppColors.ivory.withValues(alpha: 0.8),
                          child: const GlLoadingIndicator(
                            label: 'Loading OpenFreeMap...',
                          ),
                        ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Click anywhere on the map to adjust the pin. ${MapConfig.attributionText}',
          style: AppTypography.body(color: AppColors.charcoalSoft)
              .copyWith(fontSize: 12),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        Container(
          key: const Key('gl_location_readout'),
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.ivory,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: Border.all(color: AppColors.charcoal),
          ),
          child: Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              _ReadoutChip(
                label: 'Address',
                value: _selected.address.isEmpty ? 'Not set' : _selected.address,
              ),
              _ReadoutChip(
                label: 'City / State',
                value: [
                  if (_selected.city.isNotEmpty) _selected.city,
                  if (_selected.state.isNotEmpty) _selected.state,
                ].join(', ').isEmpty
                    ? 'Not set'
                    : [
                        if (_selected.city.isNotEmpty) _selected.city,
                        if (_selected.state.isNotEmpty) _selected.state,
                      ].join(', '),
              ),
              _ReadoutChip(
                label: 'PIN Code',
                value: _selected.pinCode ?? 'N/A',
              ),
              _ReadoutChip(
                label: 'Coordinates',
                value:
                    '${_selected.latitude.toStringAsFixed(5)}, ${_selected.longitude.toStringAsFixed(5)}',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReadoutChip extends StatelessWidget {
  final String label;
  final String value;

  const _ReadoutChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
        Text(
          value,
          style: AppTypography.label(fontSize: 13),
        ),
      ],
    );
  }
}

class _PickerFallbackMap extends StatelessWidget {
  final SelectedLocationResult selected;
  final void Function(double lat, double lng) onAdjustPin;

  const _PickerFallbackMap({
    required this.selected,
    required this.onAdjustPin,
  });

  static const double _minLat = 8.0;
  static const double _maxLat = 28.0;
  static const double _minLng = 68.0;
  static const double _maxLng = 88.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final normX = ((selected.longitude - _minLng) / (_maxLng - _minLng))
            .clamp(0.05, 0.92);
        final normY = (1.0 - ((selected.latitude - _minLat) / (_maxLat - _minLat)))
            .clamp(0.08, 0.88);

        return GestureDetector(
          key: const Key('gl_location_fallback_map'),
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) {
            final nx = (details.localPosition.dx / w).clamp(0.0, 1.0);
            final ny = (details.localPosition.dy / h).clamp(0.0, 1.0);
            final lat = _maxLat - ny * (_maxLat - _minLat);
            final lng = _minLng + nx * (_maxLng - _minLng);
            onAdjustPin(lat, lng);
          },
          child: Container(
            color: AppColors.ivorySubtle,
            child: Stack(
              children: [
                Positioned(
                  left: normX * (w - 28),
                  top: normY * (h - 28),
                  child: const Icon(
                    Icons.location_pin,
                    color: AppColors.vermilion,
                    size: 28,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Modal dialog wrapper for [GlLocationPicker] so any form can pick a location
/// and receive a [SelectedLocationResult].
class GlLocationPickerDialog extends StatefulWidget {
  final SelectedLocationResult? initialLocation;
  final PhotonGeocodingProvider? geocodingProvider;
  final Future<GeolocationResult> Function()? currentLocationFetcher;

  const GlLocationPickerDialog({
    super.key,
    this.initialLocation,
    this.geocodingProvider,
    this.currentLocationFetcher,
  });

  static Future<SelectedLocationResult?> show(
    BuildContext context, {
    SelectedLocationResult? initialLocation,
    PhotonGeocodingProvider? geocodingProvider,
    Future<GeolocationResult> Function()? currentLocationFetcher,
  }) {
    return showDialog<SelectedLocationResult>(
      context: context,
      builder: (_) => GlLocationPickerDialog(
        initialLocation: initialLocation,
        geocodingProvider: geocodingProvider,
        currentLocationFetcher: currentLocationFetcher,
      ),
    );
  }

  @override
  State<GlLocationPickerDialog> createState() => _GlLocationPickerDialogState();
}

class _GlLocationPickerDialogState extends State<GlLocationPickerDialog> {
  SelectedLocationResult? _current;

  @override
  void initState() {
    super.initState();
    _current = widget.initialLocation ??
        const SelectedLocationResult(
          address: 'Selected Map Point',
          city: '',
          state: '',
          pinCode: null,
          latitude: 12.9716,
          longitude: 77.5946,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Location on Map',
                style: AppTypography.subheading(fontSize: 22),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              GlLocationPicker(
                initialLocation: widget.initialLocation,
                geocodingProvider: widget.geocodingProvider,
                currentLocationFetcher: widget.currentLocationFetcher,
                onLocationChanged: (loc) => _current = loc,
              ),
              const SizedBox(height: AppTokens.spaceLg),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    GlButton(
                      label: 'Cancel',
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    GlButton(
                      key: const Key('gl_location_confirm_btn'),
                      label: 'Use This Location',
                      onPressed: () => Navigator.of(context).pop(_current),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

