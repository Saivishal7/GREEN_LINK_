import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/map_location_models.dart';
import '../services/location_utils.dart';
import '../services/map_config.dart';

/// Interactive MapLibre + OpenFreeMap surface with custom GreenLink markers,
/// camera fitting, map-click coordinate picking, loading/error states, and
/// OpenStreetMap/OpenFreeMap attribution.
class MapCanvasView extends StatelessWidget {
  final List<MapExplorerItem> items;
  final MapExplorerItem? selectedItem;
  final ValueChanged<MapExplorerItem> onSelectItem;
  final GeoPoint? userLocation;
  final GeoPoint? pickedLocation;
  final ValueChanged<GeoPoint>? onMapPicked;
  final int fitBoundsRequestVersion;

  const MapCanvasView({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onSelectItem,
    this.userLocation,
    this.pickedLocation,
    this.onMapPicked,
    this.fitBoundsRequestVersion = 0,
  });

  @override
  Widget build(BuildContext context) {
    if (MapConfig.useFallbackPreview) {
      return _SchematicMapFallback(
        items: items,
        selectedItem: selectedItem,
        onSelectItem: onSelectItem,
        pickedLocation: pickedLocation,
        onMapPicked: onMapPicked,
      );
    }

    return _LiveMapLibreView(
      items: items,
      selectedItem: selectedItem,
      onSelectItem: onSelectItem,
      userLocation: userLocation,
      pickedLocation: pickedLocation,
      onMapPicked: onMapPicked,
      fitBoundsRequestVersion: fitBoundsRequestVersion,
    );
  }
}

class _LiveMapLibreView extends StatefulWidget {
  final List<MapExplorerItem> items;
  final MapExplorerItem? selectedItem;
  final ValueChanged<MapExplorerItem> onSelectItem;
  final GeoPoint? userLocation;
  final GeoPoint? pickedLocation;
  final ValueChanged<GeoPoint>? onMapPicked;
  final int fitBoundsRequestVersion;

  const _LiveMapLibreView({
    required this.items,
    required this.selectedItem,
    required this.onSelectItem,
    this.userLocation,
    this.pickedLocation,
    this.onMapPicked,
    required this.fitBoundsRequestVersion,
  });

  @override
  State<_LiveMapLibreView> createState() => _LiveMapLibreViewState();
}

class _LiveMapLibreViewState extends State<_LiveMapLibreView> {
  MapLibreMapController? _controller;
  bool _styleLoaded = false;
  String? _mapError;
  final Map<String, MapExplorerItem> _circleItemMap = {};

  @override
  void didUpdateWidget(covariant _LiveMapLibreView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_styleLoaded && _controller != null) {
      if (oldWidget.items != widget.items ||
          oldWidget.selectedItem?.id != widget.selectedItem?.id ||
          oldWidget.userLocation != widget.userLocation ||
          oldWidget.pickedLocation != widget.pickedLocation) {
        _syncMarkers();
      }
      if (oldWidget.fitBoundsRequestVersion != widget.fitBoundsRequestVersion) {
        _fitCameraToMarkers();
      }
      if (oldWidget.userLocation != widget.userLocation &&
          widget.userLocation != null) {
        _controller?.animateCamera(
          CameraUpdate.newLatLngZoom(
            LatLng(
              widget.userLocation!.latitude,
              widget.userLocation!.longitude,
            ),
            11.0,
          ),
        );
      }
    }
  }

  Future<void> _onStyleLoaded() async {
    if (!mounted) return;
    setState(() {
      _styleLoaded = true;
      _mapError = null;
    });
    await _syncMarkers();
    await _fitCameraToMarkers();
  }

  Future<void> _syncMarkers() async {
    final controller = _controller;
    if (controller == null || !_styleLoaded) return;

    try {
      await controller.clearCircles();
      _circleItemMap.clear();

      for (final item in widget.items) {
        final isSelected = widget.selectedItem?.id == item.id;
        final circle = await controller.addCircle(
          CircleOptions(
            geometry: LatLng(item.latitude, item.longitude),
            circleRadius: isSelected
                ? 11.0
                : (item.isCurrentDemoOrg ? 9.5 : 8.0),
            circleColor: item.kind.hexColor,
            circleStrokeColor:
                isSelected ? '#E43D12' : '#242321',
            circleStrokeWidth: isSelected ? 3.0 : 2.0,
            circleOpacity: 0.95,
          ),
        );
        _circleItemMap[circle.id] = item;
      }

      if (widget.userLocation != null) {
        await controller.addCircle(
          CircleOptions(
            geometry: LatLng(
              widget.userLocation!.latitude,
              widget.userLocation!.longitude,
            ),
            circleRadius: 8.5,
            circleColor: '#1976D2',
            circleStrokeColor: '#FFFFFF',
            circleStrokeWidth: 2.5,
          ),
        );
      }

      if (widget.pickedLocation != null) {
        await controller.addCircle(
          CircleOptions(
            geometry: LatLng(
              widget.pickedLocation!.latitude,
              widget.pickedLocation!.longitude,
            ),
            circleRadius: 9.0,
            circleColor: '#EFB11D',
            circleStrokeColor: '#242321',
            circleStrokeWidth: 2.5,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _mapError = 'Unable to render map markers: $e');
      }
    }
  }

  Future<void> _fitCameraToMarkers() async {
    final controller = _controller;
    if (controller == null || !_styleLoaded || widget.items.isEmpty) return;

    if (widget.items.length == 1) {
      final only = widget.items.first;
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(only.latitude, only.longitude),
          11.0,
        ),
      );
      return;
    }

    var minLat = widget.items.first.latitude;
    var maxLat = widget.items.first.latitude;
    var minLng = widget.items.first.longitude;
    var maxLng = widget.items.first.longitude;

    for (final item in widget.items.skip(1)) {
      minLat = math.min(minLat, item.latitude);
      maxLat = math.max(maxLat, item.latitude);
      minLng = math.min(minLng, item.longitude);
      maxLng = math.max(maxLng, item.longitude);
    }

    await controller.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLng),
          northeast: LatLng(maxLat, maxLng),
        ),
        left: 48,
        top: 48,
        right: 48,
        bottom: 48,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initialTarget = widget.selectedItem != null
        ? LatLng(widget.selectedItem!.latitude, widget.selectedItem!.longitude)
        : const LatLng(16.5, 76.5);

    return GlCard(
      key: const Key('maplibre_canvas'),
      backgroundColor: AppColors.white,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppTokens.radiusMd - 1.5),
            ),
            child: SizedBox(
              height: 460,
              child: Stack(
                children: [
                  MapLibreMap(
                    styleString: MapConfig.openFreeMapStyleUrl,
                    initialCameraPosition: CameraPosition(
                      target: initialTarget,
                      zoom: 5.2,
                    ),
                    compassEnabled: true,
                    myLocationEnabled: false,
                    onMapCreated: (controller) {
                      _controller = controller;
                      controller.onCircleTapped.add((circle) {
                        final item = _circleItemMap[circle.id];
                        if (item != null) {
                          widget.onSelectItem(item);
                        }
                      });
                    },
                    onStyleLoadedCallback: _onStyleLoaded,
                    onMapClick: (point, coordinates) {
                      widget.onMapPicked?.call(
                        GeoPoint(
                          latitude: coordinates.latitude,
                          longitude: coordinates.longitude,
                          label: 'Selected Map Point',
                        ),
                      );
                    },
                  ),
                  if (!_styleLoaded && _mapError == null)
                    Container(
                      color: AppColors.ivory.withValues(alpha: 0.85),
                      child: const GlLoadingIndicator(
                        label: 'Loading OpenFreeMap vector tiles...',
                      ),
                    ),
                  if (_mapError != null)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(AppTokens.spaceLg),
                        child: GlErrorState(
                          title: 'Map Rendering Error',
                          message: _mapError!,
                          onRetry: _syncMarkers,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const _MapLegendFooter(),
        ],
      ),
    );
  }
}

class _MapLegendFooter extends StatelessWidget {
  const _MapLegendFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppTokens.radiusMd - 1.5),
        ),
        border: Border(
          top: BorderSide(
            color: AppColors.charcoal,
            width: AppTokens.borderThin,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: [
              for (final kind in MapMarkerKind.values)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: kind.color,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.charcoal),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      kind.label,
                      style: AppTypography.body(color: AppColors.charcoalMuted)
                          .copyWith(fontSize: 12),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Click any marker to inspect details, or click the map to pick coordinates. ${MapConfig.attributionText}',
            style: AppTypography.body(color: AppColors.charcoalSoft)
                .copyWith(fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}

class _SchematicMapFallback extends StatelessWidget {
  final List<MapExplorerItem> items;
  final MapExplorerItem? selectedItem;
  final ValueChanged<MapExplorerItem> onSelectItem;
  final GeoPoint? pickedLocation;
  final ValueChanged<GeoPoint>? onMapPicked;

  const _SchematicMapFallback({
    required this.items,
    required this.selectedItem,
    required this.onSelectItem,
    this.pickedLocation,
    this.onMapPicked,
  });

  static const double _minLat = 9.5;
  static const double _maxLat = 24.5;
  static const double _minLng = 71.0;
  static const double _maxLng = 82.0;

  @override
  Widget build(BuildContext context) {
    return GlCard(
      key: const Key('map_fallback_canvas'),
      backgroundColor: AppColors.white,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 420,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final h = constraints.maxHeight;
                final placed = <Offset>[];
                final pinPositions = <Offset>[
                  for (final item in items) _resolvePinOffset(item, w, h, placed),
                ];

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (details) {
                    if (onMapPicked == null) return;
                    final normX = (details.localPosition.dx / w).clamp(0.0, 1.0);
                    final normY = (details.localPosition.dy / h).clamp(0.0, 1.0);
                    final lat = _maxLat - normY * (_maxLat - _minLat);
                    final lng = _minLng + normX * (_maxLng - _minLng);
                    onMapPicked!(
                      GeoPoint(
                        latitude: lat,
                        longitude: lng,
                        label: 'Selected Map Point',
                      ),
                    );
                  },
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size(w, h),
                        painter: _GridBackdropPainter(),
                      ),
                      if (items.isEmpty)
                        Center(
                          child: Text(
                            'No markers match current filters.',
                            style: AppTypography.body(
                              color: AppColors.charcoalMuted,
                            ),
                          ),
                        )
                      else
                        for (int i = 0; i < items.length; i++)
                          _buildPin(items[i], pinPositions[i]),
                    ],
                  ),
                );
              },
            ),
          ),
          const _MapLegendFooter(),
        ],
      ),
    );
  }

  Offset _resolvePinOffset(
    MapExplorerItem item,
    double w,
    double h,
    List<Offset> placed,
  ) {
    final normX = ((item.longitude - _minLng) / (_maxLng - _minLng))
        .clamp(0.06, 0.90);
    final normY = (1.0 - ((item.latitude - _minLat) / (_maxLat - _minLat)))
        .clamp(0.08, 0.86);

    final baseLeft = (normX * (w - 56)).clamp(8.0, w - 48.0);
    final baseTop = (normY * (h - 56)).clamp(8.0, h - 48.0);

    bool overlaps(Offset candidate) {
      for (final other in placed) {
        if ((candidate.dx - other.dx).abs() < 32 &&
            (candidate.dy - other.dy).abs() < 32) {
          return true;
        }
      }
      return false;
    }

    Offset chosen = Offset(baseLeft, baseTop);
    if (overlaps(chosen)) {
      for (int ring = 1; ring <= 6; ring++) {
        var found = false;
        for (int dx = -ring; dx <= ring && !found; dx++) {
          for (int dy = -ring; dy <= ring && !found; dy++) {
            if (dx.abs() != ring && dy.abs() != ring) continue;
            final candidate = Offset(
              (baseLeft + dx * 34.0).clamp(8.0, w - 48.0),
              (baseTop + dy * 34.0).clamp(8.0, h - 48.0),
            );
            if (!overlaps(candidate)) {
              chosen = candidate;
              found = true;
            }
          }
        }
        if (found) break;
      }
    }

    placed.add(chosen);
    return chosen;
  }

  Widget _buildPin(MapExplorerItem item, Offset pos) {
    final isSelected = selectedItem?.id == item.id;
    final isDarkBg = item.kind.color == AppColors.charcoal ||
        item.kind.color == AppColors.vermilion ||
        item.kind.color == AppColors.rose ||
        item.kind.color == AppColors.charcoalMuted;
    final iconColor = isDarkBg ? AppColors.white : AppColors.charcoal;

    return Positioned(
      left: pos.dx,
      top: pos.dy,
      child: Tooltip(
        message: '${item.title} (${item.city})',
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            key: Key('map_marker_${item.id}'),
            onTap: () => onSelectItem(item),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              padding: EdgeInsets.all(isSelected ? 8 : 6),
              decoration: BoxDecoration(
                color: item.kind.color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.vermilion : AppColors.charcoal,
                  width: isSelected ? 3.0 : 1.5,
                ),
              ),
              child: Icon(
                item.kind.icon,
                size: isSelected ? 18 : 15,
                color: iconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GridBackdropPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.borderSubtle
      ..strokeWidth = 1;
    const step = 36.0;
    for (double x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
