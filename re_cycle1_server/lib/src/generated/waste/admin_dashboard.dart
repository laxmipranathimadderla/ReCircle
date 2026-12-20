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

abstract class AdminDashboard
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AdminDashboard._({
    this.id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) : totalWasteReports = totalWasteReports ?? 0,
       totalMarketplaceListings = totalMarketplaceListings ?? 0,
       totalRecyclers = totalRecyclers ?? 0,
       totalDustReadings = totalDustReadings ?? 0,
       lastUpdated = lastUpdated ?? DateTime.now();

  factory AdminDashboard({
    int? id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) = _AdminDashboardImpl;

  factory AdminDashboard.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminDashboard(
      id: jsonSerialization['id'] as int?,
      totalWasteReports: jsonSerialization['totalWasteReports'] as int?,
      totalMarketplaceListings:
          jsonSerialization['totalMarketplaceListings'] as int?,
      totalRecyclers: jsonSerialization['totalRecyclers'] as int?,
      totalDustReadings: jsonSerialization['totalDustReadings'] as int?,
      lastUpdated: jsonSerialization['lastUpdated'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastUpdated'],
            ),
    );
  }

  static final t = AdminDashboardTable();

  static const db = AdminDashboardRepository._();

  @override
  int? id;

  int totalWasteReports;

  int totalMarketplaceListings;

  int totalRecyclers;

  int totalDustReadings;

  DateTime lastUpdated;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AdminDashboard]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AdminDashboard copyWith({
    int? id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminDashboard',
      if (id != null) 'id': id,
      'totalWasteReports': totalWasteReports,
      'totalMarketplaceListings': totalMarketplaceListings,
      'totalRecyclers': totalRecyclers,
      'totalDustReadings': totalDustReadings,
      'lastUpdated': lastUpdated.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminDashboard',
      if (id != null) 'id': id,
      'totalWasteReports': totalWasteReports,
      'totalMarketplaceListings': totalMarketplaceListings,
      'totalRecyclers': totalRecyclers,
      'totalDustReadings': totalDustReadings,
      'lastUpdated': lastUpdated.toJson(),
    };
  }

  static AdminDashboardInclude include() {
    return AdminDashboardInclude._();
  }

  static AdminDashboardIncludeList includeList({
    _is.WhereExpressionBuilder<AdminDashboardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    AdminDashboardInclude? include,
  }) {
    return AdminDashboardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminDashboardImpl extends AdminDashboard {
  _AdminDashboardImpl({
    int? id,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) : super._(
         id: id,
         totalWasteReports: totalWasteReports,
         totalMarketplaceListings: totalMarketplaceListings,
         totalRecyclers: totalRecyclers,
         totalDustReadings: totalDustReadings,
         lastUpdated: lastUpdated,
       );

  /// Returns a shallow copy of this [AdminDashboard]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AdminDashboard copyWith({
    Object? id = _Undefined,
    int? totalWasteReports,
    int? totalMarketplaceListings,
    int? totalRecyclers,
    int? totalDustReadings,
    DateTime? lastUpdated,
  }) {
    return AdminDashboard(
      id: id is int? ? id : this.id,
      totalWasteReports: totalWasteReports ?? this.totalWasteReports,
      totalMarketplaceListings:
          totalMarketplaceListings ?? this.totalMarketplaceListings,
      totalRecyclers: totalRecyclers ?? this.totalRecyclers,
      totalDustReadings: totalDustReadings ?? this.totalDustReadings,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class AdminDashboardUpdateTable extends _is.UpdateTable<AdminDashboardTable> {
  AdminDashboardUpdateTable(super.table);

  _is.ColumnValue<int, int> totalWasteReports(int value) => _is.ColumnValue(
    table.totalWasteReports,
    value,
  );

  _is.ColumnValue<int, int> totalMarketplaceListings(int value) =>
      _is.ColumnValue(
        table.totalMarketplaceListings,
        value,
      );

  _is.ColumnValue<int, int> totalRecyclers(int value) => _is.ColumnValue(
    table.totalRecyclers,
    value,
  );

  _is.ColumnValue<int, int> totalDustReadings(int value) => _is.ColumnValue(
    table.totalDustReadings,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastUpdated(DateTime value) =>
      _is.ColumnValue(
        table.lastUpdated,
        value,
      );
}

class AdminDashboardTable extends _is.Table<int?> {
  AdminDashboardTable({super.tableRelation})
    : super(tableName: 'admin_dashboard') {
    updateTable = AdminDashboardUpdateTable(this);
    totalWasteReports = _is.ColumnInt(
      'totalWasteReports',
      this,
      hasDefault: true,
    );
    totalMarketplaceListings = _is.ColumnInt(
      'totalMarketplaceListings',
      this,
      hasDefault: true,
    );
    totalRecyclers = _is.ColumnInt(
      'totalRecyclers',
      this,
      hasDefault: true,
    );
    totalDustReadings = _is.ColumnInt(
      'totalDustReadings',
      this,
      hasDefault: true,
    );
    lastUpdated = _is.ColumnDateTime(
      'lastUpdated',
      this,
      hasDefault: true,
    );
  }

  late final AdminDashboardUpdateTable updateTable;

  late final _is.ColumnInt totalWasteReports;

  late final _is.ColumnInt totalMarketplaceListings;

  late final _is.ColumnInt totalRecyclers;

  late final _is.ColumnInt totalDustReadings;

  late final _is.ColumnDateTime lastUpdated;

  @override
  List<_is.Column> get columns => [
    id,
    totalWasteReports,
    totalMarketplaceListings,
    totalRecyclers,
    totalDustReadings,
    lastUpdated,
  ];
}

class AdminDashboardInclude extends _is.IncludeObject {
  AdminDashboardInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AdminDashboard.t;
}

class AdminDashboardIncludeList extends _is.IncludeList {
  AdminDashboardIncludeList._({
    _is.WhereExpressionBuilder<AdminDashboardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AdminDashboard.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AdminDashboard.t;
}

class AdminDashboardRepository {
  const AdminDashboardRepository._();

  /// Returns a list of [AdminDashboard]s matching the given query parameters.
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
  Future<List<AdminDashboard>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminDashboardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AdminDashboard>(
      where: where?.call(AdminDashboard.t),
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AdminDashboard]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AdminDashboard.t`.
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
  _ida.Stream<List<AdminDashboard>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminDashboardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AdminDashboard>(
      where: where?.call(AdminDashboard.t),
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AdminDashboard] matching the given query parameters.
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
  Future<AdminDashboard?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminDashboardTable>? where,
    int? offset,
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AdminDashboard>(
      where: where?.call(AdminDashboard.t),
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AdminDashboard] by its [id] or null if no such row exists.
  Future<AdminDashboard?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AdminDashboard>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AdminDashboard]s in the list and returns the inserted rows.
  ///
  /// The returned [AdminDashboard]s will have their `id` fields set.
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
  Future<List<AdminDashboard>> insert(
    _is.DatabaseSession session,
    List<AdminDashboard> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AdminDashboard>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AdminDashboard] and returns the inserted row.
  ///
  /// The returned [AdminDashboard] will have its `id` field set.
  Future<AdminDashboard> insertRow(
    _is.DatabaseSession session,
    AdminDashboard row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AdminDashboard>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AdminDashboard]s in the list and returns the resulting rows.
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
  /// The returned [AdminDashboard]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminDashboard>> upsert(
    _is.DatabaseSession session,
    List<AdminDashboard> rows, {
    required _is.ColumnSelections<AdminDashboardTable> conflictColumns,
    _is.ColumnSelections<AdminDashboardTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminDashboardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AdminDashboard>(
      rows,
      conflictColumns: conflictColumns(AdminDashboard.t),
      updateColumns: updateColumns?.call(AdminDashboard.t),
      updateWhere: updateWhere?.call(AdminDashboard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AdminDashboard] and returns the resulting row.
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
  /// The returned [AdminDashboard] will have its `id` field set.
  Future<AdminDashboard?> upsertRow(
    _is.DatabaseSession session,
    AdminDashboard row, {
    required _is.ColumnSelections<AdminDashboardTable> conflictColumns,
    _is.ColumnSelections<AdminDashboardTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminDashboardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AdminDashboard>(
      row,
      conflictColumns: conflictColumns(AdminDashboard.t),
      updateColumns: updateColumns?.call(AdminDashboard.t),
      updateWhere: updateWhere?.call(AdminDashboard.t),
      transaction: transaction,
    );
  }

  /// Updates all [AdminDashboard]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminDashboard>> update(
    _is.DatabaseSession session,
    List<AdminDashboard> rows, {
    _is.ColumnSelections<AdminDashboardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AdminDashboard>(
      rows,
      columns: columns?.call(AdminDashboard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AdminDashboard]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AdminDashboard> updateRow(
    _is.DatabaseSession session,
    AdminDashboard row, {
    _is.ColumnSelections<AdminDashboardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AdminDashboard>(
      row,
      columns: columns?.call(AdminDashboard.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AdminDashboard] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AdminDashboard?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AdminDashboardUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AdminDashboard>(
      id,
      columnValues: columnValues(AdminDashboard.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AdminDashboard]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminDashboard>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AdminDashboardUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AdminDashboardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AdminDashboard>(
      columnValues: columnValues(AdminDashboard.t.updateTable),
      where: where(AdminDashboard.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AdminDashboard]s in the list and returns the deleted rows.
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
  Future<List<AdminDashboard>> delete(
    _is.DatabaseSession session,
    List<AdminDashboard> rows, {
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AdminDashboard>(
      rows,
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AdminDashboard].
  Future<AdminDashboard> deleteRow(
    _is.DatabaseSession session,
    AdminDashboard row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AdminDashboard>(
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
  Future<List<AdminDashboard>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminDashboardTable> where,
    _is.OrderByBuilder<AdminDashboardTable>? orderBy,
    _is.OrderByListBuilder<AdminDashboardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AdminDashboard>(
      where: where(AdminDashboard.t),
      orderBy: orderBy?.call(AdminDashboard.t),
      orderByList: orderByList?.call(AdminDashboard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminDashboardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AdminDashboard>(
      where: where?.call(AdminDashboard.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AdminDashboard] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminDashboardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AdminDashboard>(
      where: where(AdminDashboard.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
