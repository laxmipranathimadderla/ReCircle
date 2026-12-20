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

abstract class Marketplace
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Marketplace._({
    this.id,
    required this.wasteId,
    required this.sellerId,
    this.buyerId,
    required this.price,
    this.description,
    String? status,
    DateTime? createdAt,
  }) : status = status ?? 'available',
       createdAt = createdAt ?? DateTime.now();

  factory Marketplace({
    int? id,
    required int wasteId,
    required String sellerId,
    String? buyerId,
    required double price,
    String? description,
    String? status,
    DateTime? createdAt,
  }) = _MarketplaceImpl;

  factory Marketplace.fromJson(Map<String, dynamic> jsonSerialization) {
    return Marketplace(
      id: jsonSerialization['id'] as int?,
      wasteId: jsonSerialization['wasteId'] as int,
      sellerId: jsonSerialization['sellerId'] as String,
      buyerId: jsonSerialization['buyerId'] as String?,
      price: (jsonSerialization['price'] as num).toDouble(),
      description: jsonSerialization['description'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = MarketplaceTable();

  static const db = MarketplaceRepository._();

  @override
  int? id;

  int wasteId;

  String sellerId;

  String? buyerId;

  double price;

  String? description;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Marketplace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Marketplace copyWith({
    int? id,
    int? wasteId,
    String? sellerId,
    String? buyerId,
    double? price,
    String? description,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Marketplace',
      if (id != null) 'id': id,
      'wasteId': wasteId,
      'sellerId': sellerId,
      if (buyerId != null) 'buyerId': buyerId,
      'price': price,
      if (description != null) 'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Marketplace',
      if (id != null) 'id': id,
      'wasteId': wasteId,
      'sellerId': sellerId,
      if (buyerId != null) 'buyerId': buyerId,
      'price': price,
      if (description != null) 'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static MarketplaceInclude include() {
    return MarketplaceInclude._();
  }

  static MarketplaceIncludeList includeList({
    _is.WhereExpressionBuilder<MarketplaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    MarketplaceInclude? include,
  }) {
    return MarketplaceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MarketplaceImpl extends Marketplace {
  _MarketplaceImpl({
    int? id,
    required int wasteId,
    required String sellerId,
    String? buyerId,
    required double price,
    String? description,
    String? status,
    DateTime? createdAt,
  }) : super._(
         id: id,
         wasteId: wasteId,
         sellerId: sellerId,
         buyerId: buyerId,
         price: price,
         description: description,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Marketplace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Marketplace copyWith({
    Object? id = _Undefined,
    int? wasteId,
    String? sellerId,
    Object? buyerId = _Undefined,
    double? price,
    Object? description = _Undefined,
    String? status,
    DateTime? createdAt,
  }) {
    return Marketplace(
      id: id is int? ? id : this.id,
      wasteId: wasteId ?? this.wasteId,
      sellerId: sellerId ?? this.sellerId,
      buyerId: buyerId is String? ? buyerId : this.buyerId,
      price: price ?? this.price,
      description: description is String? ? description : this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class MarketplaceUpdateTable extends _is.UpdateTable<MarketplaceTable> {
  MarketplaceUpdateTable(super.table);

  _is.ColumnValue<int, int> wasteId(int value) => _is.ColumnValue(
    table.wasteId,
    value,
  );

  _is.ColumnValue<String, String> sellerId(String value) => _is.ColumnValue(
    table.sellerId,
    value,
  );

  _is.ColumnValue<String, String> buyerId(String? value) => _is.ColumnValue(
    table.buyerId,
    value,
  );

  _is.ColumnValue<double, double> price(double value) => _is.ColumnValue(
    table.price,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class MarketplaceTable extends _is.Table<int?> {
  MarketplaceTable({super.tableRelation}) : super(tableName: 'marketplace') {
    updateTable = MarketplaceUpdateTable(this);
    wasteId = _is.ColumnInt(
      'wasteId',
      this,
    );
    sellerId = _is.ColumnString(
      'sellerId',
      this,
    );
    buyerId = _is.ColumnString(
      'buyerId',
      this,
    );
    price = _is.ColumnDouble(
      'price',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final MarketplaceUpdateTable updateTable;

  late final _is.ColumnInt wasteId;

  late final _is.ColumnString sellerId;

  late final _is.ColumnString buyerId;

  late final _is.ColumnDouble price;

  late final _is.ColumnString description;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    wasteId,
    sellerId,
    buyerId,
    price,
    description,
    status,
    createdAt,
  ];
}

class MarketplaceInclude extends _is.IncludeObject {
  MarketplaceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Marketplace.t;
}

class MarketplaceIncludeList extends _is.IncludeList {
  MarketplaceIncludeList._({
    _is.WhereExpressionBuilder<MarketplaceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Marketplace.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Marketplace.t;
}

class MarketplaceRepository {
  const MarketplaceRepository._();

  /// Returns a list of [Marketplace]s matching the given query parameters.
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
  Future<List<Marketplace>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Marketplace>(
      where: where?.call(Marketplace.t),
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Marketplace]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Marketplace.t`.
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
  _ida.Stream<List<Marketplace>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Marketplace>(
      where: where?.call(Marketplace.t),
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Marketplace] matching the given query parameters.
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
  Future<Marketplace?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceTable>? where,
    int? offset,
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Marketplace>(
      where: where?.call(Marketplace.t),
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Marketplace] by its [id] or null if no such row exists.
  Future<Marketplace?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Marketplace>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Marketplace]s in the list and returns the inserted rows.
  ///
  /// The returned [Marketplace]s will have their `id` fields set.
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
  Future<List<Marketplace>> insert(
    _is.DatabaseSession session,
    List<Marketplace> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Marketplace>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Marketplace] and returns the inserted row.
  ///
  /// The returned [Marketplace] will have its `id` field set.
  Future<Marketplace> insertRow(
    _is.DatabaseSession session,
    Marketplace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Marketplace>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Marketplace]s in the list and returns the resulting rows.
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
  /// The returned [Marketplace]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Marketplace>> upsert(
    _is.DatabaseSession session,
    List<Marketplace> rows, {
    required _is.ColumnSelections<MarketplaceTable> conflictColumns,
    _is.ColumnSelections<MarketplaceTable>? updateColumns,
    _is.WhereExpressionBuilder<MarketplaceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Marketplace>(
      rows,
      conflictColumns: conflictColumns(Marketplace.t),
      updateColumns: updateColumns?.call(Marketplace.t),
      updateWhere: updateWhere?.call(Marketplace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Marketplace] and returns the resulting row.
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
  /// The returned [Marketplace] will have its `id` field set.
  Future<Marketplace?> upsertRow(
    _is.DatabaseSession session,
    Marketplace row, {
    required _is.ColumnSelections<MarketplaceTable> conflictColumns,
    _is.ColumnSelections<MarketplaceTable>? updateColumns,
    _is.WhereExpressionBuilder<MarketplaceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Marketplace>(
      row,
      conflictColumns: conflictColumns(Marketplace.t),
      updateColumns: updateColumns?.call(Marketplace.t),
      updateWhere: updateWhere?.call(Marketplace.t),
      transaction: transaction,
    );
  }

  /// Updates all [Marketplace]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Marketplace>> update(
    _is.DatabaseSession session,
    List<Marketplace> rows, {
    _is.ColumnSelections<MarketplaceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Marketplace>(
      rows,
      columns: columns?.call(Marketplace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Marketplace]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Marketplace> updateRow(
    _is.DatabaseSession session,
    Marketplace row, {
    _is.ColumnSelections<MarketplaceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Marketplace>(
      row,
      columns: columns?.call(Marketplace.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Marketplace] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Marketplace?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MarketplaceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Marketplace>(
      id,
      columnValues: columnValues(Marketplace.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Marketplace]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Marketplace>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MarketplaceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MarketplaceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Marketplace>(
      columnValues: columnValues(Marketplace.t.updateTable),
      where: where(Marketplace.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Marketplace]s in the list and returns the deleted rows.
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
  Future<List<Marketplace>> delete(
    _is.DatabaseSession session,
    List<Marketplace> rows, {
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Marketplace>(
      rows,
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Marketplace].
  Future<Marketplace> deleteRow(
    _is.DatabaseSession session,
    Marketplace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Marketplace>(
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
  Future<List<Marketplace>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MarketplaceTable> where,
    _is.OrderByBuilder<MarketplaceTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Marketplace>(
      where: where(Marketplace.t),
      orderBy: orderBy?.call(Marketplace.t),
      orderByList: orderByList?.call(Marketplace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Marketplace>(
      where: where?.call(Marketplace.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Marketplace] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MarketplaceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Marketplace>(
      where: where(Marketplace.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
