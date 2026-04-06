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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class KdsRouting
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  KdsRouting._({
    this.id,
    required this.storeId,
    required this.categoryId,
    String? station,
    required this.createdAt,
  }) : station = station ?? 'kitchen';

  factory KdsRouting({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue categoryId,
    String? station,
    required DateTime createdAt,
  }) = _KdsRoutingImpl;

  factory KdsRouting.fromJson(Map<String, dynamic> jsonSerialization) {
    return KdsRouting(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      categoryId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['categoryId'],
      ),
      station: jsonSerialization['station'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = KdsRoutingTable();

  static const db = KdsRoutingRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue categoryId;

  String station;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [KdsRouting]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  KdsRouting copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? categoryId,
    String? station,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KdsRouting',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'categoryId': categoryId.toJson(),
      'station': station,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'KdsRouting',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'categoryId': categoryId.toJson(),
      'station': station,
      'createdAt': createdAt.toJson(),
    };
  }

  static KdsRoutingInclude include() {
    return KdsRoutingInclude._();
  }

  static KdsRoutingIncludeList includeList({
    _i1.WhereExpressionBuilder<KdsRoutingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KdsRoutingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KdsRoutingTable>? orderByList,
    KdsRoutingInclude? include,
  }) {
    return KdsRoutingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KdsRouting.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(KdsRouting.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KdsRoutingImpl extends KdsRouting {
  _KdsRoutingImpl({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue categoryId,
    String? station,
    required DateTime createdAt,
  }) : super._(
         id: id,
         storeId: storeId,
         categoryId: categoryId,
         station: station,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [KdsRouting]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  KdsRouting copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    _i1.UuidValue? categoryId,
    String? station,
    DateTime? createdAt,
  }) {
    return KdsRouting(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      categoryId: categoryId ?? this.categoryId,
      station: station ?? this.station,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class KdsRoutingUpdateTable extends _i1.UpdateTable<KdsRoutingTable> {
  KdsRoutingUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> categoryId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.categoryId,
    value,
  );

  _i1.ColumnValue<String, String> station(String value) => _i1.ColumnValue(
    table.station,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class KdsRoutingTable extends _i1.Table<int?> {
  KdsRoutingTable({super.tableRelation}) : super(tableName: 'kds_routing') {
    updateTable = KdsRoutingUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    categoryId = _i1.ColumnUuid(
      'categoryId',
      this,
    );
    station = _i1.ColumnString(
      'station',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final KdsRoutingUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid categoryId;

  late final _i1.ColumnString station;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    categoryId,
    station,
    createdAt,
  ];
}

class KdsRoutingInclude extends _i1.IncludeObject {
  KdsRoutingInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => KdsRouting.t;
}

class KdsRoutingIncludeList extends _i1.IncludeList {
  KdsRoutingIncludeList._({
    _i1.WhereExpressionBuilder<KdsRoutingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(KdsRouting.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => KdsRouting.t;
}

class KdsRoutingRepository {
  const KdsRoutingRepository._();

  /// Returns a list of [KdsRouting]s matching the given query parameters.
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
  Future<List<KdsRouting>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<KdsRoutingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KdsRoutingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KdsRoutingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<KdsRouting>(
      where: where?.call(KdsRouting.t),
      orderBy: orderBy?.call(KdsRouting.t),
      orderByList: orderByList?.call(KdsRouting.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [KdsRouting] matching the given query parameters.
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
  Future<KdsRouting?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<KdsRoutingTable>? where,
    int? offset,
    _i1.OrderByBuilder<KdsRoutingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KdsRoutingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<KdsRouting>(
      where: where?.call(KdsRouting.t),
      orderBy: orderBy?.call(KdsRouting.t),
      orderByList: orderByList?.call(KdsRouting.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [KdsRouting] by its [id] or null if no such row exists.
  Future<KdsRouting?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<KdsRouting>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [KdsRouting]s in the list and returns the inserted rows.
  ///
  /// The returned [KdsRouting]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<KdsRouting>> insert(
    _i1.DatabaseSession session,
    List<KdsRouting> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<KdsRouting>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [KdsRouting] and returns the inserted row.
  ///
  /// The returned [KdsRouting] will have its `id` field set.
  Future<KdsRouting> insertRow(
    _i1.DatabaseSession session,
    KdsRouting row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<KdsRouting>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [KdsRouting]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<KdsRouting>> update(
    _i1.DatabaseSession session,
    List<KdsRouting> rows, {
    _i1.ColumnSelections<KdsRoutingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<KdsRouting>(
      rows,
      columns: columns?.call(KdsRouting.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KdsRouting]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<KdsRouting> updateRow(
    _i1.DatabaseSession session,
    KdsRouting row, {
    _i1.ColumnSelections<KdsRoutingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<KdsRouting>(
      row,
      columns: columns?.call(KdsRouting.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KdsRouting] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<KdsRouting?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<KdsRoutingUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<KdsRouting>(
      id,
      columnValues: columnValues(KdsRouting.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [KdsRouting]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<KdsRouting>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<KdsRoutingUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<KdsRoutingTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KdsRoutingTable>? orderBy,
    _i1.OrderByListBuilder<KdsRoutingTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<KdsRouting>(
      columnValues: columnValues(KdsRouting.t.updateTable),
      where: where(KdsRouting.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KdsRouting.t),
      orderByList: orderByList?.call(KdsRouting.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [KdsRouting]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<KdsRouting>> delete(
    _i1.DatabaseSession session,
    List<KdsRouting> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<KdsRouting>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [KdsRouting].
  Future<KdsRouting> deleteRow(
    _i1.DatabaseSession session,
    KdsRouting row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<KdsRouting>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<KdsRouting>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<KdsRoutingTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<KdsRouting>(
      where: where(KdsRouting.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<KdsRoutingTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<KdsRouting>(
      where: where?.call(KdsRouting.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [KdsRouting] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<KdsRoutingTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<KdsRouting>(
      where: where(KdsRouting.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
