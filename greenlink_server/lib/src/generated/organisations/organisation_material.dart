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
import '../shared/models/material_category.dart' as _inrhvouo;

abstract class OrganisationMaterial
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _iocj45jp.Protocol().deserialize<_ixs37ll0.Organisation>(
              jsonSerialization['organisation'],
            ),
      materialCategory: _inrhvouo.MaterialCategory.fromJson(
        (jsonSerialization['materialCategory'] as String),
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

  static final t = OrganisationMaterialTable();

  static const db = OrganisationMaterialRepository._();

  @override
  int? id;

  int organisationId;

  _ixs37ll0.Organisation? organisation;

  _inrhvouo.MaterialCategory materialCategory;

  bool isActive;

  String? notes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OrganisationMaterial]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static OrganisationMaterialInclude include({
    _ixs37ll0.OrganisationInclude? organisation,
  }) {
    return OrganisationMaterialInclude._(organisation: organisation);
  }

  static OrganisationMaterialIncludeList includeList({
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    OrganisationMaterialInclude? include,
  }) {
    return OrganisationMaterialIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationMaterial$organisation extends _is.UndefinedSentinel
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
  @_is.useResult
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
      organisation: organisation is _is.UndefinedSentinel
          ? this.organisation?.copyWith()
          : organisation,
      materialCategory: materialCategory ?? this.materialCategory,
      isActive: isActive ?? this.isActive,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class OrganisationMaterialUpdateTable
    extends _is.UpdateTable<OrganisationMaterialTable> {
  OrganisationMaterialUpdateTable(super.table);

  _is.ColumnValue<int, int> organisationId(int value) => _is.ColumnValue(
    table.organisationId,
    value,
  );

  _is.ColumnValue<_inrhvouo.MaterialCategory, _inrhvouo.MaterialCategory>
  materialCategory(_inrhvouo.MaterialCategory value) => _is.ColumnValue(
    table.materialCategory,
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

class OrganisationMaterialTable extends _is.Table<int?> {
  OrganisationMaterialTable({super.tableRelation})
    : super(tableName: 'organisation_material') {
    updateTable = OrganisationMaterialUpdateTable(this);
    organisationId = _is.ColumnInt(
      'organisationId',
      this,
    );
    materialCategory = _is.ColumnEnum(
      'materialCategory',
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

  late final OrganisationMaterialUpdateTable updateTable;

  late final _is.ColumnInt organisationId;

  _ixs37ll0.OrganisationTable? _organisation;

  late final _is.ColumnEnum<_inrhvouo.MaterialCategory> materialCategory;

  late final _is.ColumnBool isActive;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  _ixs37ll0.OrganisationTable get organisation {
    if (_organisation != null) return _organisation!;
    _organisation = _is.createRelationTable(
      relationFieldName: 'organisation',
      field: OrganisationMaterial.t.organisationId,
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
    materialCategory,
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

class OrganisationMaterialInclude extends _is.IncludeObject {
  OrganisationMaterialInclude._({_ixs37ll0.OrganisationInclude? organisation}) {
    _organisation = organisation;
  }

  _ixs37ll0.OrganisationInclude? _organisation;

  @override
  Map<String, _is.Include?> get includes => {'organisation': _organisation};

  @override
  _is.Table<int?> get table => OrganisationMaterial.t;
}

class OrganisationMaterialIncludeList extends _is.IncludeList {
  OrganisationMaterialIncludeList._({
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganisationMaterial.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OrganisationMaterial.t;
}

class OrganisationMaterialRepository {
  const OrganisationMaterialRepository._();

  final attachRow = const OrganisationMaterialAttachRowRepository._();

  /// Returns a list of [OrganisationMaterial]s matching the given query parameters.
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
  Future<List<OrganisationMaterial>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationMaterialInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganisationMaterial>(
      where: where?.call(OrganisationMaterial.t),
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OrganisationMaterial]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OrganisationMaterial.t`.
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
  _ida.Stream<List<OrganisationMaterial>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    OrganisationMaterialInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OrganisationMaterial>(
      where: where?.call(OrganisationMaterial.t),
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OrganisationMaterial] matching the given query parameters.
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
  Future<OrganisationMaterial?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationMaterialInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganisationMaterial>(
      where: where?.call(OrganisationMaterial.t),
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganisationMaterial] by its [id] or null if no such row exists.
  Future<OrganisationMaterial?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    OrganisationMaterialInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganisationMaterial>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganisationMaterial]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganisationMaterial]s will have their `id` fields set.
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
  Future<List<OrganisationMaterial>> insert(
    _is.DatabaseSession session,
    List<OrganisationMaterial> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganisationMaterial>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganisationMaterial] and returns the inserted row.
  ///
  /// The returned [OrganisationMaterial] will have its `id` field set.
  Future<OrganisationMaterial> insertRow(
    _is.DatabaseSession session,
    OrganisationMaterial row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganisationMaterial>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganisationMaterial]s in the list and returns the resulting rows.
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
  /// The returned [OrganisationMaterial]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationMaterial>> upsert(
    _is.DatabaseSession session,
    List<OrganisationMaterial> rows, {
    required _is.ColumnSelections<OrganisationMaterialTable> conflictColumns,
    _is.ColumnSelections<OrganisationMaterialTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganisationMaterial>(
      rows,
      conflictColumns: conflictColumns(OrganisationMaterial.t),
      updateColumns: updateColumns?.call(OrganisationMaterial.t),
      updateWhere: updateWhere?.call(OrganisationMaterial.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganisationMaterial] and returns the resulting row.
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
  /// The returned [OrganisationMaterial] will have its `id` field set.
  Future<OrganisationMaterial?> upsertRow(
    _is.DatabaseSession session,
    OrganisationMaterial row, {
    required _is.ColumnSelections<OrganisationMaterialTable> conflictColumns,
    _is.ColumnSelections<OrganisationMaterialTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganisationMaterial>(
      row,
      conflictColumns: conflictColumns(OrganisationMaterial.t),
      updateColumns: updateColumns?.call(OrganisationMaterial.t),
      updateWhere: updateWhere?.call(OrganisationMaterial.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationMaterial]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationMaterial>> update(
    _is.DatabaseSession session,
    List<OrganisationMaterial> rows, {
    _is.ColumnSelections<OrganisationMaterialTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganisationMaterial>(
      rows,
      columns: columns?.call(OrganisationMaterial.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganisationMaterial]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganisationMaterial> updateRow(
    _is.DatabaseSession session,
    OrganisationMaterial row, {
    _is.ColumnSelections<OrganisationMaterialTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganisationMaterial>(
      row,
      columns: columns?.call(OrganisationMaterial.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganisationMaterial] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganisationMaterial?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrganisationMaterialUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganisationMaterial>(
      id,
      columnValues: columnValues(OrganisationMaterial.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationMaterial]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationMaterial>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganisationMaterialUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganisationMaterialTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganisationMaterial>(
      columnValues: columnValues(OrganisationMaterial.t.updateTable),
      where: where(OrganisationMaterial.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganisationMaterial]s in the list and returns the deleted rows.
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
  Future<List<OrganisationMaterial>> delete(
    _is.DatabaseSession session,
    List<OrganisationMaterial> rows, {
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganisationMaterial>(
      rows,
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganisationMaterial].
  Future<OrganisationMaterial> deleteRow(
    _is.DatabaseSession session,
    OrganisationMaterial row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganisationMaterial>(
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
  Future<List<OrganisationMaterial>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationMaterialTable> where,
    _is.OrderByBuilder<OrganisationMaterialTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMaterialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganisationMaterial>(
      where: where(OrganisationMaterial.t),
      orderBy: orderBy?.call(OrganisationMaterial.t),
      orderByList: orderByList?.call(OrganisationMaterial.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMaterialTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganisationMaterial>(
      where: where?.call(OrganisationMaterial.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganisationMaterial] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationMaterialTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganisationMaterial>(
      where: where(OrganisationMaterial.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrganisationMaterialAttachRowRepository {
  const OrganisationMaterialAttachRowRepository._();

  /// Creates a relation between the given [OrganisationMaterial] and [Organisation]
  /// by setting the [OrganisationMaterial]'s foreign key `organisationId` to refer to the [Organisation].
  Future<void> organisation(
    _is.DatabaseSession session,
    OrganisationMaterial organisationMaterial,
    _ixs37ll0.Organisation organisation, {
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
    await session.db.updateRow<OrganisationMaterial>(
      $organisationMaterial,
      columns: [OrganisationMaterial.t.organisationId],
      transaction: transaction,
    );
  }
}
