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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class CivicRateLimitRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicRateLimitRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicRateLimitRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicRateLimitRowImpl;

  factory CivicRateLimitRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicRateLimitRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicRateLimitRowTable();

  static const db = CivicRateLimitRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicRateLimitRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicRateLimitRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicRateLimitRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CivicRateLimitRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicRateLimitRowInclude include() {
    return CivicRateLimitRowInclude._();
  }

  static CivicRateLimitRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    CivicRateLimitRowInclude? include,
  }) {
    return CivicRateLimitRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicRateLimitRowImpl extends CivicRateLimitRow {
  _CivicRateLimitRowImpl({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) : super._(
         id: id,
         recordkey: recordkey,
         owner: owner,
         payload: payload,
         created: created,
       );

  /// Returns a shallow copy of this [CivicRateLimitRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicRateLimitRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicRateLimitRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicRateLimitRowUpdateTable
    extends _is.UpdateTable<CivicRateLimitRowTable> {
  CivicRateLimitRowUpdateTable(super.table);

  _is.ColumnValue<String, String> recordkey(String value) => _is.ColumnValue(
    table.recordkey,
    value,
  );

  _is.ColumnValue<String, String> owner(String value) => _is.ColumnValue(
    table.owner,
    value,
  );

  _is.ColumnValue<String, String> payload(String value) => _is.ColumnValue(
    table.payload,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> created(DateTime value) =>
      _is.ColumnValue(
        table.created,
        value,
      );
}

class CivicRateLimitRowTable extends _is.Table<int?> {
  CivicRateLimitRowTable({super.tableRelation})
    : super(tableName: 'civic_rate_limit') {
    updateTable = CivicRateLimitRowUpdateTable(this);
    recordkey = _is.ColumnString(
      'recordkey',
      this,
    );
    owner = _is.ColumnString(
      'owner',
      this,
    );
    payload = _is.ColumnString(
      'payload',
      this,
    );
    created = _is.ColumnDateTime(
      'created',
      this,
    );
  }

  late final CivicRateLimitRowUpdateTable updateTable;

  late final _is.ColumnString recordkey;

  late final _is.ColumnString owner;

  late final _is.ColumnString payload;

  late final _is.ColumnDateTime created;

  @override
  List<_is.Column> get columns => [
    id,
    recordkey,
    owner,
    payload,
    created,
  ];
}

class CivicRateLimitRowInclude extends _is.IncludeObject {
  CivicRateLimitRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicRateLimitRow.t;
}

class CivicRateLimitRowIncludeList extends _is.IncludeList {
  CivicRateLimitRowIncludeList._({
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicRateLimitRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicRateLimitRow.t;
}

class CivicRateLimitRowRepository {
  const CivicRateLimitRowRepository._();

  /// Returns a list of [CivicRateLimitRow]s matching the given query parameters.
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
  Future<List<CivicRateLimitRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicRateLimitRow>(
      where: where?.call(CivicRateLimitRow.t),
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicRateLimitRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicRateLimitRow.t`.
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
  _ida.Stream<List<CivicRateLimitRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicRateLimitRow>(
      where: where?.call(CivicRateLimitRow.t),
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicRateLimitRow] matching the given query parameters.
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
  Future<CivicRateLimitRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicRateLimitRow>(
      where: where?.call(CivicRateLimitRow.t),
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicRateLimitRow] by its [id] or null if no such row exists.
  Future<CivicRateLimitRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicRateLimitRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicRateLimitRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicRateLimitRow]s will have their `id` fields set.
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
  Future<List<CivicRateLimitRow>> insert(
    _is.DatabaseSession session,
    List<CivicRateLimitRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicRateLimitRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicRateLimitRow] and returns the inserted row.
  ///
  /// The returned [CivicRateLimitRow] will have its `id` field set.
  Future<CivicRateLimitRow> insertRow(
    _is.DatabaseSession session,
    CivicRateLimitRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicRateLimitRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicRateLimitRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicRateLimitRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicRateLimitRow>> upsert(
    _is.DatabaseSession session,
    List<CivicRateLimitRow> rows, {
    required _is.ColumnSelections<CivicRateLimitRowTable> conflictColumns,
    _is.ColumnSelections<CivicRateLimitRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicRateLimitRow>(
      rows,
      conflictColumns: conflictColumns(CivicRateLimitRow.t),
      updateColumns: updateColumns?.call(CivicRateLimitRow.t),
      updateWhere: updateWhere?.call(CivicRateLimitRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicRateLimitRow] and returns the resulting row.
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
  /// The returned [CivicRateLimitRow] will have its `id` field set.
  Future<CivicRateLimitRow?> upsertRow(
    _is.DatabaseSession session,
    CivicRateLimitRow row, {
    required _is.ColumnSelections<CivicRateLimitRowTable> conflictColumns,
    _is.ColumnSelections<CivicRateLimitRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicRateLimitRow>(
      row,
      conflictColumns: conflictColumns(CivicRateLimitRow.t),
      updateColumns: updateColumns?.call(CivicRateLimitRow.t),
      updateWhere: updateWhere?.call(CivicRateLimitRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicRateLimitRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicRateLimitRow>> update(
    _is.DatabaseSession session,
    List<CivicRateLimitRow> rows, {
    _is.ColumnSelections<CivicRateLimitRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicRateLimitRow>(
      rows,
      columns: columns?.call(CivicRateLimitRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicRateLimitRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicRateLimitRow> updateRow(
    _is.DatabaseSession session,
    CivicRateLimitRow row, {
    _is.ColumnSelections<CivicRateLimitRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicRateLimitRow>(
      row,
      columns: columns?.call(CivicRateLimitRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicRateLimitRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicRateLimitRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicRateLimitRowUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicRateLimitRow>(
      id,
      columnValues: columnValues(CivicRateLimitRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicRateLimitRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicRateLimitRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicRateLimitRowUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CivicRateLimitRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicRateLimitRow>(
      columnValues: columnValues(CivicRateLimitRow.t.updateTable),
      where: where(CivicRateLimitRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicRateLimitRow]s in the list and returns the deleted rows.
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
  Future<List<CivicRateLimitRow>> delete(
    _is.DatabaseSession session,
    List<CivicRateLimitRow> rows, {
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicRateLimitRow>(
      rows,
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicRateLimitRow].
  Future<CivicRateLimitRow> deleteRow(
    _is.DatabaseSession session,
    CivicRateLimitRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicRateLimitRow>(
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
  Future<List<CivicRateLimitRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicRateLimitRowTable> where,
    _is.OrderByBuilder<CivicRateLimitRowTable>? orderBy,
    _is.OrderByListBuilder<CivicRateLimitRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicRateLimitRow>(
      where: where(CivicRateLimitRow.t),
      orderBy: orderBy?.call(CivicRateLimitRow.t),
      orderByList: orderByList?.call(CivicRateLimitRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicRateLimitRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicRateLimitRow>(
      where: where?.call(CivicRateLimitRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicRateLimitRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicRateLimitRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicRateLimitRow>(
      where: where(CivicRateLimitRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
