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

abstract class CivicAuthorityRow
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CivicAuthorityRow._({
    this.id,
    required this.recordkey,
    required this.owner,
    required this.payload,
    required this.created,
  });

  factory CivicAuthorityRow({
    int? id,
    required String recordkey,
    required String owner,
    required String payload,
    required DateTime created,
  }) = _CivicAuthorityRowImpl;

  factory CivicAuthorityRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return CivicAuthorityRow(
      id: jsonSerialization['id'] as int?,
      recordkey: jsonSerialization['recordkey'] as String,
      owner: jsonSerialization['owner'] as String,
      payload: jsonSerialization['payload'] as String,
      created: _is.DateTimeJsonExtension.fromJson(jsonSerialization['created']),
    );
  }

  static final t = CivicAuthorityRowTable();

  static const db = CivicAuthorityRowRepository._();

  @override
  int? id;

  String recordkey;

  String owner;

  String payload;

  DateTime created;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CivicAuthorityRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CivicAuthorityRow copyWith({
    int? id,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CivicAuthorityRow',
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
      '__className__': 'CivicAuthorityRow',
      if (id != null) 'id': id,
      'recordkey': recordkey,
      'owner': owner,
      'payload': payload,
      'created': created.toJson(),
    };
  }

  static CivicAuthorityRowInclude include() {
    return CivicAuthorityRowInclude._();
  }

  static CivicAuthorityRowIncludeList includeList({
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    CivicAuthorityRowInclude? include,
  }) {
    return CivicAuthorityRowIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CivicAuthorityRowImpl extends CivicAuthorityRow {
  _CivicAuthorityRowImpl({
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

  /// Returns a shallow copy of this [CivicAuthorityRow]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CivicAuthorityRow copyWith({
    Object? id = _Undefined,
    String? recordkey,
    String? owner,
    String? payload,
    DateTime? created,
  }) {
    return CivicAuthorityRow(
      id: id is int? ? id : this.id,
      recordkey: recordkey ?? this.recordkey,
      owner: owner ?? this.owner,
      payload: payload ?? this.payload,
      created: created ?? this.created,
    );
  }
}

class CivicAuthorityRowUpdateTable
    extends _is.UpdateTable<CivicAuthorityRowTable> {
  CivicAuthorityRowUpdateTable(super.table);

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

class CivicAuthorityRowTable extends _is.Table<int?> {
  CivicAuthorityRowTable({super.tableRelation})
    : super(tableName: 'civic_authority') {
    updateTable = CivicAuthorityRowUpdateTable(this);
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

  late final CivicAuthorityRowUpdateTable updateTable;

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

class CivicAuthorityRowInclude extends _is.IncludeObject {
  CivicAuthorityRowInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CivicAuthorityRow.t;
}

class CivicAuthorityRowIncludeList extends _is.IncludeList {
  CivicAuthorityRowIncludeList._({
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CivicAuthorityRow.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CivicAuthorityRow.t;
}

class CivicAuthorityRowRepository {
  const CivicAuthorityRowRepository._();

  /// Returns a list of [CivicAuthorityRow]s matching the given query parameters.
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
  Future<List<CivicAuthorityRow>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CivicAuthorityRow>(
      where: where?.call(CivicAuthorityRow.t),
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CivicAuthorityRow]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CivicAuthorityRow.t`.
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
  _ida.Stream<List<CivicAuthorityRow>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CivicAuthorityRow>(
      where: where?.call(CivicAuthorityRow.t),
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CivicAuthorityRow] matching the given query parameters.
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
  Future<CivicAuthorityRow?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? where,
    int? offset,
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CivicAuthorityRow>(
      where: where?.call(CivicAuthorityRow.t),
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CivicAuthorityRow] by its [id] or null if no such row exists.
  Future<CivicAuthorityRow?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CivicAuthorityRow>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CivicAuthorityRow]s in the list and returns the inserted rows.
  ///
  /// The returned [CivicAuthorityRow]s will have their `id` fields set.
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
  Future<List<CivicAuthorityRow>> insert(
    _is.DatabaseSession session,
    List<CivicAuthorityRow> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CivicAuthorityRow>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CivicAuthorityRow] and returns the inserted row.
  ///
  /// The returned [CivicAuthorityRow] will have its `id` field set.
  Future<CivicAuthorityRow> insertRow(
    _is.DatabaseSession session,
    CivicAuthorityRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CivicAuthorityRow>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CivicAuthorityRow]s in the list and returns the resulting rows.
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
  /// The returned [CivicAuthorityRow]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicAuthorityRow>> upsert(
    _is.DatabaseSession session,
    List<CivicAuthorityRow> rows, {
    required _is.ColumnSelections<CivicAuthorityRowTable> conflictColumns,
    _is.ColumnSelections<CivicAuthorityRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CivicAuthorityRow>(
      rows,
      conflictColumns: conflictColumns(CivicAuthorityRow.t),
      updateColumns: updateColumns?.call(CivicAuthorityRow.t),
      updateWhere: updateWhere?.call(CivicAuthorityRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CivicAuthorityRow] and returns the resulting row.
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
  /// The returned [CivicAuthorityRow] will have its `id` field set.
  Future<CivicAuthorityRow?> upsertRow(
    _is.DatabaseSession session,
    CivicAuthorityRow row, {
    required _is.ColumnSelections<CivicAuthorityRowTable> conflictColumns,
    _is.ColumnSelections<CivicAuthorityRowTable>? updateColumns,
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CivicAuthorityRow>(
      row,
      conflictColumns: conflictColumns(CivicAuthorityRow.t),
      updateColumns: updateColumns?.call(CivicAuthorityRow.t),
      updateWhere: updateWhere?.call(CivicAuthorityRow.t),
      transaction: transaction,
    );
  }

  /// Updates all [CivicAuthorityRow]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicAuthorityRow>> update(
    _is.DatabaseSession session,
    List<CivicAuthorityRow> rows, {
    _is.ColumnSelections<CivicAuthorityRowTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CivicAuthorityRow>(
      rows,
      columns: columns?.call(CivicAuthorityRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CivicAuthorityRow]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CivicAuthorityRow> updateRow(
    _is.DatabaseSession session,
    CivicAuthorityRow row, {
    _is.ColumnSelections<CivicAuthorityRowTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CivicAuthorityRow>(
      row,
      columns: columns?.call(CivicAuthorityRow.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CivicAuthorityRow] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CivicAuthorityRow?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CivicAuthorityRowUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CivicAuthorityRow>(
      id,
      columnValues: columnValues(CivicAuthorityRow.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CivicAuthorityRow]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CivicAuthorityRow>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CivicAuthorityRowUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CivicAuthorityRowTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CivicAuthorityRow>(
      columnValues: columnValues(CivicAuthorityRow.t.updateTable),
      where: where(CivicAuthorityRow.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CivicAuthorityRow]s in the list and returns the deleted rows.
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
  Future<List<CivicAuthorityRow>> delete(
    _is.DatabaseSession session,
    List<CivicAuthorityRow> rows, {
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CivicAuthorityRow>(
      rows,
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CivicAuthorityRow].
  Future<CivicAuthorityRow> deleteRow(
    _is.DatabaseSession session,
    CivicAuthorityRow row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CivicAuthorityRow>(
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
  Future<List<CivicAuthorityRow>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicAuthorityRowTable> where,
    _is.OrderByBuilder<CivicAuthorityRowTable>? orderBy,
    _is.OrderByListBuilder<CivicAuthorityRowTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CivicAuthorityRow>(
      where: where(CivicAuthorityRow.t),
      orderBy: orderBy?.call(CivicAuthorityRow.t),
      orderByList: orderByList?.call(CivicAuthorityRow.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CivicAuthorityRowTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CivicAuthorityRow>(
      where: where?.call(CivicAuthorityRow.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CivicAuthorityRow] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CivicAuthorityRowTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CivicAuthorityRow>(
      where: where(CivicAuthorityRow.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
