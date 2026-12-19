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

abstract class CivicEventRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicEventRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicEventRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicEventRowImpl;

  factory CivicEventRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicEventRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicEventRowTable();

  static const db = CivicEventRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicEventRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicEventRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicEventRow',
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
      '__className__': 'CivicEventRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicEventRowInclude include() {
    return CivicEventRowInclude._();
  }

  static CivicEventRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicEventRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    CivicEventRowInclude? include,
  }) {
    return CivicEventRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicEventRowImpl extends CivicEventRow {
  _CivicEventRowImpl({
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

  /// Returns a shallow copy of this [CivicEventRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicEventRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicEventRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicEventRowUpdateTable extends _is.UpdateTable<CivicEventRowTable> {
  CivicEventRowUpdateTable(super.table);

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

class CivicEventRowTable extends _is.Table<int?> {
  CivicEventRowTable({super.tableRelation}) : super(tableName: 'civic_event') {
    updateTable = CivicEventRowUpdateTable(this);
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

  late final CivicEventRowUpdateTable updateTable;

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

class CivicEventRowInclude extends _is.IncludeObject {
  CivicEventRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicEventRow.t;
}

class CivicEventRowIncludeList extends _is.IncludeList {
  CivicEventRowIncludeList._({
    _is.WhereExpressionBuilder<CivicEventRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicEventRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicEventRow.t;
}

class CivicEventRowRepository {
  const CivicEventRowRepository._();

  /// Returns a list of [CivicEventRow]s matching the given query parameters.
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
  Future<List<CivicEventRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicEventRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicEventRow>(
      where: where?.call(CivicEventRow.t),
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicEventRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicEventRow.t`.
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
  _ida.Stream<List<CivicEventRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicEventRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicEventRow>(
      where: where?.call(CivicEventRow.t),
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicEventRow] matching the given query parameters.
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
  Future<CivicEventRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicEventRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicEventRow>(
      where: where?.call(CivicEventRow.t),
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicEventRow] by its [id] or null if no such row exists.
  Future<CivicEventRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicEventRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicEventRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicEventRow]s will have their `id` fields set.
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
  Future<List<CivicEventRow>> insert(
    _is.DatabaseSession session,
    List<CivicEventRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicEventRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicEventRow] and returns the inserted row.
  ///
  /// The returned [CivicEventRow] will have its `id` field set.
  Future<CivicEventRow> insertRow(
    _is.DatabaseSession session,
    CivicEventRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicEventRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicEventRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicEventRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicEventRow>> upsert(
    _is.DatabaseSession session,
    List<CivicEventRow> rows, {
    required _is.ColumnSelections<CivicEventRowTable> conflictColumns,
    _is.ColumnSelections<CivicEventRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicEventRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicEventRow>(
      rows,
      conflictColumns: conflictColumns(CivicEventRow.t),
      updateColumns: updateColumns?.call(CivicEventRow.t),
      updateWhere: updateWhere?.call(CivicEventRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicEventRow] and returns the resulting row.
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
  /// The returned [CivicEventRow] will have its `id` field set.
  Future<CivicEventRow?> upsertRow(
    _is.DatabaseSession session,
    CivicEventRow row, {
    required _is.ColumnSelections<CivicEventRowTable> conflictColumns,
    _is.ColumnSelections<CivicEventRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicEventRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicEventRow>(
      row,
      conflictColumns: conflictColumns(CivicEventRow.t),
      updateColumns: updateColumns?.call(CivicEventRow.t),
      updateWhere: updateWhere?.call(CivicEventRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicEventRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicEventRow>> update(
    _is.DatabaseSession session,
    List<CivicEventRow> rows, {
    _is.ColumnSelections<CivicEventRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicEventRow>(
      rows,
      columns: columns?.call(CivicEventRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicEventRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicEventRow> updateRow(
    _is.DatabaseSession session,
    CivicEventRow row, {
    _is.ColumnSelections<CivicEventRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicEventRow>(
      row,
      columns: columns?.call(CivicEventRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicEventRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicEventRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicEventRowUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicEventRow>(
      id,
      columnValues: columnValues(CivicEventRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicEventRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicEventRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicEventRowUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CivicEventRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicEventRow>(
      columnValues: columnValues(CivicEventRow.t.updateTable),
      where: where(CivicEventRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicEventRow]s in the list and returns the deleted rows.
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
  Future<List<CivicEventRow>> delete(
    _is.DatabaseSession session,
    List<CivicEventRow> rows, {
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicEventRow>(
      rows,
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicEventRow].
  Future<CivicEventRow> deleteRow(
    _is.DatabaseSession session,
    CivicEventRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicEventRow>(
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
  Future<List<CivicEventRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicEventRowTable> where,
    _is.OrderByBuilder<CivicEventRowTable>? orderBy,
    _is.OrderByListBuilder<CivicEventRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicEventRow>(
      where: where(CivicEventRow.t),
      orderBy: orderBy?.call(CivicEventRow.t),
      orderByList: orderByList?.call(CivicEventRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicEventRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicEventRow>(
      where: where?.call(CivicEventRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicEventRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicEventRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicEventRow>(
      where: where(CivicEventRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
