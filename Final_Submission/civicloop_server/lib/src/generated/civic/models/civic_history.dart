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

abstract class CivicHistoryRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicHistoryRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicHistoryRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicHistoryRowImpl;

  factory CivicHistoryRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicHistoryRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicHistoryRowTable();

  static const db = CivicHistoryRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicHistoryRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicHistoryRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicHistoryRow',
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
      '__className__': 'CivicHistoryRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicHistoryRowInclude include() {
    return CivicHistoryRowInclude._();
  }

  static CivicHistoryRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    CivicHistoryRowInclude? include,
  }) {
    return CivicHistoryRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicHistoryRowImpl extends CivicHistoryRow {
  _CivicHistoryRowImpl({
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

  /// Returns a shallow copy of this [CivicHistoryRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicHistoryRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicHistoryRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicHistoryRowUpdateTable extends _is.UpdateTable<CivicHistoryRowTable> {
  CivicHistoryRowUpdateTable(super.table);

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

class CivicHistoryRowTable extends _is.Table<int?> {
  CivicHistoryRowTable({super.tableRelation})
    : super(tableName: 'civic_history') {
    updateTable = CivicHistoryRowUpdateTable(this);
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

  late final CivicHistoryRowUpdateTable updateTable;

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

class CivicHistoryRowInclude extends _is.IncludeObject {
  CivicHistoryRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicHistoryRow.t;
}

class CivicHistoryRowIncludeList extends _is.IncludeList {
  CivicHistoryRowIncludeList._({
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicHistoryRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicHistoryRow.t;
}

class CivicHistoryRowRepository {
  const CivicHistoryRowRepository._();

  /// Returns a list of [CivicHistoryRow]s matching the given query parameters.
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
  Future<List<CivicHistoryRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicHistoryRow>(
      where: where?.call(CivicHistoryRow.t),
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicHistoryRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicHistoryRow.t`.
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
  _ida.Stream<List<CivicHistoryRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicHistoryRow>(
      where: where?.call(CivicHistoryRow.t),
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicHistoryRow] matching the given query parameters.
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
  Future<CivicHistoryRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicHistoryRow>(
      where: where?.call(CivicHistoryRow.t),
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicHistoryRow] by its [id] or null if no such row exists.
  Future<CivicHistoryRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicHistoryRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicHistoryRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicHistoryRow]s will have their `id` fields set.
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
  Future<List<CivicHistoryRow>> insert(
    _is.DatabaseSession session,
    List<CivicHistoryRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicHistoryRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicHistoryRow] and returns the inserted row.
  ///
  /// The returned [CivicHistoryRow] will have its `id` field set.
  Future<CivicHistoryRow> insertRow(
    _is.DatabaseSession session,
    CivicHistoryRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicHistoryRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicHistoryRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicHistoryRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicHistoryRow>> upsert(
    _is.DatabaseSession session,
    List<CivicHistoryRow> rows, {
    required _is.ColumnSelections<CivicHistoryRowTable> conflictColumns,
    _is.ColumnSelections<CivicHistoryRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicHistoryRow>(
      rows,
      conflictColumns: conflictColumns(CivicHistoryRow.t),
      updateColumns: updateColumns?.call(CivicHistoryRow.t),
      updateWhere: updateWhere?.call(CivicHistoryRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicHistoryRow] and returns the resulting row.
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
  /// The returned [CivicHistoryRow] will have its `id` field set.
  Future<CivicHistoryRow?> upsertRow(
    _is.DatabaseSession session,
    CivicHistoryRow row, {
    required _is.ColumnSelections<CivicHistoryRowTable> conflictColumns,
    _is.ColumnSelections<CivicHistoryRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicHistoryRow>(
      row,
      conflictColumns: conflictColumns(CivicHistoryRow.t),
      updateColumns: updateColumns?.call(CivicHistoryRow.t),
      updateWhere: updateWhere?.call(CivicHistoryRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicHistoryRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicHistoryRow>> update(
    _is.DatabaseSession session,
    List<CivicHistoryRow> rows, {
    _is.ColumnSelections<CivicHistoryRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicHistoryRow>(
      rows,
      columns: columns?.call(CivicHistoryRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicHistoryRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicHistoryRow> updateRow(
    _is.DatabaseSession session,
    CivicHistoryRow row, {
    _is.ColumnSelections<CivicHistoryRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicHistoryRow>(
      row,
      columns: columns?.call(CivicHistoryRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicHistoryRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicHistoryRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicHistoryRowUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicHistoryRow>(
      id,
      columnValues: columnValues(CivicHistoryRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicHistoryRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicHistoryRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicHistoryRowUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CivicHistoryRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicHistoryRow>(
      columnValues: columnValues(CivicHistoryRow.t.updateTable),
      where: where(CivicHistoryRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicHistoryRow]s in the list and returns the deleted rows.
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
  Future<List<CivicHistoryRow>> delete(
    _is.DatabaseSession session,
    List<CivicHistoryRow> rows, {
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicHistoryRow>(
      rows,
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicHistoryRow].
  Future<CivicHistoryRow> deleteRow(
    _is.DatabaseSession session,
    CivicHistoryRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicHistoryRow>(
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
  Future<List<CivicHistoryRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicHistoryRowTable> where,
    _is.OrderByBuilder<CivicHistoryRowTable>? orderBy,
    _is.OrderByListBuilder<CivicHistoryRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicHistoryRow>(
      where: where(CivicHistoryRow.t),
      orderBy: orderBy?.call(CivicHistoryRow.t),
      orderByList: orderByList?.call(CivicHistoryRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicHistoryRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicHistoryRow>(
      where: where?.call(CivicHistoryRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicHistoryRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicHistoryRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicHistoryRow>(
      where: where(CivicHistoryRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
