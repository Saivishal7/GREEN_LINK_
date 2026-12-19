/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:greenlink_server/src/generated/protocol.dart' as _iocj45jp;
import 'package:serverpod/serverpod.dart' as _is;
import '../organisations/organisation_capability.dart' as _iey88mq0;
import '../organisations/organisation_location.dart' as _inec91fi;
import '../organisations/organisation_material.dart' as _io14lw9l;
import '../organisations/organisation_member.dart' as _it0clac8;
import '../shared/models/organisation_type.dart' as _iwfb0s00;
import '../shared/models/verification_status.dart' as _istbunkc;

abstract class Organisation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      verifiedById: jsonSerialization['verifiedById'] as int?,
      createdById: jsonSerialization['createdById'] as int,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      members: jsonSerialization['members'] == null
          ? null
          : _iocj45jp.Protocol()
                .deserialize<List<_it0clac8.OrganisationMember>>(
                  jsonSerialization['members'],
                ),
      capabilities: jsonSerialization['capabilities'] == null
          ? null
          : _iocj45jp.Protocol()
                .deserialize<List<_iey88mq0.OrganisationCapability>>(
                  jsonSerialization['capabilities'],
                ),
      materials: jsonSerialization['materials'] == null
          ? null
          : _iocj45jp.Protocol()
                .deserialize<List<_io14lw9l.OrganisationMaterial>>(
                  jsonSerialization['materials'],
                ),
      locations: jsonSerialization['locations'] == null
          ? null
          : _iocj45jp.Protocol()
                .deserialize<List<_inec91fi.OrganisationLocation>>(
                  jsonSerialization['locations'],
                ),
    );
  }

  static final t = OrganisationTable();

  static const db = OrganisationRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Organisation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    int? verifiedById,
    int? createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_it0clac8.OrganisationMember>? members =
        const _is.$UndefinedList<_it0clac8.OrganisationMember>(),
    List<_iey88mq0.OrganisationCapability>? capabilities =
        const _is.$UndefinedList<_iey88mq0.OrganisationCapability>(),
    List<_io14lw9l.OrganisationMaterial>? materials =
        const _is.$UndefinedList<_io14lw9l.OrganisationMaterial>(),
    List<_inec91fi.OrganisationLocation>? locations =
        const _is.$UndefinedList<_inec91fi.OrganisationLocation>(),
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

  static OrganisationInclude include({
    _it0clac8.OrganisationMemberIncludeList? members,
    _iey88mq0.OrganisationCapabilityIncludeList? capabilities,
    _io14lw9l.OrganisationMaterialIncludeList? materials,
    _inec91fi.OrganisationLocationIncludeList? locations,
  }) {
    return OrganisationInclude._(
      members: members,
      capabilities: capabilities,
      materials: materials,
      locations: locations,
    );
  }

  static OrganisationIncludeList includeList({
    _is.WhereExpressionBuilder<OrganisationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    OrganisationInclude? include,
  }) {
    return OrganisationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    Object? verifiedById = _Undefined,
    int? createdById,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_it0clac8.OrganisationMember>? members =
        const _is.$UndefinedList<_it0clac8.OrganisationMember>(),
    List<_iey88mq0.OrganisationCapability>? capabilities =
        const _is.$UndefinedList<_iey88mq0.OrganisationCapability>(),
    List<_io14lw9l.OrganisationMaterial>? materials =
        const _is.$UndefinedList<_io14lw9l.OrganisationMaterial>(),
    List<_inec91fi.OrganisationLocation>? locations =
        const _is.$UndefinedList<_inec91fi.OrganisationLocation>(),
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
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      verifiedById: verifiedById is int? ? verifiedById : this.verifiedById,
      createdById: createdById ?? this.createdById,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      members: members is _is.UndefinedSentinel
          ? this.members?.map((e0) => e0.copyWith()).toList()
          : members,
      capabilities: capabilities is _is.UndefinedSentinel
          ? this.capabilities?.map((e0) => e0.copyWith()).toList()
          : capabilities,
      materials: materials is _is.UndefinedSentinel
          ? this.materials?.map((e0) => e0.copyWith()).toList()
          : materials,
      locations: locations is _is.UndefinedSentinel
          ? this.locations?.map((e0) => e0.copyWith()).toList()
          : locations,
    );
  }
}

class OrganisationUpdateTable extends _is.UpdateTable<OrganisationTable> {
  OrganisationUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<_iwfb0s00.OrganisationType, _iwfb0s00.OrganisationType>
  organisationType(_iwfb0s00.OrganisationType value) => _is.ColumnValue(
    table.organisationType,
    value,
  );

  _is.ColumnValue<String, String> registrationNumber(String? value) =>
      _is.ColumnValue(
        table.registrationNumber,
        value,
      );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> contactEmail(String value) => _is.ColumnValue(
    table.contactEmail,
    value,
  );

  _is.ColumnValue<String, String> contactPhone(String? value) =>
      _is.ColumnValue(
        table.contactPhone,
        value,
      );

  _is.ColumnValue<String, String> website(String? value) => _is.ColumnValue(
    table.website,
    value,
  );

  _is.ColumnValue<_istbunkc.VerificationStatus, _istbunkc.VerificationStatus>
  verificationStatus(_istbunkc.VerificationStatus value) => _is.ColumnValue(
    table.verificationStatus,
    value,
  );

  _is.ColumnValue<String, String> verificationNotes(String? value) =>
      _is.ColumnValue(
        table.verificationNotes,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<int, int> verifiedById(int? value) => _is.ColumnValue(
    table.verifiedById,
    value,
  );

  _is.ColumnValue<int, int> createdById(int value) => _is.ColumnValue(
    table.createdById,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class OrganisationTable extends _is.Table<int?> {
  OrganisationTable({super.tableRelation}) : super(tableName: 'organisation') {
    updateTable = OrganisationUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    organisationType = _is.ColumnEnum(
      'organisationType',
      this,
      _is.EnumSerialization.byName,
    );
    registrationNumber = _is.ColumnString(
      'registrationNumber',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    contactEmail = _is.ColumnString(
      'contactEmail',
      this,
    );
    contactPhone = _is.ColumnString(
      'contactPhone',
      this,
    );
    website = _is.ColumnString(
      'website',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    verificationNotes = _is.ColumnString(
      'verificationNotes',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    verifiedById = _is.ColumnInt(
      'verifiedById',
      this,
    );
    createdById = _is.ColumnInt(
      'createdById',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final OrganisationUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnEnum<_iwfb0s00.OrganisationType> organisationType;

  late final _is.ColumnString registrationNumber;

  late final _is.ColumnString description;

  late final _is.ColumnString contactEmail;

  late final _is.ColumnString contactPhone;

  late final _is.ColumnString website;

  late final _is.ColumnEnum<_istbunkc.VerificationStatus> verificationStatus;

  late final _is.ColumnString verificationNotes;

  late final _is.ColumnDateTime verifiedAt;

  late final _is.ColumnInt verifiedById;

  late final _is.ColumnInt createdById;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _it0clac8.OrganisationMemberTable? ___members;

  _is.ManyRelation<_it0clac8.OrganisationMemberTable>? _members;

  _iey88mq0.OrganisationCapabilityTable? ___capabilities;

  _is.ManyRelation<_iey88mq0.OrganisationCapabilityTable>? _capabilities;

  _io14lw9l.OrganisationMaterialTable? ___materials;

  _is.ManyRelation<_io14lw9l.OrganisationMaterialTable>? _materials;

  _inec91fi.OrganisationLocationTable? ___locations;

  _is.ManyRelation<_inec91fi.OrganisationLocationTable>? _locations;

  _it0clac8.OrganisationMemberTable get __members {
    if (___members != null) return ___members!;
    ___members = _is.createRelationTable(
      relationFieldName: '__members',
      field: Organisation.t.id,
      foreignField: _it0clac8.OrganisationMember.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _it0clac8.OrganisationMemberTable(
        tableRelation: foreignTableRelation,
      ),
    );
    return ___members!;
  }

  _iey88mq0.OrganisationCapabilityTable get __capabilities {
    if (___capabilities != null) return ___capabilities!;
    ___capabilities = _is.createRelationTable(
      relationFieldName: '__capabilities',
      field: Organisation.t.id,
      foreignField: _iey88mq0.OrganisationCapability.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iey88mq0.OrganisationCapabilityTable(
            tableRelation: foreignTableRelation,
          ),
    );
    return ___capabilities!;
  }

  _io14lw9l.OrganisationMaterialTable get __materials {
    if (___materials != null) return ___materials!;
    ___materials = _is.createRelationTable(
      relationFieldName: '__materials',
      field: Organisation.t.id,
      foreignField: _io14lw9l.OrganisationMaterial.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _io14lw9l.OrganisationMaterialTable(
            tableRelation: foreignTableRelation,
          ),
    );
    return ___materials!;
  }

  _inec91fi.OrganisationLocationTable get __locations {
    if (___locations != null) return ___locations!;
    ___locations = _is.createRelationTable(
      relationFieldName: '__locations',
      field: Organisation.t.id,
      foreignField: _inec91fi.OrganisationLocation.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _inec91fi.OrganisationLocationTable(
            tableRelation: foreignTableRelation,
          ),
    );
    return ___locations!;
  }

  _is.ManyRelation<_it0clac8.OrganisationMemberTable> get members {
    if (_members != null) return _members!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'members',
      field: Organisation.t.id,
      foreignField: _it0clac8.OrganisationMember.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _it0clac8.OrganisationMemberTable(
        tableRelation: foreignTableRelation,
      ),
    );
    _members = _is.ManyRelation<_it0clac8.OrganisationMemberTable>(
      tableWithRelations: relationTable,
      table: _it0clac8.OrganisationMemberTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _members!;
  }

  _is.ManyRelation<_iey88mq0.OrganisationCapabilityTable> get capabilities {
    if (_capabilities != null) return _capabilities!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'capabilities',
      field: Organisation.t.id,
      foreignField: _iey88mq0.OrganisationCapability.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iey88mq0.OrganisationCapabilityTable(
            tableRelation: foreignTableRelation,
          ),
    );
    _capabilities = _is.ManyRelation<_iey88mq0.OrganisationCapabilityTable>(
      tableWithRelations: relationTable,
      table: _iey88mq0.OrganisationCapabilityTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _capabilities!;
  }

  _is.ManyRelation<_io14lw9l.OrganisationMaterialTable> get materials {
    if (_materials != null) return _materials!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'materials',
      field: Organisation.t.id,
      foreignField: _io14lw9l.OrganisationMaterial.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _io14lw9l.OrganisationMaterialTable(
            tableRelation: foreignTableRelation,
          ),
    );
    _materials = _is.ManyRelation<_io14lw9l.OrganisationMaterialTable>(
      tableWithRelations: relationTable,
      table: _io14lw9l.OrganisationMaterialTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _materials!;
  }

  _is.ManyRelation<_inec91fi.OrganisationLocationTable> get locations {
    if (_locations != null) return _locations!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'locations',
      field: Organisation.t.id,
      foreignField: _inec91fi.OrganisationLocation.t.organisationId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _inec91fi.OrganisationLocationTable(
            tableRelation: foreignTableRelation,
          ),
    );
    _locations = _is.ManyRelation<_inec91fi.OrganisationLocationTable>(
      tableWithRelations: relationTable,
      table: _inec91fi.OrganisationLocationTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _locations!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    name,
    organisationType,
    registrationNumber,
    description,
    contactEmail,
    contactPhone,
    website,
    verificationStatus,
    verificationNotes,
    verifiedAt,
    verifiedById,
    createdById,
    isActive,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'members') {
      return __members;
    }
    if (relationField == 'capabilities') {
      return __capabilities;
    }
    if (relationField == 'materials') {
      return __materials;
    }
    if (relationField == 'locations') {
      return __locations;
    }
    return null;
  }
}

class OrganisationInclude extends _is.IncludeObject {
  OrganisationInclude._({
    _it0clac8.OrganisationMemberIncludeList? members,
    _iey88mq0.OrganisationCapabilityIncludeList? capabilities,
    _io14lw9l.OrganisationMaterialIncludeList? materials,
    _inec91fi.OrganisationLocationIncludeList? locations,
  }) {
    _members = members;
    _capabilities = capabilities;
    _materials = materials;
    _locations = locations;
  }

  _it0clac8.OrganisationMemberIncludeList? _members;

  _iey88mq0.OrganisationCapabilityIncludeList? _capabilities;

  _io14lw9l.OrganisationMaterialIncludeList? _materials;

  _inec91fi.OrganisationLocationIncludeList? _locations;

  @override
  Map<String, _is.Include?> get includes => {
    'members': _members,
    'capabilities': _capabilities,
    'materials': _materials,
    'locations': _locations,
  };

  @override
  _is.Table<int?> get table => Organisation.t;
}

class OrganisationIncludeList extends _is.IncludeList {
  OrganisationIncludeList._({
    _is.WhereExpressionBuilder<OrganisationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Organisation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Organisation.t;
}

class OrganisationRepository {
  const OrganisationRepository._();

  final attach = const OrganisationAttachRepository._();

  final attachRow = const OrganisationAttachRowRepository._();

  /// Returns a list of [Organisation]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Organisation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Organisation>(
      where: where?.call(Organisation.t),
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Organisation]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Organisation.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Organisation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    OrganisationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Organisation>(
      where: where?.call(Organisation.t),
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Organisation] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Organisation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Organisation>(
      where: where?.call(Organisation.t),
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Organisation] by its [id] or null if no such row exists.
  Future<Organisation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    OrganisationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Organisation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Organisation]s in the list and returns the inserted rows.
  ///
  /// The returned [Organisation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Organisation>> insert(
    _is.DatabaseSession session,
    List<Organisation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Organisation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Organisation] and returns the inserted row.
  ///
  /// The returned [Organisation] will have its `id` field set.
  Future<Organisation> insertRow(
    _is.DatabaseSession session,
    Organisation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Organisation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Organisation]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Organisation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Organisation>> upsert(
    _is.DatabaseSession session,
    List<Organisation> rows, {
    required _is.ColumnSelections<OrganisationTable> conflictColumns,
    _is.ColumnSelections<OrganisationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Organisation>(
      rows,
      conflictColumns: conflictColumns(Organisation.t),
      updateColumns: updateColumns?.call(Organisation.t),
      updateWhere: updateWhere?.call(Organisation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Organisation] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Organisation] will have its `id` field set.
  Future<Organisation?> upsertRow(
    _is.DatabaseSession session,
    Organisation row, {
    required _is.ColumnSelections<OrganisationTable> conflictColumns,
    _is.ColumnSelections<OrganisationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Organisation>(
      row,
      conflictColumns: conflictColumns(Organisation.t),
      updateColumns: updateColumns?.call(Organisation.t),
      updateWhere: updateWhere?.call(Organisation.t),
      transaction: transaction,
    );
  }

  /// Updates all [Organisation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Organisation>> update(
    _is.DatabaseSession session,
    List<Organisation> rows, {
    _is.ColumnSelections<OrganisationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Organisation>(
      rows,
      columns: columns?.call(Organisation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Organisation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Organisation> updateRow(
    _is.DatabaseSession session,
    Organisation row, {
    _is.ColumnSelections<OrganisationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Organisation>(
      row,
      columns: columns?.call(Organisation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Organisation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Organisation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrganisationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Organisation>(
      id,
      columnValues: columnValues(Organisation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Organisation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Organisation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganisationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OrganisationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Organisation>(
      columnValues: columnValues(Organisation.t.updateTable),
      where: where(Organisation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Organisation]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Organisation>> delete(
    _is.DatabaseSession session,
    List<Organisation> rows, {
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Organisation>(
      rows,
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Organisation].
  Future<Organisation> deleteRow(
    _is.DatabaseSession session,
    Organisation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Organisation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Organisation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationTable> where,
    _is.OrderByBuilder<OrganisationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Organisation>(
      where: where(Organisation.t),
      orderBy: orderBy?.call(Organisation.t),
      orderByList: orderByList?.call(Organisation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Organisation>(
      where: where?.call(Organisation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Organisation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Organisation>(
      where: where(Organisation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrganisationAttachRepository {
  const OrganisationAttachRepository._();

  /// Creates a relation between this [Organisation] and the given [OrganisationMember]s
  /// by setting each [OrganisationMember]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> members(
    _is.DatabaseSession session,
    Organisation organisation,
    List<_it0clac8.OrganisationMember> organisationMember, {
    _is.Transaction? transaction,
  }) async {
    if (organisationMember.any((e) => e.id == null)) {
      throw ArgumentError.notNull('organisationMember.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationMember = organisationMember
        .map((e) => e.copyWith(organisationId: organisation.id))
        .toList();
    await session.db.update<_it0clac8.OrganisationMember>(
      $organisationMember,
      columns: [_it0clac8.OrganisationMember.t.organisationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Organisation] and the given [OrganisationCapability]s
  /// by setting each [OrganisationCapability]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> capabilities(
    _is.DatabaseSession session,
    Organisation organisation,
    List<_iey88mq0.OrganisationCapability> organisationCapability, {
    _is.Transaction? transaction,
  }) async {
    if (organisationCapability.any((e) => e.id == null)) {
      throw ArgumentError.notNull('organisationCapability.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationCapability = organisationCapability
        .map((e) => e.copyWith(organisationId: organisation.id))
        .toList();
    await session.db.update<_iey88mq0.OrganisationCapability>(
      $organisationCapability,
      columns: [_iey88mq0.OrganisationCapability.t.organisationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Organisation] and the given [OrganisationMaterial]s
  /// by setting each [OrganisationMaterial]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> materials(
    _is.DatabaseSession session,
    Organisation organisation,
    List<_io14lw9l.OrganisationMaterial> organisationMaterial, {
    _is.Transaction? transaction,
  }) async {
    if (organisationMaterial.any((e) => e.id == null)) {
      throw ArgumentError.notNull('organisationMaterial.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationMaterial = organisationMaterial
        .map((e) => e.copyWith(organisationId: organisation.id))
        .toList();
    await session.db.update<_io14lw9l.OrganisationMaterial>(
      $organisationMaterial,
      columns: [_io14lw9l.OrganisationMaterial.t.organisationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Organisation] and the given [OrganisationLocation]s
  /// by setting each [OrganisationLocation]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> locations(
    _is.DatabaseSession session,
    Organisation organisation,
    List<_inec91fi.OrganisationLocation> organisationLocation, {
    _is.Transaction? transaction,
  }) async {
    if (organisationLocation.any((e) => e.id == null)) {
      throw ArgumentError.notNull('organisationLocation.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationLocation = organisationLocation
        .map((e) => e.copyWith(organisationId: organisation.id))
        .toList();
    await session.db.update<_inec91fi.OrganisationLocation>(
      $organisationLocation,
      columns: [_inec91fi.OrganisationLocation.t.organisationId],
      transaction: transaction,
    );
  }
}

class OrganisationAttachRowRepository {
  const OrganisationAttachRowRepository._();

  /// Creates a relation between this [Organisation] and the given [OrganisationMember]
  /// by setting the [OrganisationMember]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> members(
    _is.DatabaseSession session,
    Organisation organisation,
    _it0clac8.OrganisationMember organisationMember, {
    _is.Transaction? transaction,
  }) async {
    if (organisationMember.id == null) {
      throw ArgumentError.notNull('organisationMember.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationMember = organisationMember.copyWith(
      organisationId: organisation.id,
    );
    await session.db.updateRow<_it0clac8.OrganisationMember>(
      $organisationMember,
      columns: [_it0clac8.OrganisationMember.t.organisationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Organisation] and the given [OrganisationCapability]
  /// by setting the [OrganisationCapability]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> capabilities(
    _is.DatabaseSession session,
    Organisation organisation,
    _iey88mq0.OrganisationCapability organisationCapability, {
    _is.Transaction? transaction,
  }) async {
    if (organisationCapability.id == null) {
      throw ArgumentError.notNull('organisationCapability.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationCapability = organisationCapability.copyWith(
      organisationId: organisation.id,
    );
    await session.db.updateRow<_iey88mq0.OrganisationCapability>(
      $organisationCapability,
      columns: [_iey88mq0.OrganisationCapability.t.organisationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Organisation] and the given [OrganisationMaterial]
  /// by setting the [OrganisationMaterial]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> materials(
    _is.DatabaseSession session,
    Organisation organisation,
    _io14lw9l.OrganisationMaterial organisationMaterial, {
    _is.Transaction? transaction,
  }) async {
    if (organisationMaterial.id == null) {
      throw ArgumentError.notNull('organisationMaterial.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationMaterial = organisationMaterial.copyWith(
      organisationId: organisation.id,
    );
    await session.db.updateRow<_io14lw9l.OrganisationMaterial>(
      $organisationMaterial,
      columns: [_io14lw9l.OrganisationMaterial.t.organisationId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Organisation] and the given [OrganisationLocation]
  /// by setting the [OrganisationLocation]'s foreign key `organisationId` to refer to this [Organisation].
  Future<void> locations(
    _is.DatabaseSession session,
    Organisation organisation,
    _inec91fi.OrganisationLocation organisationLocation, {
    _is.Transaction? transaction,
  }) async {
    if (organisationLocation.id == null) {
      throw ArgumentError.notNull('organisationLocation.id');
    }
    if (organisation.id == null) {
      throw ArgumentError.notNull('organisation.id');
    }

    var $organisationLocation = organisationLocation.copyWith(
      organisationId: organisation.id,
    );
    await session.db.updateRow<_inec91fi.OrganisationLocation>(
      $organisationLocation,
      columns: [_inec91fi.OrganisationLocation.t.organisationId],
      transaction: transaction,
    );
  }
}
