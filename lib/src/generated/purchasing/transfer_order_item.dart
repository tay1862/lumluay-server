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

abstract class TransferOrderItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  TransferOrderItem._({
    this.id,
    required this.transferId,
    required this.itemId,
    this.variantId,
    double? quantity,
  }) : quantity = quantity ?? 0.0;

  factory TransferOrderItem({
    int? id,
    required _i1.UuidValue transferId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    double? quantity,
  }) = _TransferOrderItemImpl;

  factory TransferOrderItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return TransferOrderItem(
      id: jsonSerialization['id'] as int?,
      transferId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['transferId'],
      ),
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      variantId: jsonSerialization['variantId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['variantId']),
      quantity: (jsonSerialization['quantity'] as num?)?.toDouble(),
    );
  }

  static final t = TransferOrderItemTable();

  static const db = TransferOrderItemRepository._();

  @override
  int? id;

  _i1.UuidValue transferId;

  _i1.UuidValue itemId;

  _i1.UuidValue? variantId;

  double quantity;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [TransferOrderItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TransferOrderItem copyWith({
    int? id,
    _i1.UuidValue? transferId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    double? quantity,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TransferOrderItem',
      if (id != null) 'id': id,
      'transferId': transferId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'quantity': quantity,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TransferOrderItem',
      if (id != null) 'id': id,
      'transferId': transferId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'quantity': quantity,
    };
  }

  static TransferOrderItemInclude include() {
    return TransferOrderItemInclude._();
  }

  static TransferOrderItemIncludeList includeList({
    _i1.WhereExpressionBuilder<TransferOrderItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TransferOrderItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TransferOrderItemTable>? orderByList,
    TransferOrderItemInclude? include,
  }) {
    return TransferOrderItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TransferOrderItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TransferOrderItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TransferOrderItemImpl extends TransferOrderItem {
  _TransferOrderItemImpl({
    int? id,
    required _i1.UuidValue transferId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    double? quantity,
  }) : super._(
         id: id,
         transferId: transferId,
         itemId: itemId,
         variantId: variantId,
         quantity: quantity,
       );

  /// Returns a shallow copy of this [TransferOrderItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TransferOrderItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? transferId,
    _i1.UuidValue? itemId,
    Object? variantId = _Undefined,
    double? quantity,
  }) {
    return TransferOrderItem(
      id: id is int? ? id : this.id,
      transferId: transferId ?? this.transferId,
      itemId: itemId ?? this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      quantity: quantity ?? this.quantity,
    );
  }
}

class TransferOrderItemUpdateTable
    extends _i1.UpdateTable<TransferOrderItemTable> {
  TransferOrderItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> transferId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.transferId,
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

  _i1.ColumnValue<double, double> quantity(double value) => _i1.ColumnValue(
    table.quantity,
    value,
  );
}

class TransferOrderItemTable extends _i1.Table<int?> {
  TransferOrderItemTable({super.tableRelation})
    : super(tableName: 'transfer_order_items') {
    updateTable = TransferOrderItemUpdateTable(this);
    transferId = _i1.ColumnUuid(
      'transferId',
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
    quantity = _i1.ColumnDouble(
      'quantity',
      this,
      hasDefault: true,
    );
  }

  late final TransferOrderItemUpdateTable updateTable;

  late final _i1.ColumnUuid transferId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnDouble quantity;

  @override
  List<_i1.Column> get columns => [
    id,
    transferId,
    itemId,
    variantId,
    quantity,
  ];
}

class TransferOrderItemInclude extends _i1.IncludeObject {
  TransferOrderItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TransferOrderItem.t;
}

class TransferOrderItemIncludeList extends _i1.IncludeList {
  TransferOrderItemIncludeList._({
    _i1.WhereExpressionBuilder<TransferOrderItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TransferOrderItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TransferOrderItem.t;
}

class TransferOrderItemRepository {
  const TransferOrderItemRepository._();

  /// Returns a list of [TransferOrderItem]s matching the given query parameters.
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
  Future<List<TransferOrderItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TransferOrderItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TransferOrderItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TransferOrderItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TransferOrderItem>(
      where: where?.call(TransferOrderItem.t),
      orderBy: orderBy?.call(TransferOrderItem.t),
      orderByList: orderByList?.call(TransferOrderItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TransferOrderItem] matching the given query parameters.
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
  Future<TransferOrderItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TransferOrderItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<TransferOrderItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TransferOrderItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TransferOrderItem>(
      where: where?.call(TransferOrderItem.t),
      orderBy: orderBy?.call(TransferOrderItem.t),
      orderByList: orderByList?.call(TransferOrderItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TransferOrderItem] by its [id] or null if no such row exists.
  Future<TransferOrderItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TransferOrderItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TransferOrderItem]s in the list and returns the inserted rows.
  ///
  /// The returned [TransferOrderItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<TransferOrderItem>> insert(
    _i1.DatabaseSession session,
    List<TransferOrderItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<TransferOrderItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [TransferOrderItem] and returns the inserted row.
  ///
  /// The returned [TransferOrderItem] will have its `id` field set.
  Future<TransferOrderItem> insertRow(
    _i1.DatabaseSession session,
    TransferOrderItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TransferOrderItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TransferOrderItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TransferOrderItem>> update(
    _i1.DatabaseSession session,
    List<TransferOrderItem> rows, {
    _i1.ColumnSelections<TransferOrderItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TransferOrderItem>(
      rows,
      columns: columns?.call(TransferOrderItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TransferOrderItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TransferOrderItem> updateRow(
    _i1.DatabaseSession session,
    TransferOrderItem row, {
    _i1.ColumnSelections<TransferOrderItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TransferOrderItem>(
      row,
      columns: columns?.call(TransferOrderItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TransferOrderItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TransferOrderItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TransferOrderItemUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TransferOrderItem>(
      id,
      columnValues: columnValues(TransferOrderItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TransferOrderItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TransferOrderItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TransferOrderItemUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<TransferOrderItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TransferOrderItemTable>? orderBy,
    _i1.OrderByListBuilder<TransferOrderItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TransferOrderItem>(
      columnValues: columnValues(TransferOrderItem.t.updateTable),
      where: where(TransferOrderItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TransferOrderItem.t),
      orderByList: orderByList?.call(TransferOrderItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TransferOrderItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TransferOrderItem>> delete(
    _i1.DatabaseSession session,
    List<TransferOrderItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TransferOrderItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TransferOrderItem].
  Future<TransferOrderItem> deleteRow(
    _i1.DatabaseSession session,
    TransferOrderItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TransferOrderItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TransferOrderItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TransferOrderItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TransferOrderItem>(
      where: where(TransferOrderItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TransferOrderItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TransferOrderItem>(
      where: where?.call(TransferOrderItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TransferOrderItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TransferOrderItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TransferOrderItem>(
      where: where(TransferOrderItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
