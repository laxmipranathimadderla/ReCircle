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

abstract class Waste implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Waste._({
    this.id,
    required this.siteName,
    required this.wasteType,
    required this.quantity,
    required this.unit,
    this.description,
    this.imageUrl,
    String? status,
    this.uploadedBy,
    DateTime? createdAt,
  }) : status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now();

  factory Waste({
    int? id,
    required String siteName,
    required String wasteType,
    required double quantity,
    required String unit,
    String? description,
    String? imageUrl,
    String? status,
    String? uploadedBy,
    DateTime? createdAt,
  }) = _WasteImpl;

  factory Waste.fromJson(Map<String, dynamic> jsonSerialization) {
    return Waste(
      id: jsonSerialization['id'] as int?,
      siteName: jsonSerialization['siteName'] as String,
      wasteType: jsonSerialization['wasteType'] as String,
      quantity: (jsonSerialization['quantity'] as num).toDouble(),
      unit: jsonSerialization['unit'] as String,
      description: jsonSerialization['description'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: jsonSerialization['status'] as String?,
      uploadedBy: jsonSerialization['uploadedBy'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = WasteTable();

  static const db = WasteRepository._();

  @override
  int? id;

  String siteName;

  String wasteType;

  double quantity;

  String unit;

  String? description;

  String? imageUrl;

  String status;

  String? uploadedBy;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Waste]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Waste copyWith({
    int? id,
    String? siteName,
    String? wasteType,
    double? quantity,
    String? unit,
    String? description,
    String? imageUrl,
    String? status,
    String? uploadedBy,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Waste',
      if (id != null) 'id': id,
      'siteName': siteName,
      'wasteType': wasteType,
      'quantity': quantity,
      'unit': unit,
      if (description != null) 'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status,
      if (uploadedBy != null) 'uploadedBy': uploadedBy,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Waste',
      if (id != null) 'id': id,
      'siteName': siteName,
      'wasteType': wasteType,
      'quantity': quantity,
      'unit': unit,
      if (description != null) 'description': description,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status,
      if (uploadedBy != null) 'uploadedBy': uploadedBy,
      'createdAt': createdAt.toJson(),
    };
  }

  static WasteInclude include() {
    return WasteInclude._();
  }

  static WasteIncludeList includeList({
    _is.WhereExpressionBuilder<WasteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    WasteInclude? include,
  }) {
    return WasteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WasteImpl extends Waste {
  _WasteImpl({
    int? id,
    required String siteName,
    required String wasteType,
    required double quantity,
    required String unit,
    String? description,
    String? imageUrl,
    String? status,
    String? uploadedBy,
    DateTime? createdAt,
  }) : super._(
         id: id,
         siteName: siteName,
         wasteType: wasteType,
         quantity: quantity,
         unit: unit,
         description: description,
         imageUrl: imageUrl,
         status: status,
         uploadedBy: uploadedBy,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Waste]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Waste copyWith({
    Object? id = _Undefined,
    String? siteName,
    String? wasteType,
    double? quantity,
    String? unit,
    Object? description = _Undefined,
    Object? imageUrl = _Undefined,
    String? status,
    Object? uploadedBy = _Undefined,
    DateTime? createdAt,
  }) {
    return Waste(
      id: id is int? ? id : this.id,
      siteName: siteName ?? this.siteName,
      wasteType: wasteType ?? this.wasteType,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      description: description is String? ? description : this.description,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      uploadedBy: uploadedBy is String? ? uploadedBy : this.uploadedBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WasteUpdateTable extends _is.UpdateTable<WasteTable> {
  WasteUpdateTable(super.table);

  _is.ColumnValue<String, String> siteName(String value) => _is.ColumnValue(
    table.siteName,
    value,
  );

  _is.ColumnValue<String, String> wasteType(String value) => _is.ColumnValue(
    table.wasteType,
    value,
  );

  _is.ColumnValue<double, double> quantity(double value) => _is.ColumnValue(
    table.quantity,
    value,
  );

  _is.ColumnValue<String, String> unit(String value) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> uploadedBy(String? value) => _is.ColumnValue(
    table.uploadedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class WasteTable extends _is.Table<int?> {
  WasteTable({super.tableRelation}) : super(tableName: 'wastes') {
    updateTable = WasteUpdateTable(this);
    siteName = _is.ColumnString(
      'siteName',
      this,
    );
    wasteType = _is.ColumnString(
      'wasteType',
      this,
    );
    quantity = _is.ColumnDouble(
      'quantity',
      this,
    );
    unit = _is.ColumnString(
      'unit',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    uploadedBy = _is.ColumnString(
      'uploadedBy',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final WasteUpdateTable updateTable;

  late final _is.ColumnString siteName;

  late final _is.ColumnString wasteType;

  late final _is.ColumnDouble quantity;

  late final _is.ColumnString unit;

  late final _is.ColumnString description;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString status;

  late final _is.ColumnString uploadedBy;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    siteName,
    wasteType,
    quantity,
    unit,
    description,
    imageUrl,
    status,
    uploadedBy,
    createdAt,
  ];
}

class WasteInclude extends _is.IncludeObject {
  WasteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Waste.t;
}

class WasteIncludeList extends _is.IncludeList {
  WasteIncludeList._({
    _is.WhereExpressionBuilder<WasteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Waste.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Waste.t;
}

class WasteRepository {
  const WasteRepository._();

  /// Returns a list of [Waste]s matching the given query parameters.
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
  Future<List<Waste>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Waste>(
      where: where?.call(Waste.t),
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Waste]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Waste.t`.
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
  _ida.Stream<List<Waste>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Waste>(
      where: where?.call(Waste.t),
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Waste] matching the given query parameters.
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
  Future<Waste?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteTable>? where,
    int? offset,
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Waste>(
      where: where?.call(Waste.t),
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Waste] by its [id] or null if no such row exists.
  Future<Waste?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Waste>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Waste]s in the list and returns the inserted rows.
  ///
  /// The returned [Waste]s will have their `id` fields set.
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
  Future<List<Waste>> insert(
    _is.DatabaseSession session,
    List<Waste> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Waste>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Waste] and returns the inserted row.
  ///
  /// The returned [Waste] will have its `id` field set.
  Future<Waste> insertRow(
    _is.DatabaseSession session,
    Waste row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Waste>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Waste]s in the list and returns the resulting rows.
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
  /// The returned [Waste]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Waste>> upsert(
    _is.DatabaseSession session,
    List<Waste> rows, {
    required _is.ColumnSelections<WasteTable> conflictColumns,
    _is.ColumnSelections<WasteTable>? updateColumns,
    _is.WhereExpressionBuilder<WasteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Waste>(
      rows,
      conflictColumns: conflictColumns(Waste.t),
      updateColumns: updateColumns?.call(Waste.t),
      updateWhere: updateWhere?.call(Waste.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Waste] and returns the resulting row.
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
  /// The returned [Waste] will have its `id` field set.
  Future<Waste?> upsertRow(
    _is.DatabaseSession session,
    Waste row, {
    required _is.ColumnSelections<WasteTable> conflictColumns,
    _is.ColumnSelections<WasteTable>? updateColumns,
    _is.WhereExpressionBuilder<WasteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Waste>(
      row,
      conflictColumns: conflictColumns(Waste.t),
      updateColumns: updateColumns?.call(Waste.t),
      updateWhere: updateWhere?.call(Waste.t),
      transaction: transaction,
    );
  }

  /// Updates all [Waste]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Waste>> update(
    _is.DatabaseSession session,
    List<Waste> rows, {
    _is.ColumnSelections<WasteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Waste>(
      rows,
      columns: columns?.call(Waste.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Waste]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Waste> updateRow(
    _is.DatabaseSession session,
    Waste row, {
    _is.ColumnSelections<WasteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Waste>(
      row,
      columns: columns?.call(Waste.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Waste] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Waste?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<WasteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Waste>(
      id,
      columnValues: columnValues(Waste.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Waste]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Waste>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WasteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WasteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Waste>(
      columnValues: columnValues(Waste.t.updateTable),
      where: where(Waste.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Waste]s in the list and returns the deleted rows.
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
  Future<List<Waste>> delete(
    _is.DatabaseSession session,
    List<Waste> rows, {
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Waste>(
      rows,
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Waste].
  Future<Waste> deleteRow(
    _is.DatabaseSession session,
    Waste row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Waste>(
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
  Future<List<Waste>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WasteTable> where,
    _is.OrderByBuilder<WasteTable>? orderBy,
    _is.OrderByListBuilder<WasteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Waste>(
      where: where(Waste.t),
      orderBy: orderBy?.call(Waste.t),
      orderByList: orderByList?.call(Waste.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Waste>(
      where: where?.call(Waste.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Waste] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WasteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Waste>(
      where: where(Waste.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
