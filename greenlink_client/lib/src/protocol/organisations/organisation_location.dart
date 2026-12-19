/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:greenlink_client/src/protocol/protocol.dart' as _ir39eu91;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../organisations/organisation.dart' as _ixs37ll0;
import '../shared/models/location_type.dart' as _i7o1aky2;

abstract class OrganisationLocation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganisationLocation._({
    this.id,
    required this.organisationId,
    this.organisation,
    required this.label,
    required this.locationType,
    required this.addressLine1,
    this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    this.latitude,
    this.longitude,
    this.serviceRadiusKm,
    bool? isPrimary,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isPrimary = isPrimary ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory OrganisationLocation({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required String label,
    required _i7o1aky2.LocationType locationType,
    required String addressLine1,
    String? addressLine2,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    bool? isPrimary,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _OrganisationLocationImpl;

  factory OrganisationLocation.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganisationLocation(
      id: jsonSerialization['id'] as int?,
      organisationId: jsonSerialization['organisationId'] as int,
      organisation: jsonSerialization['organisation'] == null
          ? null
          : _ir39eu91.Protocol().deserialize<_ixs37ll0.Organisation>(
              jsonSerialization['organisation'],
            ),
      label: jsonSerialization['label'] as String,
      locationType: _i7o1aky2.LocationType.fromJson(
        (jsonSerialization['locationType'] as String),
      ),
      addressLine1: jsonSerialization['addressLine1'] as String,
      addressLine2: jsonSerialization['addressLine2'] as String?,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      postalCode: jsonSerialization['postalCode'] as String,
      country: jsonSerialization['country'] as String,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      serviceRadiusKm: (jsonSerialization['serviceRadiusKm'] as num?)
          ?.toDouble(),
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int organisationId;

  _ixs37ll0.Organisation? organisation;

  String label;

  _i7o1aky2.LocationType locationType;

  String addressLine1;

  String? addressLine2;

  String city;

  String state;

  String postalCode;

  String country;

  double? latitude;

  double? longitude;

  double? serviceRadiusKm;

  bool isPrimary;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [OrganisationLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganisationLocation copyWith({
    int? id,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationLocation$organisation(),
    String? label,
    _i7o1aky2.LocationType? locationType,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    bool? isPrimary,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganisationLocation',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null) 'organisation': organisation?.toJson(),
      'label': label,
      'locationType': locationType.toJson(),
      'addressLine1': addressLine1,
      if (addressLine2 != null) 'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (serviceRadiusKm != null) 'serviceRadiusKm': serviceRadiusKm,
      'isPrimary': isPrimary,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganisationLocation',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null)
        'organisation': organisation?.toJsonForProtocol(),
      'label': label,
      'locationType': locationType.toJson(),
      'addressLine1': addressLine1,
      if (addressLine2 != null) 'addressLine2': addressLine2,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (serviceRadiusKm != null) 'serviceRadiusKm': serviceRadiusKm,
      'isPrimary': isPrimary,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationLocation$organisation extends _isc.UndefinedSentinel
    implements _ixs37ll0.Organisation {
  const _UndefinedOrganisationLocation$organisation();
}

class _OrganisationLocationImpl extends OrganisationLocation {
  _OrganisationLocationImpl({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required String label,
    required _i7o1aky2.LocationType locationType,
    required String addressLine1,
    String? addressLine2,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    double? latitude,
    double? longitude,
    double? serviceRadiusKm,
    bool? isPrimary,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         organisationId: organisationId,
         organisation: organisation,
         label: label,
         locationType: locationType,
         addressLine1: addressLine1,
         addressLine2: addressLine2,
         city: city,
         state: state,
         postalCode: postalCode,
         country: country,
         latitude: latitude,
         longitude: longitude,
         serviceRadiusKm: serviceRadiusKm,
         isPrimary: isPrimary,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OrganisationLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganisationLocation copyWith({
    Object? id = _Undefined,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationLocation$organisation(),
    String? label,
    _i7o1aky2.LocationType? locationType,
    String? addressLine1,
    Object? addressLine2 = _Undefined,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    Object? serviceRadiusKm = _Undefined,
    bool? isPrimary,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrganisationLocation(
      id: id is int? ? id : this.id,
      organisationId: organisationId ?? this.organisationId,
      organisation: organisation is _isc.UndefinedSentinel
          ? this.organisation?.copyWith()
          : organisation,
      label: label ?? this.label,
      locationType: locationType ?? this.locationType,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 is String? ? addressLine2 : this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      serviceRadiusKm: serviceRadiusKm is double?
          ? serviceRadiusKm
          : this.serviceRadiusKm,
      isPrimary: isPrimary ?? this.isPrimary,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
