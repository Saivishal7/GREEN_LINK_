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
import '../shared/models/organisation_role.dart' as _ijh9mejj;

abstract class OrganisationMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _iocj45jp.Protocol().deserialize<_ixs37ll0.Organisation>(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  static final t = OrganisationMemberTable();

  static const db = OrganisationMemberRepository._();

  @override
  int? id;

  int organisationId;

  _ixs37ll0.Organisation? organisation;

  int userProfileId;

  _ijh9mejj.OrganisationRole role;

  bool isActive;

  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OrganisationMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static OrganisationMemberInclude include({
    _ixs37ll0.OrganisationInclude? organisation,
  }) {
    return OrganisationMemberInclude._(organisation: organisation);
  }

  static OrganisationMemberIncludeList includeList({
    _is.WhereExpressionBuilder<OrganisationMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    OrganisationMemberInclude? include,
  }) {
    return OrganisationMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedOrganisationMember$organisation extends _is.UndefinedSentinel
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
  @_is.useResult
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
      organisation: organisation is _is.UndefinedSentinel
          ? this.organisation?.copyWith()
          : organisation,
      userProfileId: userProfileId ?? this.userProfileId,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class OrganisationMemberUpdateTable
    extends _is.UpdateTable<OrganisationMemberTable> {
  OrganisationMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> organisationId(int value) => _is.ColumnValue(
    table.organisationId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<_ijh9mejj.OrganisationRole, _ijh9mejj.OrganisationRole> role(
    _ijh9mejj.OrganisationRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class OrganisationMemberTable extends _is.Table<int?> {
  OrganisationMemberTable({super.tableRelation})
    : super(tableName: 'organisation_member') {
    updateTable = OrganisationMemberUpdateTable(this);
    organisationId = _is.ColumnInt(
      'organisationId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
  }

  late final OrganisationMemberUpdateTable updateTable;

  late final _is.ColumnInt organisationId;

  _ixs37ll0.OrganisationTable? _organisation;

  late final _is.ColumnInt userProfileId;

  late final _is.ColumnEnum<_ijh9mejj.OrganisationRole> role;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime joinedAt;

  _ixs37ll0.OrganisationTable get organisation {
    if (_organisation != null) return _organisation!;
    _organisation = _is.createRelationTable(
      relationFieldName: 'organisation',
      field: OrganisationMember.t.organisationId,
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
    userProfileId,
    role,
    isActive,
    joinedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'organisation') {
      return organisation;
    }
    return null;
  }
}

class OrganisationMemberInclude extends _is.IncludeObject {
  OrganisationMemberInclude._({_ixs37ll0.OrganisationInclude? organisation}) {
    _organisation = organisation;
  }

  _ixs37ll0.OrganisationInclude? _organisation;

  @override
  Map<String, _is.Include?> get includes => {'organisation': _organisation};

  @override
  _is.Table<int?> get table => OrganisationMember.t;
}

class OrganisationMemberIncludeList extends _is.IncludeList {
  OrganisationMemberIncludeList._({
    _is.WhereExpressionBuilder<OrganisationMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OrganisationMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OrganisationMember.t;
}

class OrganisationMemberRepository {
  const OrganisationMemberRepository._();

  final attachRow = const OrganisationMemberAttachRowRepository._();

  /// Returns a list of [OrganisationMember]s matching the given query parameters.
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
  Future<List<OrganisationMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OrganisationMember>(
      where: where?.call(OrganisationMember.t),
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OrganisationMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OrganisationMember.t`.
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
  _ida.Stream<List<OrganisationMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    OrganisationMemberInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OrganisationMember>(
      where: where?.call(OrganisationMember.t),
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OrganisationMember] matching the given query parameters.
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
  Future<OrganisationMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    _is.Transaction? transaction,
    OrganisationMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OrganisationMember>(
      where: where?.call(OrganisationMember.t),
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OrganisationMember] by its [id] or null if no such row exists.
  Future<OrganisationMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    OrganisationMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OrganisationMember>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OrganisationMember]s in the list and returns the inserted rows.
  ///
  /// The returned [OrganisationMember]s will have their `id` fields set.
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
  Future<List<OrganisationMember>> insert(
    _is.DatabaseSession session,
    List<OrganisationMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OrganisationMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OrganisationMember] and returns the inserted row.
  ///
  /// The returned [OrganisationMember] will have its `id` field set.
  Future<OrganisationMember> insertRow(
    _is.DatabaseSession session,
    OrganisationMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OrganisationMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OrganisationMember]s in the list and returns the resulting rows.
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
  /// The returned [OrganisationMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationMember>> upsert(
    _is.DatabaseSession session,
    List<OrganisationMember> rows, {
    required _is.ColumnSelections<OrganisationMemberTable> conflictColumns,
    _is.ColumnSelections<OrganisationMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OrganisationMember>(
      rows,
      conflictColumns: conflictColumns(OrganisationMember.t),
      updateColumns: updateColumns?.call(OrganisationMember.t),
      updateWhere: updateWhere?.call(OrganisationMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OrganisationMember] and returns the resulting row.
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
  /// The returned [OrganisationMember] will have its `id` field set.
  Future<OrganisationMember?> upsertRow(
    _is.DatabaseSession session,
    OrganisationMember row, {
    required _is.ColumnSelections<OrganisationMemberTable> conflictColumns,
    _is.ColumnSelections<OrganisationMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<OrganisationMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OrganisationMember>(
      row,
      conflictColumns: conflictColumns(OrganisationMember.t),
      updateColumns: updateColumns?.call(OrganisationMember.t),
      updateWhere: updateWhere?.call(OrganisationMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationMember>> update(
    _is.DatabaseSession session,
    List<OrganisationMember> rows, {
    _is.ColumnSelections<OrganisationMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OrganisationMember>(
      rows,
      columns: columns?.call(OrganisationMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OrganisationMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OrganisationMember> updateRow(
    _is.DatabaseSession session,
    OrganisationMember row, {
    _is.ColumnSelections<OrganisationMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OrganisationMember>(
      row,
      columns: columns?.call(OrganisationMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OrganisationMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OrganisationMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrganisationMemberUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OrganisationMember>(
      id,
      columnValues: columnValues(OrganisationMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OrganisationMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OrganisationMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrganisationMemberUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<OrganisationMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OrganisationMember>(
      columnValues: columnValues(OrganisationMember.t.updateTable),
      where: where(OrganisationMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OrganisationMember]s in the list and returns the deleted rows.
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
  Future<List<OrganisationMember>> delete(
    _is.DatabaseSession session,
    List<OrganisationMember> rows, {
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OrganisationMember>(
      rows,
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OrganisationMember].
  Future<OrganisationMember> deleteRow(
    _is.DatabaseSession session,
    OrganisationMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OrganisationMember>(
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
  Future<List<OrganisationMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationMemberTable> where,
    _is.OrderByBuilder<OrganisationMemberTable>? orderBy,
    _is.OrderByListBuilder<OrganisationMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OrganisationMember>(
      where: where(OrganisationMember.t),
      orderBy: orderBy?.call(OrganisationMember.t),
      orderByList: orderByList?.call(OrganisationMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrganisationMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OrganisationMember>(
      where: where?.call(OrganisationMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OrganisationMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrganisationMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OrganisationMember>(
      where: where(OrganisationMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class OrganisationMemberAttachRowRepository {
  const OrganisationMemberAttachRowRepository._();

  /// Creates a relation between the given [OrganisationMember] and [Organisation]
  /// by setting the [OrganisationMember]'s foreign key `organisationId` to refer to the [Organisation].
  Future<void> organisation(
    _is.DatabaseSession session,
    OrganisationMember organisationMember,
    _ixs37ll0.Organisation organisation, {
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
    await session.db.updateRow<OrganisationMember>(
      $organisationMember,
      columns: [OrganisationMember.t.organisationId],
      transaction: transaction,
    );
  }
}
