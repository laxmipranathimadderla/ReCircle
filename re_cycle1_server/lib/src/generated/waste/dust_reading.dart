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

abstract class DustReading
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DustReading._({
    this.id,
    required this.siteName,
    required this.pm25,
    required this.pm10,
    required this.temperature,
    required this.humidity,
    required this.airQualityStatus,
    DateTime? recordedAt,
  }) : recordedAt = recordedAt ?? DateTime.now();

  factory DustReading({
    int? id,
    required String siteName,
    required double pm25,
    required double pm10,
    required double temperature,
    required double humidity,
    required String airQualityStatus,
    DateTime? recordedAt,
  }) = _DustReadingImpl;

  factory DustReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return DustReading(
      id: jsonSerialization['id'] as int?,
      siteName: jsonSerialization['siteName'] as String,
      pm25: (jsonSerialization['pm25'] as num).toDouble(),
      pm10: (jsonSerialization['pm10'] as num).toDouble(),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      humidity: (jsonSerialization['humidity'] as num).toDouble(),
      airQualityStatus: jsonSerialization['airQualityStatus'] as String,
      recordedAt: jsonSerialization['recordedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['recordedAt']),
    );
  }

  static final t = DustReadingTable();

  static const db = DustReadingRepository._();

  @override
  int? id;

  String siteName;

  double pm25;

  double pm10;

  double temperature;

  double humidity;

  String airQualityStatus;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DustReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DustReading copyWith({
    int? id,
    String? siteName,
    double? pm25,
    double? pm10,
    double? temperature,
    double? humidity,
    String? airQualityStatus,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DustReading',
      if (id != null) 'id': id,
      'siteName': siteName,
      'pm25': pm25,
      'pm10': pm10,
      'temperature': temperature,
      'humidity': humidity,
      'airQualityStatus': airQualityStatus,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DustReading',
      if (id != null) 'id': id,
      'siteName': siteName,
      'pm25': pm25,
      'pm10': pm10,
      'temperature': temperature,
      'humidity': humidity,
      'airQualityStatus': airQualityStatus,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static DustReadingInclude include() {
    return DustReadingInclude._();
  }

  static DustReadingIncludeList includeList({
    _is.WhereExpressionBuilder<DustReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    DustReadingInclude? include,
  }) {
    return DustReadingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DustReadingImpl extends DustReading {
  _DustReadingImpl({
    int? id,
    required String siteName,
    required double pm25,
    required double pm10,
    required double temperature,
    required double humidity,
    required String airQualityStatus,
    DateTime? recordedAt,
  }) : super._(
         id: id,
         siteName: siteName,
         pm25: pm25,
         pm10: pm10,
         temperature: temperature,
         humidity: humidity,
         airQualityStatus: airQualityStatus,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [DustReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DustReading copyWith({
    Object? id = _Undefined,
    String? siteName,
    double? pm25,
    double? pm10,
    double? temperature,
    double? humidity,
    String? airQualityStatus,
    DateTime? recordedAt,
  }) {
    return DustReading(
      id: id is int? ? id : this.id,
      siteName: siteName ?? this.siteName,
      pm25: pm25 ?? this.pm25,
      pm10: pm10 ?? this.pm10,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
      airQualityStatus: airQualityStatus ?? this.airQualityStatus,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class DustReadingUpdateTable extends _is.UpdateTable<DustReadingTable> {
  DustReadingUpdateTable(super.table);

  _is.ColumnValue<String, String> siteName(String value) => _is.ColumnValue(
    table.siteName,
    value,
  );

  _is.ColumnValue<double, double> pm25(double value) => _is.ColumnValue(
    table.pm25,
    value,
  );

  _is.ColumnValue<double, double> pm10(double value) => _is.ColumnValue(
    table.pm10,
    value,
  );

  _is.ColumnValue<double, double> temperature(double value) => _is.ColumnValue(
    table.temperature,
    value,
  );

  _is.ColumnValue<double, double> humidity(double value) => _is.ColumnValue(
    table.humidity,
    value,
  );

  _is.ColumnValue<String, String> airQualityStatus(String value) =>
      _is.ColumnValue(
        table.airQualityStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class DustReadingTable extends _is.Table<int?> {
  DustReadingTable({super.tableRelation}) : super(tableName: 'dust_readings') {
    updateTable = DustReadingUpdateTable(this);
    siteName = _is.ColumnString(
      'siteName',
      this,
    );
    pm25 = _is.ColumnDouble(
      'pm25',
      this,
    );
    pm10 = _is.ColumnDouble(
      'pm10',
      this,
    );
    temperature = _is.ColumnDouble(
      'temperature',
      this,
    );
    humidity = _is.ColumnDouble(
      'humidity',
      this,
    );
    airQualityStatus = _is.ColumnString(
      'airQualityStatus',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
      hasDefault: true,
    );
  }

  late final DustReadingUpdateTable updateTable;

  late final _is.ColumnString siteName;

  late final _is.ColumnDouble pm25;

  late final _is.ColumnDouble pm10;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnDouble humidity;

  late final _is.ColumnString airQualityStatus;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    siteName,
    pm25,
    pm10,
    temperature,
    humidity,
    airQualityStatus,
    recordedAt,
  ];
}

class DustReadingInclude extends _is.IncludeObject {
  DustReadingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DustReading.t;
}

class DustReadingIncludeList extends _is.IncludeList {
  DustReadingIncludeList._({
    _is.WhereExpressionBuilder<DustReadingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DustReading.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DustReading.t;
}

class DustReadingRepository {
  const DustReadingRepository._();

  /// Returns a list of [DustReading]s matching the given query parameters.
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
  Future<List<DustReading>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DustReading>(
      where: where?.call(DustReading.t),
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DustReading]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DustReading.t`.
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
  _ida.Stream<List<DustReading>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustReadingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DustReading>(
      where: where?.call(DustReading.t),
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DustReading] matching the given query parameters.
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
  Future<DustReading?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustReadingTable>? where,
    int? offset,
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DustReading>(
      where: where?.call(DustReading.t),
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DustReading] by its [id] or null if no such row exists.
  Future<DustReading?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DustReading>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DustReading]s in the list and returns the inserted rows.
  ///
  /// The returned [DustReading]s will have their `id` fields set.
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
  Future<List<DustReading>> insert(
    _is.DatabaseSession session,
    List<DustReading> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DustReading>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DustReading] and returns the inserted row.
  ///
  /// The returned [DustReading] will have its `id` field set.
  Future<DustReading> insertRow(
    _is.DatabaseSession session,
    DustReading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DustReading>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DustReading]s in the list and returns the resulting rows.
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
  /// The returned [DustReading]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DustReading>> upsert(
    _is.DatabaseSession session,
    List<DustReading> rows, {
    required _is.ColumnSelections<DustReadingTable> conflictColumns,
    _is.ColumnSelections<DustReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<DustReadingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DustReading>(
      rows,
      conflictColumns: conflictColumns(DustReading.t),
      updateColumns: updateColumns?.call(DustReading.t),
      updateWhere: updateWhere?.call(DustReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DustReading] and returns the resulting row.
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
  /// The returned [DustReading] will have its `id` field set.
  Future<DustReading?> upsertRow(
    _is.DatabaseSession session,
    DustReading row, {
    required _is.ColumnSelections<DustReadingTable> conflictColumns,
    _is.ColumnSelections<DustReadingTable>? updateColumns,
    _is.WhereExpressionBuilder<DustReadingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DustReading>(
      row,
      conflictColumns: conflictColumns(DustReading.t),
      updateColumns: updateColumns?.call(DustReading.t),
      updateWhere: updateWhere?.call(DustReading.t),
      transaction: transaction,
    );
  }

  /// Updates all [DustReading]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DustReading>> update(
    _is.DatabaseSession session,
    List<DustReading> rows, {
    _is.ColumnSelections<DustReadingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DustReading>(
      rows,
      columns: columns?.call(DustReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DustReading]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DustReading> updateRow(
    _is.DatabaseSession session,
    DustReading row, {
    _is.ColumnSelections<DustReadingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DustReading>(
      row,
      columns: columns?.call(DustReading.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DustReading] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DustReading?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DustReadingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DustReading>(
      id,
      columnValues: columnValues(DustReading.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DustReading]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DustReading>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DustReadingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DustReadingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DustReading>(
      columnValues: columnValues(DustReading.t.updateTable),
      where: where(DustReading.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DustReading]s in the list and returns the deleted rows.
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
  Future<List<DustReading>> delete(
    _is.DatabaseSession session,
    List<DustReading> rows, {
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DustReading>(
      rows,
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DustReading].
  Future<DustReading> deleteRow(
    _is.DatabaseSession session,
    DustReading row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DustReading>(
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
  Future<List<DustReading>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DustReadingTable> where,
    _is.OrderByBuilder<DustReadingTable>? orderBy,
    _is.OrderByListBuilder<DustReadingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DustReading>(
      where: where(DustReading.t),
      orderBy: orderBy?.call(DustReading.t),
      orderByList: orderByList?.call(DustReading.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustReadingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DustReading>(
      where: where?.call(DustReading.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DustReading] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DustReadingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DustReading>(
      where: where(DustReading.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
