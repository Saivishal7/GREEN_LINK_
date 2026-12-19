import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';

/// Reusable coordinate pair for Map Explorer, organisation facilities, and
/// material reporting.
class GeoPoint {
  final double latitude;
  final double longitude;
  final String? label;

  const GeoPoint({
    required this.latitude,
    required this.longitude,
    this.label,
  });

  String get formatted =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';
}

/// Reusable Haversine & browser/device geolocation utilities.
abstract final class LocationUtils {
  static const double _earthRadiusKm = 6371.0;

  /// Straight-line (great-circle) distance in kilometres between two points.
  static double haversineDistanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degToRad(lat1)) *
            math.cos(_degToRad(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return _earthRadiusKm * c;
  }

  static double _degToRad(double deg) => deg * (math.pi / 180.0);

  /// Formats distance concisely for UI badges and cards.
  static String formatDistanceKm(double km) {
    if (km < 1) {
      return '${(km * 1000).round()} m';
    }
    if (km < 10) {
      return '${km.toStringAsFixed(1)} km';
    }
    return '${km.round()} km';
  }
}

/// Result of a geolocation request with clear permission/error feedback.
class GeolocationResult {
  final GeoPoint? point;
  final String? errorMessage;

  const GeolocationResult.success(GeoPoint this.point) : errorMessage = null;
  const GeolocationResult.failure(String this.errorMessage) : point = null;

  bool get isSuccess => point != null;
}

/// Handles browser and device geolocation with explicit permission checks.
abstract final class GeolocationService {
  static Future<GeolocationResult> getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const GeolocationResult.failure(
          'Location services are disabled. Enable browser/device location access to measure distances.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return const GeolocationResult.failure(
            'Location permission was denied. Allow location access in your browser to center on your position.',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const GeolocationResult.failure(
          'Location permission is permanently denied in browser/device settings.',
        );
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
      return GeolocationResult.success(
        GeoPoint(
          latitude: pos.latitude,
          longitude: pos.longitude,
          label: 'Your Location',
        ),
      );
    } catch (e) {
      return GeolocationResult.failure(
        'Unable to read current location: $e',
      );
    }
  }
}

/// Future integration point for geocoding / address autocomplete (e.g. Nominatim
/// or Photon). Intentionally unimplemented until live geocoding is configured.
abstract interface class AddressAutocompleteProvider {
  Future<List<GeoPoint>> searchAddress(String query);
}

