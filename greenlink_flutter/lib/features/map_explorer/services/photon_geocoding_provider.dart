import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/selected_location_result.dart';
import 'location_utils.dart';

/// Exception thrown by geocoding providers for rate limits or network errors.
class GeocodingException implements Exception {
  final String message;
  final bool isRateLimited;

  const GeocodingException(this.message, {this.isRateLimited = false});

  @override
  String toString() => message;
}

/// Photon (Komoot) geocoding implementation of [AddressAutocompleteProvider].
///
/// Uses `https://photon.komoot.io/api` with zero API keys. Includes minimum
/// query length (3 chars), in-memory response caching, and explicit HTTP 429 /
/// network error handling.
class PhotonGeocodingProvider implements AddressAutocompleteProvider {
  static const String defaultEndpoint = 'https://photon.komoot.io/api';
  static const int minQueryLength = 3;
  static const int _maxCacheEntries = 40;

  final http.Client _httpClient;
  final String endpoint;
  final Map<String, List<SelectedLocationResult>> _cache = {};

  PhotonGeocodingProvider({
    http.Client? httpClient,
    this.endpoint = defaultEndpoint,
  }) : _httpClient = httpClient ?? http.Client();

  @override
  Future<List<GeoPoint>> searchAddress(String query) async {
    final suggestions = await searchSuggestions(query);
    return [
      for (final s in suggestions)
        GeoPoint(
          latitude: s.latitude,
          longitude: s.longitude,
          label: s.formattedSummary,
        ),
    ];
  }

  /// Searches Photon for structured address suggestions with in-memory caching.
  Future<List<SelectedLocationResult>> searchSuggestions(
    String query, {
    int limit = 6,
  }) async {
    final normalized = query.trim();
    if (normalized.length < minQueryLength) {
      return const [];
    }

    final cacheKey = '${normalized.toLowerCase()}::$limit';
    final cached = _cache[cacheKey];
    if (cached != null) {
      return cached;
    }

    final uri = Uri.parse(endpoint).replace(
      queryParameters: {
        'q': normalized,
        'limit': '$limit',
        'lang': 'en',
      },
    );

    try {
      final response =
          await _httpClient.get(uri).timeout(const Duration(seconds: 8));

      if (response.statusCode == 429) {
        throw const GeocodingException(
          'Address search is temporarily rate-limited. Please wait a moment or adjust the pin on the map.',
          isRateLimited: true,
        );
      }

      if (response.statusCode != 200) {
        throw GeocodingException(
          'Address search unavailable (HTTP ${response.statusCode}). You can still pick a location on the map.',
        );
      }

      final parsed = parsePhotonResponse(response.body);
      if (_cache.length >= _maxCacheEntries) {
        _cache.remove(_cache.keys.first);
      }
      _cache[cacheKey] = parsed;
      return parsed;
    } on GeocodingException {
      rethrow;
    } on TimeoutException {
      throw const GeocodingException(
        'Address search timed out. Check your connection or pick coordinates on the map.',
      );
    } catch (e) {
      throw GeocodingException(
        'Unable to search addresses right now ($e). You can still adjust the pin manually.',
      );
    }
  }

  /// Parses a Photon GeoJSON FeatureCollection response into structured results.
  static List<SelectedLocationResult> parsePhotonResponse(String body) {
    final decoded = jsonDecode(body);
    if (decoded is! Map<String, dynamic>) return const [];
    final features = decoded['features'];
    if (features is! List) return const [];

    final results = <SelectedLocationResult>[];
    for (final raw in features) {
      if (raw is! Map<String, dynamic>) continue;
      final geometry = raw['geometry'] as Map<String, dynamic>?;
      final coords = geometry?['coordinates'] as List?;
      if (coords == null || coords.length < 2) continue;

      final lon = (coords[0] as num?)?.toDouble();
      final lat = (coords[1] as num?)?.toDouble();
      if (lat == null || lon == null) continue;

      final props = (raw['properties'] as Map<String, dynamic>?) ?? const {};
      final name = (props['name'] as String?)?.trim() ?? '';
      final houseNumber = (props['housenumber'] as String?)?.trim() ?? '';
      final street = (props['street'] as String?)?.trim() ?? '';
      final locality = (props['locality'] as String?)?.trim() ?? '';
      final district = (props['district'] as String?)?.trim() ?? '';
      final city = (props['city'] as String?)?.trim() ??
          (props['town'] as String?)?.trim() ??
          (props['village'] as String?)?.trim() ??
          (props['county'] as String?)?.trim() ??
          '';
      final state = (props['state'] as String?)?.trim() ??
          (props['country'] as String?)?.trim() ??
          '';
      final postcode = (props['postcode'] as String?)?.trim();

      final streetLine = [
        if (houseNumber.isNotEmpty) houseNumber,
        if (street.isNotEmpty) street,
      ].join(' ');

      final addressParts = <String>[
        if (name.isNotEmpty && name != city) name,
        if (streetLine.isNotEmpty && streetLine != name) streetLine,
        if (district.isNotEmpty && district != city) district,
        if (locality.isNotEmpty && locality != city && locality != district)
          locality,
      ];

      final resolvedAddress = addressParts.isNotEmpty
          ? addressParts.join(', ')
          : (city.isNotEmpty ? city : 'Selected Location');

      results.add(
        SelectedLocationResult(
          address: resolvedAddress,
          city: city.isNotEmpty ? city : (district.isNotEmpty ? district : ''),
          state: state,
          pinCode: (postcode != null && postcode.isNotEmpty) ? postcode : null,
          latitude: lat,
          longitude: lon,
        ),
      );
    }
    return results;
  }
}

