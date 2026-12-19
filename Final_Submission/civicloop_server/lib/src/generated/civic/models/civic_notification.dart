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

abstract class CivicNotificationRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicNotificationRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicNotificationRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicNotificationRowImpl;

  factory CivicNotificationRow.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CivicNotificationRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicNotificationRowTable();

  static const db = CivicNotificationRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicNotificationRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicNotificationRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicNotificationRow',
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
      '__className__': 'CivicNotificationRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicNotificationRowInclude include() {
    return CivicNotificationRowInclude._();
  }

  static CivicNotificationRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    CivicNotificationRowInclude? include,
  }) {
    return CivicNotificationRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicNotificationRowImpl extends CivicNotificationRow {
  _CivicNotificationRowImpl({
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

  /// Returns a shallow copy of this [CivicNotificationRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicNotificationRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicNotificationRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicNotificationRowUpdateTable
    extends _is.UpdateTable<CivicNotificationRowTable> {
  CivicNotificationRowUpdateTable(super.table);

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

class CivicNotificationRowTable extends _is.Table<int?> {
  CivicNotificationRowTable({super.tableRelation})
    : super(tableName: 'civic_notification') {
    updateTable = CivicNotificationRowUpdateTable(this);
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

  late final CivicNotificationRowUpdateTable updateTable;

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

class CivicNotificationRowInclude extends _is.IncludeObject {
  CivicNotificationRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicNotificationRow.t;
}

class CivicNotificationRowIncludeList extends _is.IncludeList {
  CivicNotificationRowIncludeList._({
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicNotificationRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicNotificationRow.t;
}

class CivicNotificationRowRepository {
  const CivicNotificationRowRepository._();

  /// Returns a list of [CivicNotificationRow]s matching the given query parameters.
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
  Future<List<CivicNotificationRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicNotificationRow>(
      where: where?.call(CivicNotificationRow.t),
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicNotificationRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicNotificationRow.t`.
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
  _ida.Stream<List<CivicNotificationRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicNotificationRow>(
      where: where?.call(CivicNotificationRow.t),
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicNotificationRow] matching the given query parameters.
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
  Future<CivicNotificationRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicNotificationRow>(
      where: where?.call(CivicNotificationRow.t),
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicNotificationRow] by its [id] or null if no such row exists.
  Future<CivicNotificationRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicNotificationRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicNotificationRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicNotificationRow]s will have their `id` fields set.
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
  Future<List<CivicNotificationRow>> insert(
    _is.DatabaseSession session,
    List<CivicNotificationRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicNotificationRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicNotificationRow] and returns the inserted row.
  ///
  /// The returned [CivicNotificationRow] will have its `id` field set.
  Future<CivicNotificationRow> insertRow(
    _is.DatabaseSession session,
    CivicNotificationRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicNotificationRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicNotificationRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicNotificationRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicNotificationRow>> upsert(
    _is.DatabaseSession session,
    List<CivicNotificationRow> rows, {
    required _is.ColumnSelections<CivicNotificationRowTable> conflictColumns,
    _is.ColumnSelections<CivicNotificationRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicNotificationRow>(
      rows,
      conflictColumns: conflictColumns(CivicNotificationRow.t),
      updateColumns: updateColumns?.call(CivicNotificationRow.t),
      updateWhere: updateWhere?.call(CivicNotificationRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicNotificationRow] and returns the resulting row.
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
  /// The returned [CivicNotificationRow] will have its `id` field set.
  Future<CivicNotificationRow?> upsertRow(
    _is.DatabaseSession session,
    CivicNotificationRow row, {
    required _is.ColumnSelections<CivicNotificationRowTable> conflictColumns,
    _is.ColumnSelections<CivicNotificationRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicNotificationRow>(
      row,
      conflictColumns: conflictColumns(CivicNotificationRow.t),
      updateColumns: updateColumns?.call(CivicNotificationRow.t),
      updateWhere: updateWhere?.call(CivicNotificationRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicNotificationRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicNotificationRow>> update(
    _is.DatabaseSession session,
    List<CivicNotificationRow> rows, {
    _is.ColumnSelections<CivicNotificationRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicNotificationRow>(
      rows,
      columns: columns?.call(CivicNotificationRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicNotificationRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicNotificationRow> updateRow(
    _is.DatabaseSession session,
    CivicNotificationRow row, {
    _is.ColumnSelections<CivicNotificationRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicNotificationRow>(
      row,
      columns: columns?.call(CivicNotificationRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicNotificationRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicNotificationRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicNotificationRowUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicNotificationRow>(
      id,
      columnValues: columnValues(CivicNotificationRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicNotificationRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicNotificationRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicNotificationRowUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CivicNotificationRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicNotificationRow>(
      columnValues: columnValues(CivicNotificationRow.t.updateTable),
      where: where(CivicNotificationRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicNotificationRow]s in the list and returns the deleted rows.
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
  Future<List<CivicNotificationRow>> delete(
    _is.DatabaseSession session,
    List<CivicNotificationRow> rows, {
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicNotificationRow>(
      rows,
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicNotificationRow].
  Future<CivicNotificationRow> deleteRow(
    _is.DatabaseSession session,
    CivicNotificationRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicNotificationRow>(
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
  Future<List<CivicNotificationRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicNotificationRowTable> where,
    _is.OrderByBuilder<CivicNotificationRowTable>? orderBy,
    _is.OrderByListBuilder<CivicNotificationRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicNotificationRow>(
      where: where(CivicNotificationRow.t),
      orderBy: orderBy?.call(CivicNotificationRow.t),
      orderByList: orderByList?.call(CivicNotificationRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicNotificationRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicNotificationRow>(
      where: where?.call(CivicNotificationRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicNotificationRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicNotificationRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicNotificationRow>(
      where: where(CivicNotificationRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
