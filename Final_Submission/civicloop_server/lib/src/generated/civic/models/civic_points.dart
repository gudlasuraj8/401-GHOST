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

abstract class CivicPointsRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicPointsRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicPointsRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicPointsRowImpl;

  factory CivicPointsRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicPointsRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicPointsRowTable();

  static const db = CivicPointsRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicPointsRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicPointsRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicPointsRow',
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
      '__className__': 'CivicPointsRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicPointsRowInclude include() {
    return CivicPointsRowInclude._();
  }

  static CivicPointsRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicPointsRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    CivicPointsRowInclude? include,
  }) {
    return CivicPointsRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicPointsRowImpl extends CivicPointsRow {
  _CivicPointsRowImpl({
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

  /// Returns a shallow copy of this [CivicPointsRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicPointsRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicPointsRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicPointsRowUpdateTable extends _is.UpdateTable<CivicPointsRowTable> {
  CivicPointsRowUpdateTable(super.table);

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

class CivicPointsRowTable extends _is.Table<int?> {
  CivicPointsRowTable({super.tableRelation})
    : super(tableName: 'civic_points') {
    updateTable = CivicPointsRowUpdateTable(this);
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

  late final CivicPointsRowUpdateTable updateTable;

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

class CivicPointsRowInclude extends _is.IncludeObject {
  CivicPointsRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicPointsRow.t;
}

class CivicPointsRowIncludeList extends _is.IncludeList {
  CivicPointsRowIncludeList._({
    _is.WhereExpressionBuilder<CivicPointsRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicPointsRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicPointsRow.t;
}

class CivicPointsRowRepository {
  const CivicPointsRowRepository._();

  /// Returns a list of [CivicPointsRow]s matching the given query parameters.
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
  Future<List<CivicPointsRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicPointsRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicPointsRow>(
      where: where?.call(CivicPointsRow.t),
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicPointsRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicPointsRow.t`.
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
  _ida.Stream<List<CivicPointsRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicPointsRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicPointsRow>(
      where: where?.call(CivicPointsRow.t),
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicPointsRow] matching the given query parameters.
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
  Future<CivicPointsRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicPointsRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicPointsRow>(
      where: where?.call(CivicPointsRow.t),
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicPointsRow] by its [id] or null if no such row exists.
  Future<CivicPointsRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicPointsRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicPointsRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicPointsRow]s will have their `id` fields set.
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
  Future<List<CivicPointsRow>> insert(
    _is.DatabaseSession session,
    List<CivicPointsRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicPointsRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicPointsRow] and returns the inserted row.
  ///
  /// The returned [CivicPointsRow] will have its `id` field set.
  Future<CivicPointsRow> insertRow(
    _is.DatabaseSession session,
    CivicPointsRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicPointsRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicPointsRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicPointsRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicPointsRow>> upsert(
    _is.DatabaseSession session,
    List<CivicPointsRow> rows, {
    required _is.ColumnSelections<CivicPointsRowTable> conflictColumns,
    _is.ColumnSelections<CivicPointsRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicPointsRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicPointsRow>(
      rows,
      conflictColumns: conflictColumns(CivicPointsRow.t),
      updateColumns: updateColumns?.call(CivicPointsRow.t),
      updateWhere: updateWhere?.call(CivicPointsRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicPointsRow] and returns the resulting row.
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
  /// The returned [CivicPointsRow] will have its `id` field set.
  Future<CivicPointsRow?> upsertRow(
    _is.DatabaseSession session,
    CivicPointsRow row, {
    required _is.ColumnSelections<CivicPointsRowTable> conflictColumns,
    _is.ColumnSelections<CivicPointsRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicPointsRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicPointsRow>(
      row,
      conflictColumns: conflictColumns(CivicPointsRow.t),
      updateColumns: updateColumns?.call(CivicPointsRow.t),
      updateWhere: updateWhere?.call(CivicPointsRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicPointsRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicPointsRow>> update(
    _is.DatabaseSession session,
    List<CivicPointsRow> rows, {
    _is.ColumnSelections<CivicPointsRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicPointsRow>(
      rows,
      columns: columns?.call(CivicPointsRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicPointsRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicPointsRow> updateRow(
    _is.DatabaseSession session,
    CivicPointsRow row, {
    _is.ColumnSelections<CivicPointsRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicPointsRow>(
      row,
      columns: columns?.call(CivicPointsRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicPointsRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicPointsRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicPointsRowUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicPointsRow>(
      id,
      columnValues: columnValues(CivicPointsRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicPointsRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicPointsRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicPointsRowUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CivicPointsRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicPointsRow>(
      columnValues: columnValues(CivicPointsRow.t.updateTable),
      where: where(CivicPointsRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicPointsRow]s in the list and returns the deleted rows.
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
  Future<List<CivicPointsRow>> delete(
    _is.DatabaseSession session,
    List<CivicPointsRow> rows, {
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicPointsRow>(
      rows,
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicPointsRow].
  Future<CivicPointsRow> deleteRow(
    _is.DatabaseSession session,
    CivicPointsRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicPointsRow>(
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
  Future<List<CivicPointsRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicPointsRowTable> where,
    _is.OrderByBuilder<CivicPointsRowTable>? orderBy,
    _is.OrderByListBuilder<CivicPointsRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicPointsRow>(
      where: where(CivicPointsRow.t),
      orderBy: orderBy?.call(CivicPointsRow.t),
      orderByList: orderByList?.call(CivicPointsRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicPointsRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicPointsRow>(
      where: where?.call(CivicPointsRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicPointsRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicPointsRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicPointsRow>(
      where: where(CivicPointsRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
