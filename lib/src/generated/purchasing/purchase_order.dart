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

abstract class PurchaseOrder
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  PurchaseOrder._({
    this.id,
    required this.storeId,
    this.supplierId,
    String? status,
    double? total,
    String? currency,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'draft',
       total = total ?? 0.0,
       currency = currency ?? 'LAK';

  factory PurchaseOrder({
    int? id,
    required _i1.UuidValue storeId,
    _i1.UuidValue? supplierId,
    String? status,
    double? total,
    String? currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PurchaseOrderImpl;

  factory PurchaseOrder.fromJson(Map<String, dynamic> jsonSerialization) {
    return PurchaseOrder(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      supplierId: jsonSerialization['supplierId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['supplierId'],
            ),
      status: jsonSerialization['status'] as String?,
      total: (jsonSerialization['total'] as num?)?.toDouble(),
      currency: jsonSerialization['currency'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = PurchaseOrderTable();

  static const db = PurchaseOrderRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue? supplierId;

  String status;

  double total;

  String currency;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [PurchaseOrder]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PurchaseOrder copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? supplierId,
    String? status,
    double? total,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PurchaseOrder',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      if (supplierId != null) 'supplierId': supplierId?.toJson(),
      'status': status,
      'total': total,
      'currency': currency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PurchaseOrder',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      if (supplierId != null) 'supplierId': supplierId?.toJson(),
      'status': status,
      'total': total,
      'currency': currency,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PurchaseOrderInclude include() {
    return PurchaseOrderInclude._();
  }

  static PurchaseOrderIncludeList includeList({
    _i1.WhereExpressionBuilder<PurchaseOrderTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PurchaseOrderTable>? orderByList,
    PurchaseOrderInclude? include,
  }) {
    return PurchaseOrderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PurchaseOrder.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(PurchaseOrder.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PurchaseOrderImpl extends PurchaseOrder {
  _PurchaseOrderImpl({
    int? id,
    required _i1.UuidValue storeId,
    _i1.UuidValue? supplierId,
    String? status,
    double? total,
    String? currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         supplierId: supplierId,
         status: status,
         total: total,
         currency: currency,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PurchaseOrder]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PurchaseOrder copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    Object? supplierId = _Undefined,
    String? status,
    double? total,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PurchaseOrder(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      supplierId: supplierId is _i1.UuidValue? ? supplierId : this.supplierId,
      status: status ?? this.status,
      total: total ?? this.total,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PurchaseOrderUpdateTable extends _i1.UpdateTable<PurchaseOrderTable> {
  PurchaseOrderUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> supplierId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.supplierId,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<double, double> total(double value) => _i1.ColumnValue(
    table.total,
    value,
  );

  _i1.ColumnValue<String, String> currency(String value) => _i1.ColumnValue(
    table.currency,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PurchaseOrderTable extends _i1.Table<int?> {
  PurchaseOrderTable({super.tableRelation})
    : super(tableName: 'purchase_orders') {
    updateTable = PurchaseOrderUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    supplierId = _i1.ColumnUuid(
      'supplierId',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    total = _i1.ColumnDouble(
      'total',
      this,
      hasDefault: true,
    );
    currency = _i1.ColumnString(
      'currency',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final PurchaseOrderUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid supplierId;

  late final _i1.ColumnString status;

  late final _i1.ColumnDouble total;

  late final _i1.ColumnString currency;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    supplierId,
    status,
    total,
    currency,
    createdAt,
    updatedAt,
  ];
}

class PurchaseOrderInclude extends _i1.IncludeObject {
  PurchaseOrderInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => PurchaseOrder.t;
}

class PurchaseOrderIncludeList extends _i1.IncludeList {
  PurchaseOrderIncludeList._({
    _i1.WhereExpressionBuilder<PurchaseOrderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PurchaseOrder.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => PurchaseOrder.t;
}

class PurchaseOrderRepository {
  const PurchaseOrderRepository._();

  /// Returns a list of [PurchaseOrder]s matching the given query parameters.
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
  Future<List<PurchaseOrder>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PurchaseOrderTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PurchaseOrderTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PurchaseOrder>(
      where: where?.call(PurchaseOrder.t),
      orderBy: orderBy?.call(PurchaseOrder.t),
      orderByList: orderByList?.call(PurchaseOrder.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PurchaseOrder] matching the given query parameters.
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
  Future<PurchaseOrder?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PurchaseOrderTable>? where,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PurchaseOrderTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PurchaseOrder>(
      where: where?.call(PurchaseOrder.t),
      orderBy: orderBy?.call(PurchaseOrder.t),
      orderByList: orderByList?.call(PurchaseOrder.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PurchaseOrder] by its [id] or null if no such row exists.
  Future<PurchaseOrder?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PurchaseOrder>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PurchaseOrder]s in the list and returns the inserted rows.
  ///
  /// The returned [PurchaseOrder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<PurchaseOrder>> insert(
    _i1.DatabaseSession session,
    List<PurchaseOrder> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<PurchaseOrder>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [PurchaseOrder] and returns the inserted row.
  ///
  /// The returned [PurchaseOrder] will have its `id` field set.
  Future<PurchaseOrder> insertRow(
    _i1.DatabaseSession session,
    PurchaseOrder row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<PurchaseOrder>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [PurchaseOrder]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<PurchaseOrder>> update(
    _i1.DatabaseSession session,
    List<PurchaseOrder> rows, {
    _i1.ColumnSelections<PurchaseOrderTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<PurchaseOrder>(
      rows,
      columns: columns?.call(PurchaseOrder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PurchaseOrder]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PurchaseOrder> updateRow(
    _i1.DatabaseSession session,
    PurchaseOrder row, {
    _i1.ColumnSelections<PurchaseOrderTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<PurchaseOrder>(
      row,
      columns: columns?.call(PurchaseOrder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PurchaseOrder] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PurchaseOrder?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<PurchaseOrderUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<PurchaseOrder>(
      id,
      columnValues: columnValues(PurchaseOrder.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PurchaseOrder]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<PurchaseOrder>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<PurchaseOrderUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<PurchaseOrderTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderTable>? orderBy,
    _i1.OrderByListBuilder<PurchaseOrderTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<PurchaseOrder>(
      columnValues: columnValues(PurchaseOrder.t.updateTable),
      where: where(PurchaseOrder.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PurchaseOrder.t),
      orderByList: orderByList?.call(PurchaseOrder.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [PurchaseOrder]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<PurchaseOrder>> delete(
    _i1.DatabaseSession session,
    List<PurchaseOrder> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<PurchaseOrder>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [PurchaseOrder].
  Future<PurchaseOrder> deleteRow(
    _i1.DatabaseSession session,
    PurchaseOrder row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PurchaseOrder>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<PurchaseOrder>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PurchaseOrderTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<PurchaseOrder>(
      where: where(PurchaseOrder.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PurchaseOrderTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<PurchaseOrder>(
      where: where?.call(PurchaseOrder.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PurchaseOrder] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PurchaseOrderTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PurchaseOrder>(
      where: where(PurchaseOrder.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
