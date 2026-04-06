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

abstract class ProductionLog
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ProductionLog._({
    this.id,
    required this.storeId,
    required this.recipeId,
    required this.quantityProduced,
    this.employeeId,
    this.notes,
    required this.createdAt,
  });

  factory ProductionLog({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue recipeId,
    required double quantityProduced,
    _i1.UuidValue? employeeId,
    String? notes,
    required DateTime createdAt,
  }) = _ProductionLogImpl;

  factory ProductionLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductionLog(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      recipeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['recipeId'],
      ),
      quantityProduced: (jsonSerialization['quantityProduced'] as num)
          .toDouble(),
      employeeId: jsonSerialization['employeeId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['employeeId'],
            ),
      notes: jsonSerialization['notes'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ProductionLogTable();

  static const db = ProductionLogRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue recipeId;

  double quantityProduced;

  _i1.UuidValue? employeeId;

  String? notes;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ProductionLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProductionLog copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? recipeId,
    double? quantityProduced,
    _i1.UuidValue? employeeId,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductionLog',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'recipeId': recipeId.toJson(),
      'quantityProduced': quantityProduced,
      if (employeeId != null) 'employeeId': employeeId?.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductionLog',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'recipeId': recipeId.toJson(),
      'quantityProduced': quantityProduced,
      if (employeeId != null) 'employeeId': employeeId?.toJson(),
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static ProductionLogInclude include() {
    return ProductionLogInclude._();
  }

  static ProductionLogIncludeList includeList({
    _i1.WhereExpressionBuilder<ProductionLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProductionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProductionLogTable>? orderByList,
    ProductionLogInclude? include,
  }) {
    return ProductionLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductionLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ProductionLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductionLogImpl extends ProductionLog {
  _ProductionLogImpl({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue recipeId,
    required double quantityProduced,
    _i1.UuidValue? employeeId,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         storeId: storeId,
         recipeId: recipeId,
         quantityProduced: quantityProduced,
         employeeId: employeeId,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ProductionLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProductionLog copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    _i1.UuidValue? recipeId,
    double? quantityProduced,
    Object? employeeId = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return ProductionLog(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      recipeId: recipeId ?? this.recipeId,
      quantityProduced: quantityProduced ?? this.quantityProduced,
      employeeId: employeeId is _i1.UuidValue? ? employeeId : this.employeeId,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ProductionLogUpdateTable extends _i1.UpdateTable<ProductionLogTable> {
  ProductionLogUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> recipeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.recipeId,
        value,
      );

  _i1.ColumnValue<double, double> quantityProduced(double value) =>
      _i1.ColumnValue(
        table.quantityProduced,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> employeeId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.employeeId,
    value,
  );

  _i1.ColumnValue<String, String> notes(String? value) => _i1.ColumnValue(
    table.notes,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class ProductionLogTable extends _i1.Table<int?> {
  ProductionLogTable({super.tableRelation})
    : super(tableName: 'production_logs') {
    updateTable = ProductionLogUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    recipeId = _i1.ColumnUuid(
      'recipeId',
      this,
    );
    quantityProduced = _i1.ColumnDouble(
      'quantityProduced',
      this,
    );
    employeeId = _i1.ColumnUuid(
      'employeeId',
      this,
    );
    notes = _i1.ColumnString(
      'notes',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ProductionLogUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid recipeId;

  late final _i1.ColumnDouble quantityProduced;

  late final _i1.ColumnUuid employeeId;

  late final _i1.ColumnString notes;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    recipeId,
    quantityProduced,
    employeeId,
    notes,
    createdAt,
  ];
}

class ProductionLogInclude extends _i1.IncludeObject {
  ProductionLogInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ProductionLog.t;
}

class ProductionLogIncludeList extends _i1.IncludeList {
  ProductionLogIncludeList._({
    _i1.WhereExpressionBuilder<ProductionLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ProductionLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ProductionLog.t;
}

class ProductionLogRepository {
  const ProductionLogRepository._();

  /// Returns a list of [ProductionLog]s matching the given query parameters.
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
  Future<List<ProductionLog>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ProductionLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProductionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProductionLogTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ProductionLog>(
      where: where?.call(ProductionLog.t),
      orderBy: orderBy?.call(ProductionLog.t),
      orderByList: orderByList?.call(ProductionLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ProductionLog] matching the given query parameters.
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
  Future<ProductionLog?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ProductionLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<ProductionLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ProductionLogTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ProductionLog>(
      where: where?.call(ProductionLog.t),
      orderBy: orderBy?.call(ProductionLog.t),
      orderByList: orderByList?.call(ProductionLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ProductionLog] by its [id] or null if no such row exists.
  Future<ProductionLog?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ProductionLog>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ProductionLog]s in the list and returns the inserted rows.
  ///
  /// The returned [ProductionLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ProductionLog>> insert(
    _i1.DatabaseSession session,
    List<ProductionLog> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ProductionLog>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ProductionLog] and returns the inserted row.
  ///
  /// The returned [ProductionLog] will have its `id` field set.
  Future<ProductionLog> insertRow(
    _i1.DatabaseSession session,
    ProductionLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ProductionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ProductionLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ProductionLog>> update(
    _i1.DatabaseSession session,
    List<ProductionLog> rows, {
    _i1.ColumnSelections<ProductionLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ProductionLog>(
      rows,
      columns: columns?.call(ProductionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProductionLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ProductionLog> updateRow(
    _i1.DatabaseSession session,
    ProductionLog row, {
    _i1.ColumnSelections<ProductionLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ProductionLog>(
      row,
      columns: columns?.call(ProductionLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ProductionLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ProductionLog?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ProductionLogUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ProductionLog>(
      id,
      columnValues: columnValues(ProductionLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ProductionLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ProductionLog>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ProductionLogUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ProductionLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ProductionLogTable>? orderBy,
    _i1.OrderByListBuilder<ProductionLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ProductionLog>(
      columnValues: columnValues(ProductionLog.t.updateTable),
      where: where(ProductionLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ProductionLog.t),
      orderByList: orderByList?.call(ProductionLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ProductionLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ProductionLog>> delete(
    _i1.DatabaseSession session,
    List<ProductionLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ProductionLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ProductionLog].
  Future<ProductionLog> deleteRow(
    _i1.DatabaseSession session,
    ProductionLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ProductionLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ProductionLog>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ProductionLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ProductionLog>(
      where: where(ProductionLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ProductionLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ProductionLog>(
      where: where?.call(ProductionLog.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ProductionLog] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ProductionLogTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ProductionLog>(
      where: where(ProductionLog.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
