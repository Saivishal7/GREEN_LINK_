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
import '../organisations/organisation.dart' as _ixs37ll0;
import '../shared/models/location_type.dart' as _i7o1aky2;

abstract class OrganisationLocation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _iocj45jp.Protocol().deserialize<_ixs37ll0.Organisation>(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = OrganisationLocationTable();

  static const db = OrganisationLocationRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OrganisationLocation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static OrganisationLocationInclude include({
    _ixs37ll0.OrganisationInclude? organisation,
  }) {
    return OrganisationLocationInclude._(organisation: organisation);
  }

  static OrganisationLocationIncludeList includeList({
    _is.WhereExpressionBuilder<OrganisationLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    OrganisationLocationInclude? include,
  }) {
    return OrganisationLocationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationLocation$organisation extends _is.UndefinedSentinel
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
  @_is.useResult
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
      organisation: organisation is _is.UndefinedSentinel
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

class OrganisationLocationUpdateTable
    extends _is.UpdateTable<OrganisationLocationTable> {
  OrganisationLocationUpdateTable(super.table);

  _is.ColumnValue<int, int> organisationId(int value) => _is.ColumnValue(
    table.organisationId,
    value,
  );

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<_i7o1aky2.LocationType, _i7o1aky2.LocationType> locationType(
    _i7o1aky2.LocationType value,
  ) => _is.ColumnValue(
    table.locationType,
    value,
  );

  _is.ColumnValue<String, String> addressLine1(String value) => _is.ColumnValue(
    table.addressLine1,
    value,
  );

  _is.ColumnValue<String, String> addressLine2(String? value) =>
      _is.ColumnValue(
        table.addressLine2,
        value,
      );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<String, String> state(String value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<String, String> postalCode(String value) => _is.ColumnValue(
    table.postalCode,
    value,
  );

  _is.ColumnValue<String, String> country(String value) => _is.ColumnValue(
    table.country,
    value,
  );

  _is.ColumnValue<double, double> latitude(double? value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double? value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> serviceRadiusKm(double? value) =>
      _is.ColumnValue(
        table.serviceRadiusKm,
        value,
      );

  _is.ColumnValue<bool, bool> isPrimary(bool value) => _is.ColumnValue(
    table.isPrimary,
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

class OrganisationLocationTable extends _is.Table<int?> {
  OrganisationLocationTable({super.tableRelation})
    : super(tableName: 'organisation_location') {
    updateTable = OrganisationLocationUpdateTable(this);
    organisationId = _is.ColumnInt(
      'organisationId',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    locationType = _is.ColumnEnum(
      'locationType',
      this,
      _is.EnumSerialization.byName,
    );
    addressLine1 = _is.ColumnString(
      'addressLine1',
      this,
    );
    addressLine2 = _is.ColumnString(
      'addressLine2',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
    );
    state = _is.ColumnString(
      'state',
      this,
    );
    postalCode = _is.ColumnString(
      'postalCode',
      this,
    );
    country = _is.ColumnString(
      'country',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    serviceRadiusKm = _is.ColumnDouble(
      'serviceRadiusKm',
      this,
    );
    isPrimary = _is.ColumnBool(
      'isPrimary',
      this,
      hasDefault: true,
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

  late final OrganisationLocationUpdateTable updateTable;

  late final _is.ColumnInt organisationId;

  _ixs37ll0.OrganisationTable? _organisation;

  late final _is.ColumnString label;

  late final _is.ColumnEnum<_i7o1aky2.LocationType> locationType;

  late final _is.ColumnString addressLine1;

  late final _is.ColumnString addressLine2;

  late final _is.ColumnString city;

  late final _is.ColumnString state;

  late final _is.ColumnString postalCode;

  late final _is.ColumnString country;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble serviceRadiusKm;

  late final _is.ColumnBool isPrimary;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ixs37ll0.OrganisationTable get organisation {
    if (_organisation != null) return _organisation!;
    _organisation = _is.createRelationTable(
      relationFieldName: 'organisation',
      field: OrganisationLocation.t.organisationId,
      foreignField: _ixs37ll0.Organisation.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ixs37ll0.OrganisationTable(tableRelation: foreignTableRelation),
    );
    return _organisation!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    organisationId,
    label,
    locationType,
    addressLine1,
    addressLine2,
    city,
    state,
    postalCode,
    country,
    latitude,
    longitude,
    serviceRadiusKm,
    isPrimary,
    isActive,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'organisation') {
      return organisation;
    }
    return null;
  }
}

class OrganisationLocationInclude extends _is.IncludeObject {
  OrganisationLocationInclude._({_ixs37ll0.OrganisationInclude? organisation}) {
    _organisation = organisation;
  }

  _ixs37ll0.OrganisationInclude? _organisation;

  @override
  Map<String, _is.Include?> get includes => {'organisation': _organisation};

  @override
  _is.Table<int?> get table => OrganisationLocation.t;
}

class OrganisationLocationIncludeList extends _is.IncludeList {
  OrganisationLocationIncludeList._({
    _is.WhereExpressionBuilder<OrganisationLocationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganisationLocation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OrganisationLocation.t;
}

class OrganisationLocationRepository {
  const OrganisationLocationRepository._();

  final attachRow = const OrganisationLocationAttachRowRepository._();

  /// Returns a list of [OrganisationLocation]s matching the given query parameters.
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
  Future<List<OrganisationLocation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationLocationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganisationLocation>(
      where: where?.call(OrganisationLocation.t),
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OrganisationLocation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OrganisationLocation.t`.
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
  _ida.Stream<List<OrganisationLocation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    OrganisationLocationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OrganisationLocation>(
      where: where?.call(OrganisationLocation.t),
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OrganisationLocation] matching the given query parameters.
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
  Future<OrganisationLocation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationLocationTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationLocationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganisationLocation>(
      where: where?.call(OrganisationLocation.t),
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganisationLocation] by its [id] or null if no such row exists.
  Future<OrganisationLocation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    OrganisationLocationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganisationLocation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganisationLocation]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganisationLocation]s will have their `id` fields set.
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
  Future<List<OrganisationLocation>> insert(
    _is.DatabaseSession session,
    List<OrganisationLocation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganisationLocation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganisationLocation] and returns the inserted row.
  ///
  /// The returned [OrganisationLocation] will have its `id` field set.
  Future<OrganisationLocation> insertRow(
    _is.DatabaseSession session,
    OrganisationLocation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganisationLocation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganisationLocation]s in the list and returns the resulting rows.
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
  /// The returned [OrganisationLocation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationLocation>> upsert(
    _is.DatabaseSession session,
    List<OrganisationLocation> rows, {
    required _is.ColumnSelections<OrganisationLocationTable> conflictColumns,
    _is.ColumnSelections<OrganisationLocationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationLocationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganisationLocation>(
      rows,
      conflictColumns: conflictColumns(OrganisationLocation.t),
      updateColumns: updateColumns?.call(OrganisationLocation.t),
      updateWhere: updateWhere?.call(OrganisationLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganisationLocation] and returns the resulting row.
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
  /// The returned [OrganisationLocation] will have its `id` field set.
  Future<OrganisationLocation?> upsertRow(
    _is.DatabaseSession session,
    OrganisationLocation row, {
    required _is.ColumnSelections<OrganisationLocationTable> conflictColumns,
    _is.ColumnSelections<OrganisationLocationTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationLocationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganisationLocation>(
      row,
      conflictColumns: conflictColumns(OrganisationLocation.t),
      updateColumns: updateColumns?.call(OrganisationLocation.t),
      updateWhere: updateWhere?.call(OrganisationLocation.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationLocation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationLocation>> update(
    _is.DatabaseSession session,
    List<OrganisationLocation> rows, {
    _is.ColumnSelections<OrganisationLocationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganisationLocation>(
      rows,
      columns: columns?.call(OrganisationLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganisationLocation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganisationLocation> updateRow(
    _is.DatabaseSession session,
    OrganisationLocation row, {
    _is.ColumnSelections<OrganisationLocationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganisationLocation>(
      row,
      columns: columns?.call(OrganisationLocation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganisationLocation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganisationLocation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrganisationLocationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganisationLocation>(
      id,
      columnValues: columnValues(OrganisationLocation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationLocation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationLocation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganisationLocationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganisationLocationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganisationLocation>(
      columnValues: columnValues(OrganisationLocation.t.updateTable),
      where: where(OrganisationLocation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganisationLocation]s in the list and returns the deleted rows.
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
  Future<List<OrganisationLocation>> delete(
    _is.DatabaseSession session,
    List<OrganisationLocation> rows, {
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganisationLocation>(
      rows,
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganisationLocation].
  Future<OrganisationLocation> deleteRow(
    _is.DatabaseSession session,
    OrganisationLocation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganisationLocation>(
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
  Future<List<OrganisationLocation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationLocationTable> where,
    _is.OrderByBuilder<OrganisationLocationTable>? orderBy,
    _is.OrderByListBuilder<OrganisationLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganisationLocation>(
      where: where(OrganisationLocation.t),
      orderBy: orderBy?.call(OrganisationLocation.t),
      orderByList: orderByList?.call(OrganisationLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationLocationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganisationLocation>(
      where: where?.call(OrganisationLocation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganisationLocation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationLocationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganisationLocation>(
      where: where(OrganisationLocation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrganisationLocationAttachRowRepository {
  const OrganisationLocationAttachRowRepository._();

  /// Creates a relation between the given [OrganisationLocation] and [Organisation]
  /// by setting the [OrganisationLocation]'s foreign key `organisationId` to refer to the [Organisation].
  Future<void> organisation(
    _is.DatabaseSession session,
    OrganisationLocation organisationLocation,
    _ixs37ll0.Organisation organisation, {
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
    await session.db.updateRow<OrganisationLocation>(
      $organisationLocation,
      columns: [OrganisationLocation.t.organisationId],
      transaction: transaction,
    );
  }
}
