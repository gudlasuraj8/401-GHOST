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

abstract class CivicGroupRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicGroupRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicGroupRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicGroupRowImpl;

  factory CivicGroupRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicGroupRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicGroupRowTable();

  static const db = CivicGroupRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicGroupRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicGroupRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicGroupRow',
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
      '__className__': 'CivicGroupRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicGroupRowInclude include() {
    return CivicGroupRowInclude._();
  }

  static CivicGroupRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicGroupRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    CivicGroupRowInclude? include,
  }) {
    return CivicGroupRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicGroupRowImpl extends CivicGroupRow {
  _CivicGroupRowImpl({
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

  /// Returns a shallow copy of this [CivicGroupRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicGroupRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicGroupRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicGroupRowUpdateTable extends _is.UpdateTable<CivicGroupRowTable> {
  CivicGroupRowUpdateTable(super.table);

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

class CivicGroupRowTable extends _is.Table<int?> {
  CivicGroupRowTable({super.tableRelation}) : super(tableName: 'civic_group') {
    updateTable = CivicGroupRowUpdateTable(this);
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

  late final CivicGroupRowUpdateTable updateTable;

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

class CivicGroupRowInclude extends _is.IncludeObject {
  CivicGroupRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicGroupRow.t;
}

class CivicGroupRowIncludeList extends _is.IncludeList {
  CivicGroupRowIncludeList._({
    _is.WhereExpressionBuilder<CivicGroupRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicGroupRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicGroupRow.t;
}

class CivicGroupRowRepository {
  const CivicGroupRowRepository._();

  /// Returns a list of [CivicGroupRow]s matching the given query parameters.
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
  Future<List<CivicGroupRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicGroupRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicGroupRow>(
      where: where?.call(CivicGroupRow.t),
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicGroupRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicGroupRow.t`.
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
  _ida.Stream<List<CivicGroupRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicGroupRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicGroupRow>(
      where: where?.call(CivicGroupRow.t),
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicGroupRow] matching the given query parameters.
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
  Future<CivicGroupRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicGroupRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicGroupRow>(
      where: where?.call(CivicGroupRow.t),
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicGroupRow] by its [id] or null if no such row exists.
  Future<CivicGroupRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicGroupRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicGroupRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicGroupRow]s will have their `id` fields set.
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
  Future<List<CivicGroupRow>> insert(
    _is.DatabaseSession session,
    List<CivicGroupRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicGroupRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicGroupRow] and returns the inserted row.
  ///
  /// The returned [CivicGroupRow] will have its `id` field set.
  Future<CivicGroupRow> insertRow(
    _is.DatabaseSession session,
    CivicGroupRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicGroupRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicGroupRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicGroupRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicGroupRow>> upsert(
    _is.DatabaseSession session,
    List<CivicGroupRow> rows, {
    required _is.ColumnSelections<CivicGroupRowTable> conflictColumns,
    _is.ColumnSelections<CivicGroupRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicGroupRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicGroupRow>(
      rows,
      conflictColumns: conflictColumns(CivicGroupRow.t),
      updateColumns: updateColumns?.call(CivicGroupRow.t),
      updateWhere: updateWhere?.call(CivicGroupRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicGroupRow] and returns the resulting row.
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
  /// The returned [CivicGroupRow] will have its `id` field set.
  Future<CivicGroupRow?> upsertRow(
    _is.DatabaseSession session,
    CivicGroupRow row, {
    required _is.ColumnSelections<CivicGroupRowTable> conflictColumns,
    _is.ColumnSelections<CivicGroupRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicGroupRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicGroupRow>(
      row,
      conflictColumns: conflictColumns(CivicGroupRow.t),
      updateColumns: updateColumns?.call(CivicGroupRow.t),
      updateWhere: updateWhere?.call(CivicGroupRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicGroupRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicGroupRow>> update(
    _is.DatabaseSession session,
    List<CivicGroupRow> rows, {
    _is.ColumnSelections<CivicGroupRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicGroupRow>(
      rows,
      columns: columns?.call(CivicGroupRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicGroupRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicGroupRow> updateRow(
    _is.DatabaseSession session,
    CivicGroupRow row, {
    _is.ColumnSelections<CivicGroupRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicGroupRow>(
      row,
      columns: columns?.call(CivicGroupRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicGroupRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicGroupRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicGroupRowUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicGroupRow>(
      id,
      columnValues: columnValues(CivicGroupRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicGroupRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicGroupRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicGroupRowUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CivicGroupRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicGroupRow>(
      columnValues: columnValues(CivicGroupRow.t.updateTable),
      where: where(CivicGroupRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicGroupRow]s in the list and returns the deleted rows.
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
  Future<List<CivicGroupRow>> delete(
    _is.DatabaseSession session,
    List<CivicGroupRow> rows, {
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicGroupRow>(
      rows,
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicGroupRow].
  Future<CivicGroupRow> deleteRow(
    _is.DatabaseSession session,
    CivicGroupRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicGroupRow>(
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
  Future<List<CivicGroupRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicGroupRowTable> where,
    _is.OrderByBuilder<CivicGroupRowTable>? orderBy,
    _is.OrderByListBuilder<CivicGroupRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicGroupRow>(
      where: where(CivicGroupRow.t),
      orderBy: orderBy?.call(CivicGroupRow.t),
      orderByList: orderByList?.call(CivicGroupRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicGroupRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicGroupRow>(
      where: where?.call(CivicGroupRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicGroupRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicGroupRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicGroupRow>(
      where: where(CivicGroupRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
