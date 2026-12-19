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
import '../shared/models/organisation_role.dart' as _ijh9mejj;

abstract class OrganisationMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganisationMember._({
    this.id,
    required this.organisationId,
    this.organisation,
    required this.userProfileId,
    _ijh9mejj.OrganisationRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) : role = role ?? _ijh9mejj.OrganisationRole.member,
       isActive = isActive ?? true,
       joinedAt = joinedAt ?? DateTime.now();

  factory OrganisationMember({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required int userProfileId,
    _ijh9mejj.OrganisationRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) = _OrganisationMemberImpl;

  factory OrganisationMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrganisationMember(
      id: jsonSerialization['id'] as int?,
      organisationId: jsonSerialization['organisationId'] as int,
      organisation: jsonSerialization['organisation'] == null
          ? null
          : _ir39eu91.Protocol().deserialize<_ixs37ll0.Organisation>(
              jsonSerialization['organisation'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      role: jsonSerialization['role'] == null
          ? null
          : _ijh9mejj.OrganisationRole.fromJson(
              (jsonSerialization['role'] as String),
            ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int organisationId;

  _ixs37ll0.Organisation? organisation;

  int userProfileId;

  _ijh9mejj.OrganisationRole role;

  bool isActive;

  DateTime joinedAt;

  /// Returns a shallow copy of this [OrganisationMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganisationMember copyWith({
    int? id,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationMember$organisation(),
    int? userProfileId,
    _ijh9mejj.OrganisationRole? role,
    bool? isActive,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganisationMember',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null) 'organisation': organisation?.toJson(),
      'userProfileId': userProfileId,
      'role': role.toJson(),
      'isActive': isActive,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganisationMember',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null)
        'organisation': organisation?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      'role': role.toJson(),
      'isActive': isActive,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationMember$organisation extends _isc.UndefinedSentinel
    implements _ixs37ll0.Organisation {
  const _UndefinedOrganisationMember$organisation();
}

class _OrganisationMemberImpl extends OrganisationMember {
  _OrganisationMemberImpl({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required int userProfileId,
    _ijh9mejj.OrganisationRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         organisationId: organisationId,
         organisation: organisation,
         userProfileId: userProfileId,
         role: role,
         isActive: isActive,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [OrganisationMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganisationMember copyWith({
    Object? id = _Undefined,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationMember$organisation(),
    int? userProfileId,
    _ijh9mejj.OrganisationRole? role,
    bool? isActive,
    DateTime? joinedAt,
  }) {
    return OrganisationMember(
      id: id is int? ? id : this.id,
      organisationId: organisationId ?? this.organisationId,
      organisation: organisation is _isc.UndefinedSentinel
          ? this.organisation?.copyWith()
          : organisation,
      userProfileId: userProfileId ?? this.userProfileId,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
