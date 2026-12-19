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
import '../shared/models/material_category.dart' as _inrhvouo;

abstract class OrganisationMaterial
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganisationMaterial._({
    this.id,
    required this.organisationId,
    this.organisation,
    required this.materialCategory,
    bool? isActive,
    this.notes,
    DateTime? createdAt,
  }) : isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory OrganisationMaterial({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required _inrhvouo.MaterialCategory materialCategory,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  }) = _OrganisationMaterialImpl;

  factory OrganisationMaterial.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganisationMaterial(
      id: jsonSerialization['id'] as int?,
      organisationId: jsonSerialization['organisationId'] as int,
      organisation: jsonSerialization['organisation'] == null
          ? null
          : _ir39eu91.Protocol().deserialize<_ixs37ll0.Organisation>(
              jsonSerialization['organisation'],
            ),
      materialCategory: _inrhvouo.MaterialCategory.fromJson(
        (jsonSerialization['materialCategory'] as String),
      ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int organisationId;

  _ixs37ll0.Organisation? organisation;

  _inrhvouo.MaterialCategory materialCategory;

  bool isActive;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [OrganisationMaterial]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganisationMaterial copyWith({
    int? id,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationMaterial$organisation(),
    _inrhvouo.MaterialCategory? materialCategory,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganisationMaterial',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null) 'organisation': organisation?.toJson(),
      'materialCategory': materialCategory.toJson(),
      'isActive': isActive,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganisationMaterial',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null)
        'organisation': organisation?.toJsonForProtocol(),
      'materialCategory': materialCategory.toJson(),
      'isActive': isActive,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationMaterial$organisation extends _isc.UndefinedSentinel
    implements _ixs37ll0.Organisation {
  const _UndefinedOrganisationMaterial$organisation();
}

class _OrganisationMaterialImpl extends OrganisationMaterial {
  _OrganisationMaterialImpl({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required _inrhvouo.MaterialCategory materialCategory,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         organisationId: organisationId,
         organisation: organisation,
         materialCategory: materialCategory,
         isActive: isActive,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OrganisationMaterial]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganisationMaterial copyWith({
    Object? id = _Undefined,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationMaterial$organisation(),
    _inrhvouo.MaterialCategory? materialCategory,
    bool? isActive,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return OrganisationMaterial(
      id: id is int? ? id : this.id,
      organisationId: organisationId ?? this.organisationId,
      organisation: organisation is _isc.UndefinedSentinel
          ? this.organisation?.copyWith()
          : organisation,
      materialCategory: materialCategory ?? this.materialCategory,
      isActive: isActive ?? this.isActive,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
