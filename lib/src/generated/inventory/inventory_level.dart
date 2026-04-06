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

abstract class InventoryLevel
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  InventoryLevel._({
    this.id,
    required this.itemId,
    this.variantId,
    required this.storeId,
    double? quantity,
    this.lowStockThreshold,
    required this.updatedAt,
  }) : quantity = quantity ?? 0.0;

  factory InventoryLevel({
    int? id,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    required _i1.UuidValue storeId,
    double? quantity,
    double? lowStockThreshold,
    required DateTime updatedAt,
  }) = _InventoryLevelImpl;

  factory InventoryLevel.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryLevel(
      id: jsonSerialization['id'] as int?,
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      variantId: jsonSerialization['variantId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['variantId']),
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      quantity: (jsonSerialization['quantity'] as num?)?.toDouble(),
      lowStockThreshold: (jsonSerialization['lowStockThreshold'] as num?)
          ?.toDouble(),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = InventoryLevelTable();

  static const db = InventoryLevelRepository._();

  @override
  int? id;

  _i1.UuidValue itemId;

  _i1.UuidValue? variantId;

  _i1.UuidValue storeId;

  double quantity;

  double? lowStockThreshold;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [InventoryLevel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  InventoryLevel copyWith({
    int? id,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    _i1.UuidValue? storeId,
    double? quantity,
    double? lowStockThreshold,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryLevel',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'storeId': storeId.toJson(),
      'quantity': quantity,
      if (lowStockThreshold != null) 'lowStockThreshold': lowStockThreshold,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryLevel',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'storeId': storeId.toJson(),
      'quantity': quantity,
      if (lowStockThreshold != null) 'lowStockThreshold': lowStockThreshold,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static InventoryLevelInclude include() {
    return InventoryLevelInclude._();
  }

  static InventoryLevelIncludeList includeList({
    _i1.WhereExpressionBuilder<InventoryLevelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryLevelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryLevelTable>? orderByList,
    InventoryLevelInclude? include,
  }) {
    return InventoryLevelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryLevel.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(InventoryLevel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryLevelImpl extends InventoryLevel {
  _InventoryLevelImpl({
    int? id,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    required _i1.UuidValue storeId,
    double? quantity,
    double? lowStockThreshold,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         itemId: itemId,
         variantId: variantId,
         storeId: storeId,
         quantity: quantity,
         lowStockThreshold: lowStockThreshold,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [InventoryLevel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  InventoryLevel copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? itemId,
    Object? variantId = _Undefined,
    _i1.UuidValue? storeId,
    double? quantity,
    Object? lowStockThreshold = _Undefined,
    DateTime? updatedAt,
  }) {
    return InventoryLevel(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      storeId: storeId ?? this.storeId,
      quantity: quantity ?? this.quantity,
      lowStockThreshold: lowStockThreshold is double?
          ? lowStockThreshold
          : this.lowStockThreshold,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class InventoryLevelUpdateTable extends _i1.UpdateTable<InventoryLevelTable> {
  InventoryLevelUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> itemId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.itemId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> variantId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.variantId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<double, double> quantity(double value) => _i1.ColumnValue(
    table.quantity,
    value,
  );

  _i1.ColumnValue<double, double> lowStockThreshold(double? value) =>
      _i1.ColumnValue(
        table.lowStockThreshold,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class InventoryLevelTable extends _i1.Table<int?> {
  InventoryLevelTable({super.tableRelation})
    : super(tableName: 'inventory_levels') {
    updateTable = InventoryLevelUpdateTable(this);
    itemId = _i1.ColumnUuid(
      'itemId',
      this,
    );
    variantId = _i1.ColumnUuid(
      'variantId',
      this,
    );
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    quantity = _i1.ColumnDouble(
      'quantity',
      this,
      hasDefault: true,
    );
    lowStockThreshold = _i1.ColumnDouble(
      'lowStockThreshold',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final InventoryLevelUpdateTable updateTable;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnDouble quantity;

  late final _i1.ColumnDouble lowStockThreshold;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    itemId,
    variantId,
    storeId,
    quantity,
    lowStockThreshold,
    updatedAt,
  ];
}

class InventoryLevelInclude extends _i1.IncludeObject {
  InventoryLevelInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => InventoryLevel.t;
}

class InventoryLevelIncludeList extends _i1.IncludeList {
  InventoryLevelIncludeList._({
    _i1.WhereExpressionBuilder<InventoryLevelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InventoryLevel.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => InventoryLevel.t;
}

class InventoryLevelRepository {
  const InventoryLevelRepository._();

  /// Returns a list of [InventoryLevel]s matching the given query parameters.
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
  Future<List<InventoryLevel>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryLevelTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryLevelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryLevelTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InventoryLevel>(
      where: where?.call(InventoryLevel.t),
      orderBy: orderBy?.call(InventoryLevel.t),
      orderByList: orderByList?.call(InventoryLevel.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [InventoryLevel] matching the given query parameters.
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
  Future<InventoryLevel?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryLevelTable>? where,
    int? offset,
    _i1.OrderByBuilder<InventoryLevelTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryLevelTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InventoryLevel>(
      where: where?.call(InventoryLevel.t),
      orderBy: orderBy?.call(InventoryLevel.t),
      orderByList: orderByList?.call(InventoryLevel.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InventoryLevel] by its [id] or null if no such row exists.
  Future<InventoryLevel?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InventoryLevel>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InventoryLevel]s in the list and returns the inserted rows.
  ///
  /// The returned [InventoryLevel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<InventoryLevel>> insert(
    _i1.DatabaseSession session,
    List<InventoryLevel> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<InventoryLevel>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [InventoryLevel] and returns the inserted row.
  ///
  /// The returned [InventoryLevel] will have its `id` field set.
  Future<InventoryLevel> insertRow(
    _i1.DatabaseSession session,
    InventoryLevel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<InventoryLevel>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [InventoryLevel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<InventoryLevel>> update(
    _i1.DatabaseSession session,
    List<InventoryLevel> rows, {
    _i1.ColumnSelections<InventoryLevelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<InventoryLevel>(
      rows,
      columns: columns?.call(InventoryLevel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryLevel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InventoryLevel> updateRow(
    _i1.DatabaseSession session,
    InventoryLevel row, {
    _i1.ColumnSelections<InventoryLevelTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<InventoryLevel>(
      row,
      columns: columns?.call(InventoryLevel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryLevel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InventoryLevel?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<InventoryLevelUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<InventoryLevel>(
      id,
      columnValues: columnValues(InventoryLevel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryLevel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<InventoryLevel>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<InventoryLevelUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<InventoryLevelTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryLevelTable>? orderBy,
    _i1.OrderByListBuilder<InventoryLevelTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<InventoryLevel>(
      columnValues: columnValues(InventoryLevel.t.updateTable),
      where: where(InventoryLevel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryLevel.t),
      orderByList: orderByList?.call(InventoryLevel.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [InventoryLevel]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<InventoryLevel>> delete(
    _i1.DatabaseSession session,
    List<InventoryLevel> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<InventoryLevel>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [InventoryLevel].
  Future<InventoryLevel> deleteRow(
    _i1.DatabaseSession session,
    InventoryLevel row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InventoryLevel>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<InventoryLevel>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InventoryLevelTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<InventoryLevel>(
      where: where(InventoryLevel.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryLevelTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<InventoryLevel>(
      where: where?.call(InventoryLevel.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InventoryLevel] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InventoryLevelTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InventoryLevel>(
      where: where(InventoryLevel.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
