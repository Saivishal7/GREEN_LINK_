/// Structured location output returned by [GlLocationPicker] and
/// [PhotonGeocodingProvider].
class SelectedLocationResult {
  final String address;
  final String city;
  final String state;
  final String? pinCode;
  final double latitude;
  final double longitude;

  const SelectedLocationResult({
    required this.address,
    required this.city,
    required this.state,
    this.pinCode,
    required this.latitude,
    required this.longitude,
  });

  String get formattedSummary {
    final parts = <String>[
      if (address.trim().isNotEmpty) address.trim(),
      if (city.trim().isNotEmpty) city.trim(),
      if (state.trim().isNotEmpty) state.trim(),
      if (pinCode != null && pinCode!.trim().isNotEmpty) pinCode!.trim(),
    ];
    return parts.join(', ');
  }

  SelectedLocationResult copyWith({
    String? address,
    String? city,
    String? state,
    String? pinCode,
    double? latitude,
    double? longitude,
  }) {
    return SelectedLocationResult(
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

