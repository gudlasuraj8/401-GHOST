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

abstract class CivicUserRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicUserRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicUserRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicUserRowImpl;

  factory CivicUserRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicUserRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicUserRowTable();

  static const db = CivicUserRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicUserRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicUserRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicUserRow',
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
      '__className__': 'CivicUserRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicUserRowInclude include() {
    return CivicUserRowInclude._();
  }

  static CivicUserRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicUserRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    CivicUserRowInclude? include,
  }) {
    return CivicUserRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicUserRowImpl extends CivicUserRow {
  _CivicUserRowImpl({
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

  /// Returns a shallow copy of this [CivicUserRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicUserRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicUserRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicUserRowUpdateTable extends _is.UpdateTable<CivicUserRowTable> {
  CivicUserRowUpdateTable(super.table);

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

class CivicUserRowTable extends _is.Table<int?> {
  CivicUserRowTable({super.tableRelation}) : super(tableName: 'civic_user') {
    updateTable = CivicUserRowUpdateTable(this);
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

  late final CivicUserRowUpdateTable updateTable;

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

class CivicUserRowInclude extends _is.IncludeObject {
  CivicUserRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicUserRow.t;
}

class CivicUserRowIncludeList extends _is.IncludeList {
  CivicUserRowIncludeList._({
    _is.WhereExpressionBuilder<CivicUserRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicUserRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicUserRow.t;
}

class CivicUserRowRepository {
  const CivicUserRowRepository._();

  /// Returns a list of [CivicUserRow]s matching the given query parameters.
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
  Future<List<CivicUserRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicUserRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicUserRow>(
      where: where?.call(CivicUserRow.t),
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicUserRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicUserRow.t`.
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
  _ida.Stream<List<CivicUserRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicUserRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicUserRow>(
      where: where?.call(CivicUserRow.t),
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicUserRow] matching the given query parameters.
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
  Future<CivicUserRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicUserRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicUserRow>(
      where: where?.call(CivicUserRow.t),
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicUserRow] by its [id] or null if no such row exists.
  Future<CivicUserRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicUserRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicUserRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicUserRow]s will have their `id` fields set.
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
  Future<List<CivicUserRow>> insert(
    _is.DatabaseSession session,
    List<CivicUserRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicUserRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicUserRow] and returns the inserted row.
  ///
  /// The returned [CivicUserRow] will have its `id` field set.
  Future<CivicUserRow> insertRow(
    _is.DatabaseSession session,
    CivicUserRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicUserRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicUserRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicUserRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicUserRow>> upsert(
    _is.DatabaseSession session,
    List<CivicUserRow> rows, {
    required _is.ColumnSelections<CivicUserRowTable> conflictColumns,
    _is.ColumnSelections<CivicUserRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicUserRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicUserRow>(
      rows,
      conflictColumns: conflictColumns(CivicUserRow.t),
      updateColumns: updateColumns?.call(CivicUserRow.t),
      updateWhere: updateWhere?.call(CivicUserRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicUserRow] and returns the resulting row.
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
  /// The returned [CivicUserRow] will have its `id` field set.
  Future<CivicUserRow?> upsertRow(
    _is.DatabaseSession session,
    CivicUserRow row, {
    required _is.ColumnSelections<CivicUserRowTable> conflictColumns,
    _is.ColumnSelections<CivicUserRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicUserRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicUserRow>(
      row,
      conflictColumns: conflictColumns(CivicUserRow.t),
      updateColumns: updateColumns?.call(CivicUserRow.t),
      updateWhere: updateWhere?.call(CivicUserRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicUserRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicUserRow>> update(
    _is.DatabaseSession session,
    List<CivicUserRow> rows, {
    _is.ColumnSelections<CivicUserRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicUserRow>(
      rows,
      columns: columns?.call(CivicUserRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicUserRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicUserRow> updateRow(
    _is.DatabaseSession session,
    CivicUserRow row, {
    _is.ColumnSelections<CivicUserRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicUserRow>(
      row,
      columns: columns?.call(CivicUserRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicUserRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicUserRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicUserRowUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicUserRow>(
      id,
      columnValues: columnValues(CivicUserRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicUserRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicUserRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicUserRowUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CivicUserRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicUserRow>(
      columnValues: columnValues(CivicUserRow.t.updateTable),
      where: where(CivicUserRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicUserRow]s in the list and returns the deleted rows.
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
  Future<List<CivicUserRow>> delete(
    _is.DatabaseSession session,
    List<CivicUserRow> rows, {
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicUserRow>(
      rows,
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicUserRow].
  Future<CivicUserRow> deleteRow(
    _is.DatabaseSession session,
    CivicUserRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicUserRow>(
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
  Future<List<CivicUserRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicUserRowTable> where,
    _is.OrderByBuilder<CivicUserRowTable>? orderBy,
    _is.OrderByListBuilder<CivicUserRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicUserRow>(
      where: where(CivicUserRow.t),
      orderBy: orderBy?.call(CivicUserRow.t),
      orderByList: orderByList?.call(CivicUserRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicUserRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicUserRow>(
      where: where?.call(CivicUserRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicUserRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicUserRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicUserRow>(
      where: where(CivicUserRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
