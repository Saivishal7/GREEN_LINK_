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
import '../shared/models/capability_type.dart' as _iknf99rl;

abstract class OrganisationCapability
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  OrganisationCapability._({
    this.id,
    required this.organisationId,
    this.organisation,
    required this.capability,
    bool? isActive,
    this.notes,
    DateTime? createdAt,
  }) : isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory OrganisationCapability({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required _iknf99rl.CapabilityType capability,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  }) = _OrganisationCapabilityImpl;

  factory OrganisationCapability.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OrganisationCapability(
      id: jsonSerialization['id'] as int?,
      organisationId: jsonSerialization['organisationId'] as int,
      organisation: jsonSerialization['organisation'] == null
          ? null
          : _iocj45jp.Protocol().deserialize<_ixs37ll0.Organisation>(
              jsonSerialization['organisation'],
            ),
      capability: _iknf99rl.CapabilityType.fromJson(
        (jsonSerialization['capability'] as String),
      ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = OrganisationCapabilityTable();

  static const db = OrganisationCapabilityRepository._();

  @override
  int? id;

  int organisationId;

  _ixs37ll0.Organisation? organisation;

  _iknf99rl.CapabilityType capability;

  bool isActive;

  String? notes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OrganisationCapability]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OrganisationCapability copyWith({
    int? id,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationCapability$organisation(),
    _iknf99rl.CapabilityType? capability,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganisationCapability',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null) 'organisation': organisation?.toJson(),
      'capability': capability.toJson(),
      'isActive': isActive,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganisationCapability',
      if (id != null) 'id': id,
      'organisationId': organisationId,
      if (organisation != null)
        'organisation': organisation?.toJsonForProtocol(),
      'capability': capability.toJson(),
      'isActive': isActive,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static OrganisationCapabilityInclude include({
    _ixs37ll0.OrganisationInclude? organisation,
  }) {
    return OrganisationCapabilityInclude._(organisation: organisation);
  }

  static OrganisationCapabilityIncludeList includeList({
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    OrganisationCapabilityInclude? include,
  }) {
    return OrganisationCapabilityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationCapability$organisation
    extends _is.UndefinedSentinel
    implements _ixs37ll0.Organisation {
  const _UndefinedOrganisationCapability$organisation();
}

class _OrganisationCapabilityImpl extends OrganisationCapability {
  _OrganisationCapabilityImpl({
    int? id,
    required int organisationId,
    _ixs37ll0.Organisation? organisation,
    required _iknf99rl.CapabilityType capability,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         organisationId: organisationId,
         organisation: organisation,
         capability: capability,
         isActive: isActive,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OrganisationCapability]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OrganisationCapability copyWith({
    Object? id = _Undefined,
    int? organisationId,
    _ixs37ll0.Organisation? organisation =
        const _UndefinedOrganisationCapability$organisation(),
    _iknf99rl.CapabilityType? capability,
    bool? isActive,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return OrganisationCapability(
      id: id is int? ? id : this.id,
      organisationId: organisationId ?? this.organisationId,
      organisation: organisation is _is.UndefinedSentinel
          ? this.organisation?.copyWith()
          : organisation,
      capability: capability ?? this.capability,
      isActive: isActive ?? this.isActive,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class OrganisationCapabilityUpdateTable
    extends _is.UpdateTable<OrganisationCapabilityTable> {
  OrganisationCapabilityUpdateTable(super.table);

  _is.ColumnValue<int, int> organisationId(int value) => _is.ColumnValue(
    table.organisationId,
    value,
  );

  _is.ColumnValue<_iknf99rl.CapabilityType, _iknf99rl.CapabilityType>
  capability(_iknf99rl.CapabilityType value) => _is.ColumnValue(
    table.capability,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class OrganisationCapabilityTable extends _is.Table<int?> {
  OrganisationCapabilityTable({super.tableRelation})
    : super(tableName: 'organisation_capability') {
    updateTable = OrganisationCapabilityUpdateTable(this);
    organisationId = _is.ColumnInt(
      'organisationId',
      this,
    );
    capability = _is.ColumnEnum(
      'capability',
      this,
      _is.EnumSerialization.byName,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final OrganisationCapabilityUpdateTable updateTable;

  late final _is.ColumnInt organisationId;

  _ixs37ll0.OrganisationTable? _organisation;

  late final _is.ColumnEnum<_iknf99rl.CapabilityType> capability;

  late final _is.ColumnBool isActive;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  _ixs37ll0.OrganisationTable get organisation {
    if (_organisation != null) return _organisation!;
    _organisation = _is.createRelationTable(
      relationFieldName: 'organisation',
      field: OrganisationCapability.t.organisationId,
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
    capability,
    isActive,
    notes,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'organisation') {
      return organisation;
    }
    return null;
  }
}

class OrganisationCapabilityInclude extends _is.IncludeObject {
  OrganisationCapabilityInclude._({
    _ixs37ll0.OrganisationInclude? organisation,
  }) {
    _organisation = organisation;
  }

  _ixs37ll0.OrganisationInclude? _organisation;

  @override
  Map<String, _is.Include?> get includes => {'organisation': _organisation};

  @override
  _is.Table<int?> get table => OrganisationCapability.t;
}

class OrganisationCapabilityIncludeList extends _is.IncludeList {
  OrganisationCapabilityIncludeList._({
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganisationCapability.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OrganisationCapability.t;
}

class OrganisationCapabilityRepository {
  const OrganisationCapabilityRepository._();

  final attachRow = const OrganisationCapabilityAttachRowRepository._();

  /// Returns a list of [OrganisationCapability]s matching the given query parameters.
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
  Future<List<OrganisationCapability>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationCapabilityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganisationCapability>(
      where: where?.call(OrganisationCapability.t),
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OrganisationCapability]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OrganisationCapability.t`.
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
  _ida.Stream<List<OrganisationCapability>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    OrganisationCapabilityInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OrganisationCapability>(
      where: where?.call(OrganisationCapability.t),
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OrganisationCapability] matching the given query parameters.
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
  Future<OrganisationCapability?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationCapabilityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganisationCapability>(
      where: where?.call(OrganisationCapability.t),
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganisationCapability] by its [id] or null if no such row exists.
  Future<OrganisationCapability?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    OrganisationCapabilityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganisationCapability>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganisationCapability]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganisationCapability]s will have their `id` fields set.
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
  Future<List<OrganisationCapability>> insert(
    _is.DatabaseSession session,
    List<OrganisationCapability> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganisationCapability>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganisationCapability] and returns the inserted row.
  ///
  /// The returned [OrganisationCapability] will have its `id` field set.
  Future<OrganisationCapability> insertRow(
    _is.DatabaseSession session,
    OrganisationCapability row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganisationCapability>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganisationCapability]s in the list and returns the resulting rows.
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
  /// The returned [OrganisationCapability]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationCapability>> upsert(
    _is.DatabaseSession session,
    List<OrganisationCapability> rows, {
    required _is.ColumnSelections<OrganisationCapabilityTable> conflictColumns,
    _is.ColumnSelections<OrganisationCapabilityTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganisationCapability>(
      rows,
      conflictColumns: conflictColumns(OrganisationCapability.t),
      updateColumns: updateColumns?.call(OrganisationCapability.t),
      updateWhere: updateWhere?.call(OrganisationCapability.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganisationCapability] and returns the resulting row.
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
  /// The returned [OrganisationCapability] will have its `id` field set.
  Future<OrganisationCapability?> upsertRow(
    _is.DatabaseSession session,
    OrganisationCapability row, {
    required _is.ColumnSelections<OrganisationCapabilityTable> conflictColumns,
    _is.ColumnSelections<OrganisationCapabilityTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganisationCapability>(
      row,
      conflictColumns: conflictColumns(OrganisationCapability.t),
      updateColumns: updateColumns?.call(OrganisationCapability.t),
      updateWhere: updateWhere?.call(OrganisationCapability.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationCapability]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationCapability>> update(
    _is.DatabaseSession session,
    List<OrganisationCapability> rows, {
    _is.ColumnSelections<OrganisationCapabilityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganisationCapability>(
      rows,
      columns: columns?.call(OrganisationCapability.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganisationCapability]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganisationCapability> updateRow(
    _is.DatabaseSession session,
    OrganisationCapability row, {
    _is.ColumnSelections<OrganisationCapabilityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganisationCapability>(
      row,
      columns: columns?.call(OrganisationCapability.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganisationCapability] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganisationCapability?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrganisationCapabilityUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganisationCapability>(
      id,
      columnValues: columnValues(OrganisationCapability.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationCapability]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationCapability>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganisationCapabilityUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganisationCapabilityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganisationCapability>(
      columnValues: columnValues(OrganisationCapability.t.updateTable),
      where: where(OrganisationCapability.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganisationCapability]s in the list and returns the deleted rows.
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
  Future<List<OrganisationCapability>> delete(
    _is.DatabaseSession session,
    List<OrganisationCapability> rows, {
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganisationCapability>(
      rows,
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganisationCapability].
  Future<OrganisationCapability> deleteRow(
    _is.DatabaseSession session,
    OrganisationCapability row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganisationCapability>(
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
  Future<List<OrganisationCapability>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationCapabilityTable> where,
    _is.OrderByBuilder<OrganisationCapabilityTable>? orderBy,
    _is.OrderByListBuilder<OrganisationCapabilityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganisationCapability>(
      where: where(OrganisationCapability.t),
      orderBy: orderBy?.call(OrganisationCapability.t),
      orderByList: orderByList?.call(OrganisationCapability.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationCapabilityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganisationCapability>(
      where: where?.call(OrganisationCapability.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganisationCapability] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationCapabilityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganisationCapability>(
      where: where(OrganisationCapability.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrganisationCapabilityAttachRowRepository {
  const OrganisationCapabilityAttachRowRepository._();

  /// Creates a relation between the given [OrganisationCapability] and [Organisation]
  /// by setting the [OrganisationCapability]'s foreign key `organisationId` to refer to the [Organisation].
  Future<void> organisation(
    _is.DatabaseSession session,
    OrganisationCapability organisationCapability,
    _ixs37ll0.Organisation organisation, {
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
    await session.db.updateRow<OrganisationCapability>(
      $organisationCapability,
      columns: [OrganisationCapability.t.organisationId],
      transaction: transaction,
    );
  }
}
