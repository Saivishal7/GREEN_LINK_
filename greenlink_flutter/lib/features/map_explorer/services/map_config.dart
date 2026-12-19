/// Configuration for MapLibre Flutter + OpenFreeMap vector tiles.
///
/// Uses OpenFreeMap's public vector tile styles with zero API keys or tokens.
abstract final class MapConfig {
  /// Clean light OpenFreeMap style suited to GreenLink's Warm Ivory palette.
  static const String openFreeMapStyleUrl =
      'https://tiles.openfreemap.org/styles/positron';

  /// Alternative OpenFreeMap styles available without credentials.
  static const String openFreeMapLibertyUrl =
      'https://tiles.openfreemap.org/styles/liberty';

  /// Required attribution text for OpenFreeMap & OpenStreetMap contributors.
  static const String attributionText =
      '© OpenFreeMap • © OpenStreetMap contributors';

  /// Can be enabled in headless widget tests where native/web MapLibre
  /// platform views are unavailable.
  static bool useFallbackPreview = false;
}
