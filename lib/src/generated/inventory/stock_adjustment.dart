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

abstract class StockAdjustment
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StockAdjustment._({
    this.id,
    required this.storeId,
    required this.itemId,
    this.variantId,
    required this.quantityChange,
    this.reason,
    this.employeeId,
    required this.createdAt,
  });

  factory StockAdjustment({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    required double quantityChange,
    String? reason,
    _i1.UuidValue? employeeId,
    required DateTime createdAt,
  }) = _StockAdjustmentImpl;

  factory StockAdjustment.fromJson(Map<String, dynamic> jsonSerialization) {
    return StockAdjustment(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      variantId: jsonSerialization['variantId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['variantId']),
      quantityChange: (jsonSerialization['quantityChange'] as num).toDouble(),
      reason: jsonSerialization['reason'] as String?,
      employeeId: jsonSerialization['employeeId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['employeeId'],
            ),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StockAdjustmentTable();

  static const db = StockAdjustmentRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue itemId;

  _i1.UuidValue? variantId;

  double quantityChange;

  String? reason;

  _i1.UuidValue? employeeId;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StockAdjustment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StockAdjustment copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    double? quantityChange,
    String? reason,
    _i1.UuidValue? employeeId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StockAdjustment',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'quantityChange': quantityChange,
      if (reason != null) 'reason': reason,
      if (employeeId != null) 'employeeId': employeeId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StockAdjustment',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'quantityChange': quantityChange,
      if (reason != null) 'reason': reason,
      if (employeeId != null) 'employeeId': employeeId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static StockAdjustmentInclude include() {
    return StockAdjustmentInclude._();
  }

  static StockAdjustmentIncludeList includeList({
    _i1.WhereExpressionBuilder<StockAdjustmentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockAdjustmentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockAdjustmentTable>? orderByList,
    StockAdjustmentInclude? include,
  }) {
    return StockAdjustmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StockAdjustment.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StockAdjustment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StockAdjustmentImpl extends StockAdjustment {
  _StockAdjustmentImpl({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    required double quantityChange,
    String? reason,
    _i1.UuidValue? employeeId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         storeId: storeId,
         itemId: itemId,
         variantId: variantId,
         quantityChange: quantityChange,
         reason: reason,
         employeeId: employeeId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StockAdjustment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StockAdjustment copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    _i1.UuidValue? itemId,
    Object? variantId = _Undefined,
    double? quantityChange,
    Object? reason = _Undefined,
    Object? employeeId = _Undefined,
    DateTime? createdAt,
  }) {
    return StockAdjustment(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      itemId: itemId ?? this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      quantityChange: quantityChange ?? this.quantityChange,
      reason: reason is String? ? reason : this.reason,
      employeeId: employeeId is _i1.UuidValue? ? employeeId : this.employeeId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StockAdjustmentUpdateTable extends _i1.UpdateTable<StockAdjustmentTable> {
  StockAdjustmentUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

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

  _i1.ColumnValue<double, double> quantityChange(double value) =>
      _i1.ColumnValue(
        table.quantityChange,
        value,
      );

  _i1.ColumnValue<String, String> reason(String? value) => _i1.ColumnValue(
    table.reason,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> employeeId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.employeeId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class StockAdjustmentTable extends _i1.Table<int?> {
  StockAdjustmentTable({super.tableRelation})
    : super(tableName: 'stock_adjustments') {
    updateTable = StockAdjustmentUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    itemId = _i1.ColumnUuid(
      'itemId',
      this,
    );
    variantId = _i1.ColumnUuid(
      'variantId',
      this,
    );
    quantityChange = _i1.ColumnDouble(
      'quantityChange',
      this,
    );
    reason = _i1.ColumnString(
      'reason',
      this,
    );
    employeeId = _i1.ColumnUuid(
      'employeeId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StockAdjustmentUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnDouble quantityChange;

  late final _i1.ColumnString reason;

  late final _i1.ColumnUuid employeeId;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    itemId,
    variantId,
    quantityChange,
    reason,
    employeeId,
    createdAt,
  ];
}

class StockAdjustmentInclude extends _i1.IncludeObject {
  StockAdjustmentInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => StockAdjustment.t;
}

class StockAdjustmentIncludeList extends _i1.IncludeList {
  StockAdjustmentIncludeList._({
    _i1.WhereExpressionBuilder<StockAdjustmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StockAdjustment.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StockAdjustment.t;
}

class StockAdjustmentRepository {
  const StockAdjustmentRepository._();

  /// Returns a list of [StockAdjustment]s matching the given query parameters.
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
  Future<List<StockAdjustment>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StockAdjustmentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockAdjustmentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockAdjustmentTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StockAdjustment>(
      where: where?.call(StockAdjustment.t),
      orderBy: orderBy?.call(StockAdjustment.t),
      orderByList: orderByList?.call(StockAdjustment.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [StockAdjustment] matching the given query parameters.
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
  Future<StockAdjustment?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StockAdjustmentTable>? where,
    int? offset,
    _i1.OrderByBuilder<StockAdjustmentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockAdjustmentTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StockAdjustment>(
      where: where?.call(StockAdjustment.t),
      orderBy: orderBy?.call(StockAdjustment.t),
      orderByList: orderByList?.call(StockAdjustment.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StockAdjustment] by its [id] or null if no such row exists.
  Future<StockAdjustment?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StockAdjustment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StockAdjustment]s in the list and returns the inserted rows.
  ///
  /// The returned [StockAdjustment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<StockAdjustment>> insert(
    _i1.DatabaseSession session,
    List<StockAdjustment> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<StockAdjustment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [StockAdjustment] and returns the inserted row.
  ///
  /// The returned [StockAdjustment] will have its `id` field set.
  Future<StockAdjustment> insertRow(
    _i1.DatabaseSession session,
    StockAdjustment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StockAdjustment>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StockAdjustment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StockAdjustment>> update(
    _i1.DatabaseSession session,
    List<StockAdjustment> rows, {
    _i1.ColumnSelections<StockAdjustmentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StockAdjustment>(
      rows,
      columns: columns?.call(StockAdjustment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StockAdjustment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StockAdjustment> updateRow(
    _i1.DatabaseSession session,
    StockAdjustment row, {
    _i1.ColumnSelections<StockAdjustmentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StockAdjustment>(
      row,
      columns: columns?.call(StockAdjustment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StockAdjustment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StockAdjustment?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<StockAdjustmentUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StockAdjustment>(
      id,
      columnValues: columnValues(StockAdjustment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StockAdjustment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StockAdjustment>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<StockAdjustmentUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<StockAdjustmentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockAdjustmentTable>? orderBy,
    _i1.OrderByListBuilder<StockAdjustmentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StockAdjustment>(
      columnValues: columnValues(StockAdjustment.t.updateTable),
      where: where(StockAdjustment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StockAdjustment.t),
      orderByList: orderByList?.call(StockAdjustment.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StockAdjustment]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StockAdjustment>> delete(
    _i1.DatabaseSession session,
    List<StockAdjustment> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StockAdjustment>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StockAdjustment].
  Future<StockAdjustment> deleteRow(
    _i1.DatabaseSession session,
    StockAdjustment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StockAdjustment>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StockAdjustment>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StockAdjustmentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StockAdjustment>(
      where: where(StockAdjustment.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StockAdjustmentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StockAdjustment>(
      where: where?.call(StockAdjustment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StockAdjustment] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StockAdjustmentTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StockAdjustment>(
      where: where(StockAdjustment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
