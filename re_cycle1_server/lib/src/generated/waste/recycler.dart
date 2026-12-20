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

abstract class Recycler
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Recycler._({
    this.id,
    required this.organizationName,
    required this.contactPerson,
    required this.email,
    required this.phone,
    required this.address,
    required this.organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) : isVerified = isVerified ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Recycler({
    int? id,
    required String organizationName,
    required String contactPerson,
    required String email,
    required String phone,
    required String address,
    required String organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) = _RecyclerImpl;

  factory Recycler.fromJson(Map<String, dynamic> jsonSerialization) {
    return Recycler(
      id: jsonSerialization['id'] as int?,
      organizationName: jsonSerialization['organizationName'] as String,
      contactPerson: jsonSerialization['contactPerson'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      address: jsonSerialization['address'] as String,
      organizationType: jsonSerialization['organizationType'] as String,
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RecyclerTable();

  static const db = RecyclerRepository._();

  @override
  int? id;

  String organizationName;

  String contactPerson;

  String email;

  String phone;

  String address;

  String organizationType;

  bool isVerified;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Recycler]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Recycler copyWith({
    int? id,
    String? organizationName,
    String? contactPerson,
    String? email,
    String? phone,
    String? address,
    String? organizationType,
    bool? isVerified,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Recycler',
      if (id != null) 'id': id,
      'organizationName': organizationName,
      'contactPerson': contactPerson,
      'email': email,
      'phone': phone,
      'address': address,
      'organizationType': organizationType,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Recycler',
      if (id != null) 'id': id,
      'organizationName': organizationName,
      'contactPerson': contactPerson,
      'email': email,
      'phone': phone,
      'address': address,
      'organizationType': organizationType,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
    };
  }

  static RecyclerInclude include() {
    return RecyclerInclude._();
  }

  static RecyclerIncludeList includeList({
    _is.WhereExpressionBuilder<RecyclerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    RecyclerInclude? include,
  }) {
    return RecyclerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecyclerImpl extends Recycler {
  _RecyclerImpl({
    int? id,
    required String organizationName,
    required String contactPerson,
    required String email,
    required String phone,
    required String address,
    required String organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) : super._(
         id: id,
         organizationName: organizationName,
         contactPerson: contactPerson,
         email: email,
         phone: phone,
         address: address,
         organizationType: organizationType,
         isVerified: isVerified,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Recycler]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Recycler copyWith({
    Object? id = _Undefined,
    String? organizationName,
    String? contactPerson,
    String? email,
    String? phone,
    String? address,
    String? organizationType,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return Recycler(
      id: id is int? ? id : this.id,
      organizationName: organizationName ?? this.organizationName,
      contactPerson: contactPerson ?? this.contactPerson,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      organizationType: organizationType ?? this.organizationType,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RecyclerUpdateTable extends _is.UpdateTable<RecyclerTable> {
  RecyclerUpdateTable(super.table);

  _is.ColumnValue<String, String> organizationName(String value) =>
      _is.ColumnValue(
        table.organizationName,
        value,
      );

  _is.ColumnValue<String, String> contactPerson(String value) =>
      _is.ColumnValue(
        table.contactPerson,
        value,
      );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> address(String value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<String, String> organizationType(String value) =>
      _is.ColumnValue(
        table.organizationType,
        value,
      );

  _is.ColumnValue<bool, bool> isVerified(bool value) => _is.ColumnValue(
    table.isVerified,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RecyclerTable extends _is.Table<int?> {
  RecyclerTable({super.tableRelation}) : super(tableName: 'recyclers') {
    updateTable = RecyclerUpdateTable(this);
    organizationName = _is.ColumnString(
      'organizationName',
      this,
    );
    contactPerson = _is.ColumnString(
      'contactPerson',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    organizationType = _is.ColumnString(
      'organizationType',
      this,
    );
    isVerified = _is.ColumnBool(
      'isVerified',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RecyclerUpdateTable updateTable;

  late final _is.ColumnString organizationName;

  late final _is.ColumnString contactPerson;

  late final _is.ColumnString email;

  late final _is.ColumnString phone;

  late final _is.ColumnString address;

  late final _is.ColumnString organizationType;

  late final _is.ColumnBool isVerified;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    organizationName,
    contactPerson,
    email,
    phone,
    address,
    organizationType,
    isVerified,
    createdAt,
  ];
}

class RecyclerInclude extends _is.IncludeObject {
  RecyclerInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Recycler.t;
}

class RecyclerIncludeList extends _is.IncludeList {
  RecyclerIncludeList._({
    _is.WhereExpressionBuilder<RecyclerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Recycler.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Recycler.t;
}

class RecyclerRepository {
  const RecyclerRepository._();

  /// Returns a list of [Recycler]s matching the given query parameters.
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
  Future<List<Recycler>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecyclerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Recycler>(
      where: where?.call(Recycler.t),
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Recycler]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Recycler.t`.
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
  _ida.Stream<List<Recycler>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecyclerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Recycler>(
      where: where?.call(Recycler.t),
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Recycler] matching the given query parameters.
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
  Future<Recycler?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecyclerTable>? where,
    int? offset,
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Recycler>(
      where: where?.call(Recycler.t),
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Recycler] by its [id] or null if no such row exists.
  Future<Recycler?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Recycler>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Recycler]s in the list and returns the inserted rows.
  ///
  /// The returned [Recycler]s will have their `id` fields set.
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
  Future<List<Recycler>> insert(
    _is.DatabaseSession session,
    List<Recycler> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Recycler>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Recycler] and returns the inserted row.
  ///
  /// The returned [Recycler] will have its `id` field set.
  Future<Recycler> insertRow(
    _is.DatabaseSession session,
    Recycler row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Recycler>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Recycler]s in the list and returns the resulting rows.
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
  /// The returned [Recycler]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Recycler>> upsert(
    _is.DatabaseSession session,
    List<Recycler> rows, {
    required _is.ColumnSelections<RecyclerTable> conflictColumns,
    _is.ColumnSelections<RecyclerTable>? updateColumns,
    _is.WhereExpressionBuilder<RecyclerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Recycler>(
      rows,
      conflictColumns: conflictColumns(Recycler.t),
      updateColumns: updateColumns?.call(Recycler.t),
      updateWhere: updateWhere?.call(Recycler.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Recycler] and returns the resulting row.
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
  /// The returned [Recycler] will have its `id` field set.
  Future<Recycler?> upsertRow(
    _is.DatabaseSession session,
    Recycler row, {
    required _is.ColumnSelections<RecyclerTable> conflictColumns,
    _is.ColumnSelections<RecyclerTable>? updateColumns,
    _is.WhereExpressionBuilder<RecyclerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Recycler>(
      row,
      conflictColumns: conflictColumns(Recycler.t),
      updateColumns: updateColumns?.call(Recycler.t),
      updateWhere: updateWhere?.call(Recycler.t),
      transaction: transaction,
    );
  }

  /// Updates all [Recycler]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Recycler>> update(
    _is.DatabaseSession session,
    List<Recycler> rows, {
    _is.ColumnSelections<RecyclerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Recycler>(
      rows,
      columns: columns?.call(Recycler.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Recycler]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Recycler> updateRow(
    _is.DatabaseSession session,
    Recycler row, {
    _is.ColumnSelections<RecyclerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Recycler>(
      row,
      columns: columns?.call(Recycler.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Recycler] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Recycler?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecyclerUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Recycler>(
      id,
      columnValues: columnValues(Recycler.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Recycler]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Recycler>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecyclerUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RecyclerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Recycler>(
      columnValues: columnValues(Recycler.t.updateTable),
      where: where(Recycler.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Recycler]s in the list and returns the deleted rows.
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
  Future<List<Recycler>> delete(
    _is.DatabaseSession session,
    List<Recycler> rows, {
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Recycler>(
      rows,
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Recycler].
  Future<Recycler> deleteRow(
    _is.DatabaseSession session,
    Recycler row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Recycler>(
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
  Future<List<Recycler>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecyclerTable> where,
    _is.OrderByBuilder<RecyclerTable>? orderBy,
    _is.OrderByListBuilder<RecyclerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Recycler>(
      where: where(Recycler.t),
      orderBy: orderBy?.call(Recycler.t),
      orderByList: orderByList?.call(Recycler.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecyclerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Recycler>(
      where: where?.call(Recycler.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Recycler] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecyclerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Recycler>(
      where: where(Recycler.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
