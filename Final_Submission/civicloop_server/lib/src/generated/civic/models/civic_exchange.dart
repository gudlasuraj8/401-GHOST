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

abstract class CivicExchangeRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicExchangeRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicExchangeRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicExchangeRowImpl;

  factory CivicExchangeRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicExchangeRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicExchangeRowTable();

  static const db = CivicExchangeRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicExchangeRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicExchangeRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicExchangeRow',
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
      '__className__': 'CivicExchangeRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicExchangeRowInclude include() {
    return CivicExchangeRowInclude._();
  }

  static CivicExchangeRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    CivicExchangeRowInclude? include,
  }) {
    return CivicExchangeRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicExchangeRowImpl extends CivicExchangeRow {
  _CivicExchangeRowImpl({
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

  /// Returns a shallow copy of this [CivicExchangeRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicExchangeRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicExchangeRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicExchangeRowUpdateTable
    extends _is.UpdateTable<CivicExchangeRowTable> {
  CivicExchangeRowUpdateTable(super.table);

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

class CivicExchangeRowTable extends _is.Table<int?> {
  CivicExchangeRowTable({super.tableRelation})
    : super(tableName: 'civic_exchange') {
    updateTable = CivicExchangeRowUpdateTable(this);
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

  late final CivicExchangeRowUpdateTable updateTable;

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

class CivicExchangeRowInclude extends _is.IncludeObject {
  CivicExchangeRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicExchangeRow.t;
}

class CivicExchangeRowIncludeList extends _is.IncludeList {
  CivicExchangeRowIncludeList._({
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicExchangeRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicExchangeRow.t;
}

class CivicExchangeRowRepository {
  const CivicExchangeRowRepository._();

  /// Returns a list of [CivicExchangeRow]s matching the given query parameters.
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
  Future<List<CivicExchangeRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicExchangeRow>(
      where: where?.call(CivicExchangeRow.t),
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicExchangeRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicExchangeRow.t`.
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
  _ida.Stream<List<CivicExchangeRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicExchangeRow>(
      where: where?.call(CivicExchangeRow.t),
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicExchangeRow] matching the given query parameters.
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
  Future<CivicExchangeRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicExchangeRow>(
      where: where?.call(CivicExchangeRow.t),
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicExchangeRow] by its [id] or null if no such row exists.
  Future<CivicExchangeRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicExchangeRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicExchangeRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicExchangeRow]s will have their `id` fields set.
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
  Future<List<CivicExchangeRow>> insert(
    _is.DatabaseSession session,
    List<CivicExchangeRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicExchangeRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicExchangeRow] and returns the inserted row.
  ///
  /// The returned [CivicExchangeRow] will have its `id` field set.
  Future<CivicExchangeRow> insertRow(
    _is.DatabaseSession session,
    CivicExchangeRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicExchangeRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicExchangeRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicExchangeRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicExchangeRow>> upsert(
    _is.DatabaseSession session,
    List<CivicExchangeRow> rows, {
    required _is.ColumnSelections<CivicExchangeRowTable> conflictColumns,
    _is.ColumnSelections<CivicExchangeRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicExchangeRow>(
      rows,
      conflictColumns: conflictColumns(CivicExchangeRow.t),
      updateColumns: updateColumns?.call(CivicExchangeRow.t),
      updateWhere: updateWhere?.call(CivicExchangeRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicExchangeRow] and returns the resulting row.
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
  /// The returned [CivicExchangeRow] will have its `id` field set.
  Future<CivicExchangeRow?> upsertRow(
    _is.DatabaseSession session,
    CivicExchangeRow row, {
    required _is.ColumnSelections<CivicExchangeRowTable> conflictColumns,
    _is.ColumnSelections<CivicExchangeRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicExchangeRow>(
      row,
      conflictColumns: conflictColumns(CivicExchangeRow.t),
      updateColumns: updateColumns?.call(CivicExchangeRow.t),
      updateWhere: updateWhere?.call(CivicExchangeRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicExchangeRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicExchangeRow>> update(
    _is.DatabaseSession session,
    List<CivicExchangeRow> rows, {
    _is.ColumnSelections<CivicExchangeRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicExchangeRow>(
      rows,
      columns: columns?.call(CivicExchangeRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicExchangeRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicExchangeRow> updateRow(
    _is.DatabaseSession session,
    CivicExchangeRow row, {
    _is.ColumnSelections<CivicExchangeRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicExchangeRow>(
      row,
      columns: columns?.call(CivicExchangeRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicExchangeRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicExchangeRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicExchangeRowUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicExchangeRow>(
      id,
      columnValues: columnValues(CivicExchangeRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicExchangeRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicExchangeRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicExchangeRowUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CivicExchangeRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicExchangeRow>(
      columnValues: columnValues(CivicExchangeRow.t.updateTable),
      where: where(CivicExchangeRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicExchangeRow]s in the list and returns the deleted rows.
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
  Future<List<CivicExchangeRow>> delete(
    _is.DatabaseSession session,
    List<CivicExchangeRow> rows, {
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicExchangeRow>(
      rows,
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicExchangeRow].
  Future<CivicExchangeRow> deleteRow(
    _is.DatabaseSession session,
    CivicExchangeRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicExchangeRow>(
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
  Future<List<CivicExchangeRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicExchangeRowTable> where,
    _is.OrderByBuilder<CivicExchangeRowTable>? orderBy,
    _is.OrderByListBuilder<CivicExchangeRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicExchangeRow>(
      where: where(CivicExchangeRow.t),
      orderBy: orderBy?.call(CivicExchangeRow.t),
      orderByList: orderByList?.call(CivicExchangeRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicExchangeRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicExchangeRow>(
      where: where?.call(CivicExchangeRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicExchangeRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicExchangeRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicExchangeRow>(
      where: where(CivicExchangeRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
