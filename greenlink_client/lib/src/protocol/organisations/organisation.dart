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
import '../organisations/organisation_capability.dart' as _iey88mq0;
import '../organisations/organisation_location.dart' as _inec91fi;
import '../organisations/organisation_material.dart' as _io14lw9l;
import '../organisations/organisation_member.dart' as _it0clac8;
import '../shared/models/organisation_type.dart' as _iwfb0s00;
import '../shared/models/verification_status.dart' as _istbunkc;

abstract class Organisation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Organisation._({
    this.id,
    required this.name,
    required this.organisationType,
    this.registrationNumber,
    this.description,
    required this.contactEmail,
    this.contactPhone,
    this.website,
    _istbunkc.VerificationStatus? verificationStatus,
    this.verificationNotes,
    this.verifiedAt,
    this.verifiedById,
    required this.createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.members,
    this.capabilities,
    this.materials,
    this.locations,
  }) : verificationStatus =
           verificationStatus ?? _istbunkc.VerificationStatus.pending,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Organisation({
    int? id,
    required String name,
    required _iwfb0s00.OrganisationType organisationType,
    String? registrationNumber,
    String? description,
    required String contactEmail,
    String? contactPhone,
    String? website,
    _istbunkc.VerificationStatus? verificationStatus,
    String? verificationNotes,
    DateTime? verifiedAt,
    int? verifiedById,
    required int createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_it0clac8.OrganisationMember>? members,
    List<_iey88mq0.OrganisationCapability>? capabilities,
    List<_io14lw9l.OrganisationMaterial>? materials,
    List<_inec91fi.OrganisationLocation>? locations,
  }) = _OrganisationImpl;

  factory Organisation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Organisation(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      organisationType: _iwfb0s00.OrganisationType.fromJson(
        (jsonSerialization['organisationType'] as String),
      ),
      registrationNumber: jsonSerialization['registrationNumber'] as String?,
      description: jsonSerialization['description'] as String?,
      contactEmail: jsonSerialization['contactEmail'] as String,
      contactPhone: jsonSerialization['contactPhone'] as String?,
      website: jsonSerialization['website'] as String?,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _istbunkc.VerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      verificationNotes: jsonSerialization['verificationNotes'] as String?,
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
      verifiedById: jsonSerialization['verifiedById'] as int?,
      createdById: jsonSerialization['createdById'] as int,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      members: jsonSerialization['members'] == null
          ? null
          : _ir39eu91.Protocol()
                .deserialize<List<_it0clac8.OrganisationMember>>(
                  jsonSerialization['members'],
                ),
      capabilities: jsonSerialization['capabilities'] == null
          ? null
          : _ir39eu91.Protocol()
                .deserialize<List<_iey88mq0.OrganisationCapability>>(
                  jsonSerialization['capabilities'],
                ),
      materials: jsonSerialization['materials'] == null
          ? null
          : _ir39eu91.Protocol()
                .deserialize<List<_io14lw9l.OrganisationMaterial>>(
                  jsonSerialization['materials'],
                ),
      locations: jsonSerialization['locations'] == null
          ? null
          : _ir39eu91.Protocol()
                .deserialize<List<_inec91fi.OrganisationLocation>>(
                  jsonSerialization['locations'],
                ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  _iwfb0s00.OrganisationType organisationType;

  String? registrationNumber;

  String? description;

  String contactEmail;

  String? contactPhone;

  String? website;

  _istbunkc.VerificationStatus verificationStatus;

  String? verificationNotes;

  DateTime? verifiedAt;

  int? verifiedById;

  int createdById;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  List<_it0clac8.OrganisationMember>? members;

  List<_iey88mq0.OrganisationCapability>? capabilities;

  List<_io14lw9l.OrganisationMaterial>? materials;

  List<_inec91fi.OrganisationLocation>? locations;

  /// Returns a shallow copy of this [Organisation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Organisation copyWith({
    int? id,
    String? name,
    _iwfb0s00.OrganisationType? organisationType,
    String? registrationNumber,
    String? description,
    String? contactEmail,
    String? contactPhone,
    String? website,
    _istbunkc.VerificationStatus? verificationStatus,
    String? verificationNotes,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    int? verifiedById,
    int? createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_it0clac8.OrganisationMember>? members =
        const _isc.$UndefinedList<_it0clac8.OrganisationMember>(),
    List<_iey88mq0.OrganisationCapability>? capabilities =
        const _isc.$UndefinedList<_iey88mq0.OrganisationCapability>(),
    List<_io14lw9l.OrganisationMaterial>? materials =
        const _isc.$UndefinedList<_io14lw9l.OrganisationMaterial>(),
    List<_inec91fi.OrganisationLocation>? locations =
        const _isc.$UndefinedList<_inec91fi.OrganisationLocation>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Organisation',
      if (id != null) 'id': id,
      'name': name,
      'organisationType': organisationType.toJson(),
      if (registrationNumber != null) 'registrationNumber': registrationNumber,
      if (description != null) 'description': description,
      'contactEmail': contactEmail,
      if (contactPhone != null) 'contactPhone': contactPhone,
      if (website != null) 'website': website,
      'verificationStatus': verificationStatus.toJson(),
      if (verificationNotes != null) 'verificationNotes': verificationNotes,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      if (verifiedById != null) 'verifiedById': verifiedById,
      'createdById': createdById,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (members != null)
        'members': members?.toJson(valueToJson: (v) => v.toJson()),
      if (capabilities != null)
        'capabilities': capabilities?.toJson(valueToJson: (v) => v.toJson()),
      if (materials != null)
        'materials': materials?.toJson(valueToJson: (v) => v.toJson()),
      if (locations != null)
        'locations': locations?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Organisation',
      if (id != null) 'id': id,
      'name': name,
      'organisationType': organisationType.toJson(),
      if (registrationNumber != null) 'registrationNumber': registrationNumber,
      if (description != null) 'description': description,
      'contactEmail': contactEmail,
      if (contactPhone != null) 'contactPhone': contactPhone,
      if (website != null) 'website': website,
      'verificationStatus': verificationStatus.toJson(),
      if (verificationNotes != null) 'verificationNotes': verificationNotes,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      if (verifiedById != null) 'verifiedById': verifiedById,
      'createdById': createdById,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (members != null)
        'members': members?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (capabilities != null)
        'capabilities': capabilities?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (materials != null)
        'materials': materials?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (locations != null)
        'locations': locations?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrganisationImpl extends Organisation {
  _OrganisationImpl({
    int? id,
    required String name,
    required _iwfb0s00.OrganisationType organisationType,
    String? registrationNumber,
    String? description,
    required String contactEmail,
    String? contactPhone,
    String? website,
    _istbunkc.VerificationStatus? verificationStatus,
    String? verificationNotes,
    DateTime? verifiedAt,
    int? verifiedById,
    required int createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_it0clac8.OrganisationMember>? members,
    List<_iey88mq0.OrganisationCapability>? capabilities,
    List<_io14lw9l.OrganisationMaterial>? materials,
    List<_inec91fi.OrganisationLocation>? locations,
  }) : super._(
         id: id,
         name: name,
         organisationType: organisationType,
         registrationNumber: registrationNumber,
         description: description,
         contactEmail: contactEmail,
         contactPhone: contactPhone,
         website: website,
         verificationStatus: verificationStatus,
         verificationNotes: verificationNotes,
         verifiedAt: verifiedAt,
         verifiedById: verifiedById,
         createdById: createdById,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
         members: members,
         capabilities: capabilities,
         materials: materials,
         locations: locations,
       );

  /// Returns a shallow copy of this [Organisation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Organisation copyWith({
    Object? id = _Undefined,
    String? name,
    _iwfb0s00.OrganisationType? organisationType,
    Object? registrationNumber = _Undefined,
    Object? description = _Undefined,
    String? contactEmail,
    Object? contactPhone = _Undefined,
    Object? website = _Undefined,
    _istbunkc.VerificationStatus? verificationStatus,
    Object? verificationNotes = _Undefined,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    Object? verifiedById = _Undefined,
    int? createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_it0clac8.OrganisationMember>? members =
        const _isc.$UndefinedList<_it0clac8.OrganisationMember>(),
    List<_iey88mq0.OrganisationCapability>? capabilities =
        const _isc.$UndefinedList<_iey88mq0.OrganisationCapability>(),
    List<_io14lw9l.OrganisationMaterial>? materials =
        const _isc.$UndefinedList<_io14lw9l.OrganisationMaterial>(),
    List<_inec91fi.OrganisationLocation>? locations =
        const _isc.$UndefinedList<_inec91fi.OrganisationLocation>(),
  }) {
    return Organisation(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      organisationType: organisationType ?? this.organisationType,
      registrationNumber: registrationNumber is String?
          ? registrationNumber
          : this.registrationNumber,
      description: description is String? ? description : this.description,
      contactEmail: contactEmail ?? this.contactEmail,
      contactPhone: contactPhone is String? ? contactPhone : this.contactPhone,
      website: website is String? ? website : this.website,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verificationNotes: verificationNotes is String?
          ? verificationNotes
          : this.verificationNotes,
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      verifiedById: verifiedById is int? ? verifiedById : this.verifiedById,
      createdById: createdById ?? this.createdById,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      members: members is _isc.UndefinedSentinel
          ? this.members?.map((e0) => e0.copyWith()).toList()
          : members,
      capabilities: capabilities is _isc.UndefinedSentinel
          ? this.capabilities?.map((e0) => e0.copyWith()).toList()
          : capabilities,
      materials: materials is _isc.UndefinedSentinel
          ? this.materials?.map((e0) => e0.copyWith()).toList()
          : materials,
      locations: locations is _isc.UndefinedSentinel
          ? this.locations?.map((e0) => e0.copyWith()).toList()
          : locations,
    );
  }
}
