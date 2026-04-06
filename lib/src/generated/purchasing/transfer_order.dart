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

abstract class TransferOrder
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  TransferOrder._({
    this.id,
    required this.fromStoreId,
    required this.toStoreId,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : status = status ?? 'pending';

  factory TransferOrder({
    int? id,
    required _i1.UuidValue fromStoreId,
    required _i1.UuidValue toStoreId,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TransferOrderImpl;

  factory TransferOrder.fromJson(Map<String, dynamic> jsonSerialization) {
    return TransferOrder(
      id: jsonSerialization['id'] as int?,
      fromStoreId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['fromStoreId'],
      ),
      toStoreId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['toStoreId'],
      ),
      status: jsonSerialization['status'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = TransferOrderTable();

  static const db = TransferOrderRepository._();

  @override
  int? id;

  _i1.UuidValue fromStoreId;

  _i1.UuidValue toStoreId;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [TransferOrder]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TransferOrder copyWith({
    int? id,
    _i1.UuidValue? fromStoreId,
    _i1.UuidValue? toStoreId,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TransferOrder',
      if (id != null) 'id': id,
      'fromStoreId': fromStoreId.toJson(),
      'toStoreId': toStoreId.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TransferOrder',
      if (id != null) 'id': id,
      'fromStoreId': fromStoreId.toJson(),
      'toStoreId': toStoreId.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static TransferOrderInclude include() {
    return TransferOrderInclude._();
  }

  static TransferOrderIncludeList includeList({
    _i1.WhereExpressionBuilder<TransferOrderTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TransferOrderTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TransferOrderTable>? orderByList,
    TransferOrderInclude? include,
  }) {
    return TransferOrderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TransferOrder.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TransferOrder.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TransferOrderImpl extends TransferOrder {
  _TransferOrderImpl({
    int? id,
    required _i1.UuidValue fromStoreId,
    required _i1.UuidValue toStoreId,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         fromStoreId: fromStoreId,
         toStoreId: toStoreId,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TransferOrder]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TransferOrder copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? fromStoreId,
    _i1.UuidValue? toStoreId,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransferOrder(
      id: id is int? ? id : this.id,
      fromStoreId: fromStoreId ?? this.fromStoreId,
      toStoreId: toStoreId ?? this.toStoreId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TransferOrderUpdateTable extends _i1.UpdateTable<TransferOrderTable> {
  TransferOrderUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> fromStoreId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.fromStoreId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> toStoreId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.toStoreId,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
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

class TransferOrderTable extends _i1.Table<int?> {
  TransferOrderTable({super.tableRelation})
    : super(tableName: 'transfer_orders') {
    updateTable = TransferOrderUpdateTable(this);
    fromStoreId = _i1.ColumnUuid(
      'fromStoreId',
      this,
    );
    toStoreId = _i1.ColumnUuid(
      'toStoreId',
      this,
    );
    status = _i1.ColumnString(
      'status',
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

  late final TransferOrderUpdateTable updateTable;

  late final _i1.ColumnUuid fromStoreId;

  late final _i1.ColumnUuid toStoreId;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    fromStoreId,
    toStoreId,
    status,
    createdAt,
    updatedAt,
  ];
}

class TransferOrderInclude extends _i1.IncludeObject {
  TransferOrderInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TransferOrder.t;
}

class TransferOrderIncludeList extends _i1.IncludeList {
  TransferOrderIncludeList._({
    _i1.WhereExpressionBuilder<TransferOrderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TransferOrder.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TransferOrder.t;
}

class TransferOrderRepository {
  const TransferOrderRepository._();

  /// Returns a list of [TransferOrder]s matching the given query parameters.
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
  Future<List<TransferOrder>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TransferOrderTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TransferOrderTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TransferOrderTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TransferOrder>(
      where: where?.call(TransferOrder.t),
      orderBy: orderBy?.call(TransferOrder.t),
      orderByList: orderByList?.call(TransferOrder.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TransferOrder] matching the given query parameters.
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
  Future<TransferOrder?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TransferOrderTable>? where,
    int? offset,
    _i1.OrderByBuilder<TransferOrderTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TransferOrderTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TransferOrder>(
      where: where?.call(TransferOrder.t),
      orderBy: orderBy?.call(TransferOrder.t),
      orderByList: orderByList?.call(TransferOrder.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TransferOrder] by its [id] or null if no such row exists.
  Future<TransferOrder?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TransferOrder>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TransferOrder]s in the list and returns the inserted rows.
  ///
  /// The returned [TransferOrder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<TransferOrder>> insert(
    _i1.DatabaseSession session,
    List<TransferOrder> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<TransferOrder>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [TransferOrder] and returns the inserted row.
  ///
  /// The returned [TransferOrder] will have its `id` field set.
  Future<TransferOrder> insertRow(
    _i1.DatabaseSession session,
    TransferOrder row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TransferOrder>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TransferOrder]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TransferOrder>> update(
    _i1.DatabaseSession session,
    List<TransferOrder> rows, {
    _i1.ColumnSelections<TransferOrderTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TransferOrder>(
      rows,
      columns: columns?.call(TransferOrder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TransferOrder]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TransferOrder> updateRow(
    _i1.DatabaseSession session,
    TransferOrder row, {
    _i1.ColumnSelections<TransferOrderTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TransferOrder>(
      row,
      columns: columns?.call(TransferOrder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TransferOrder] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TransferOrder?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TransferOrderUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TransferOrder>(
      id,
      columnValues: columnValues(TransferOrder.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TransferOrder]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TransferOrder>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TransferOrderUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TransferOrderTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TransferOrderTable>? orderBy,
    _i1.OrderByListBuilder<TransferOrderTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TransferOrder>(
      columnValues: columnValues(TransferOrder.t.updateTable),
      where: where(TransferOrder.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TransferOrder.t),
      orderByList: orderByList?.call(TransferOrder.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TransferOrder]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TransferOrder>> delete(
    _i1.DatabaseSession session,
    List<TransferOrder> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TransferOrder>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TransferOrder].
  Future<TransferOrder> deleteRow(
    _i1.DatabaseSession session,
    TransferOrder row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TransferOrder>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TransferOrder>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TransferOrderTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TransferOrder>(
      where: where(TransferOrder.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TransferOrderTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TransferOrder>(
      where: where?.call(TransferOrder.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TransferOrder] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TransferOrderTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TransferOrder>(
      where: where(TransferOrder.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
