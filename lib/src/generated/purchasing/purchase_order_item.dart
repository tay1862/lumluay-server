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

abstract class PurchaseOrderItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  PurchaseOrderItem._({
    this.id,
    required this.poId,
    required this.itemId,
    this.variantId,
    double? quantity,
    double? cost,
  }) : quantity = quantity ?? 0.0,
       cost = cost ?? 0.0;

  factory PurchaseOrderItem({
    int? id,
    required _i1.UuidValue poId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    double? quantity,
    double? cost,
  }) = _PurchaseOrderItemImpl;

  factory PurchaseOrderItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return PurchaseOrderItem(
      id: jsonSerialization['id'] as int?,
      poId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['poId']),
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      variantId: jsonSerialization['variantId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['variantId']),
      quantity: (jsonSerialization['quantity'] as num?)?.toDouble(),
      cost: (jsonSerialization['cost'] as num?)?.toDouble(),
    );
  }

  static final t = PurchaseOrderItemTable();

  static const db = PurchaseOrderItemRepository._();

  @override
  int? id;

  _i1.UuidValue poId;

  _i1.UuidValue itemId;

  _i1.UuidValue? variantId;

  double quantity;

  double cost;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [PurchaseOrderItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PurchaseOrderItem copyWith({
    int? id,
    _i1.UuidValue? poId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    double? quantity,
    double? cost,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PurchaseOrderItem',
      if (id != null) 'id': id,
      'poId': poId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'quantity': quantity,
      'cost': cost,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PurchaseOrderItem',
      if (id != null) 'id': id,
      'poId': poId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'quantity': quantity,
      'cost': cost,
    };
  }

  static PurchaseOrderItemInclude include() {
    return PurchaseOrderItemInclude._();
  }

  static PurchaseOrderItemIncludeList includeList({
    _i1.WhereExpressionBuilder<PurchaseOrderItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PurchaseOrderItemTable>? orderByList,
    PurchaseOrderItemInclude? include,
  }) {
    return PurchaseOrderItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PurchaseOrderItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(PurchaseOrderItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PurchaseOrderItemImpl extends PurchaseOrderItem {
  _PurchaseOrderItemImpl({
    int? id,
    required _i1.UuidValue poId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    double? quantity,
    double? cost,
  }) : super._(
         id: id,
         poId: poId,
         itemId: itemId,
         variantId: variantId,
         quantity: quantity,
         cost: cost,
       );

  /// Returns a shallow copy of this [PurchaseOrderItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PurchaseOrderItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? poId,
    _i1.UuidValue? itemId,
    Object? variantId = _Undefined,
    double? quantity,
    double? cost,
  }) {
    return PurchaseOrderItem(
      id: id is int? ? id : this.id,
      poId: poId ?? this.poId,
      itemId: itemId ?? this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      quantity: quantity ?? this.quantity,
      cost: cost ?? this.cost,
    );
  }
}

class PurchaseOrderItemUpdateTable
    extends _i1.UpdateTable<PurchaseOrderItemTable> {
  PurchaseOrderItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> poId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.poId,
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

  _i1.ColumnValue<double, double> cost(double value) => _i1.ColumnValue(
    table.cost,
    value,
  );
}

class PurchaseOrderItemTable extends _i1.Table<int?> {
  PurchaseOrderItemTable({super.tableRelation})
    : super(tableName: 'purchase_order_items') {
    updateTable = PurchaseOrderItemUpdateTable(this);
    poId = _i1.ColumnUuid(
      'poId',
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
    cost = _i1.ColumnDouble(
      'cost',
      this,
      hasDefault: true,
    );
  }

  late final PurchaseOrderItemUpdateTable updateTable;

  late final _i1.ColumnUuid poId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnDouble quantity;

  late final _i1.ColumnDouble cost;

  @override
  List<_i1.Column> get columns => [
    id,
    poId,
    itemId,
    variantId,
    quantity,
    cost,
  ];
}

class PurchaseOrderItemInclude extends _i1.IncludeObject {
  PurchaseOrderItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => PurchaseOrderItem.t;
}

class PurchaseOrderItemIncludeList extends _i1.IncludeList {
  PurchaseOrderItemIncludeList._({
    _i1.WhereExpressionBuilder<PurchaseOrderItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PurchaseOrderItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => PurchaseOrderItem.t;
}

class PurchaseOrderItemRepository {
  const PurchaseOrderItemRepository._();

  /// Returns a list of [PurchaseOrderItem]s matching the given query parameters.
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
  Future<List<PurchaseOrderItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PurchaseOrderItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PurchaseOrderItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PurchaseOrderItem>(
      where: where?.call(PurchaseOrderItem.t),
      orderBy: orderBy?.call(PurchaseOrderItem.t),
      orderByList: orderByList?.call(PurchaseOrderItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PurchaseOrderItem] matching the given query parameters.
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
  Future<PurchaseOrderItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PurchaseOrderItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PurchaseOrderItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PurchaseOrderItem>(
      where: where?.call(PurchaseOrderItem.t),
      orderBy: orderBy?.call(PurchaseOrderItem.t),
      orderByList: orderByList?.call(PurchaseOrderItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PurchaseOrderItem] by its [id] or null if no such row exists.
  Future<PurchaseOrderItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PurchaseOrderItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PurchaseOrderItem]s in the list and returns the inserted rows.
  ///
  /// The returned [PurchaseOrderItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<PurchaseOrderItem>> insert(
    _i1.DatabaseSession session,
    List<PurchaseOrderItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<PurchaseOrderItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [PurchaseOrderItem] and returns the inserted row.
  ///
  /// The returned [PurchaseOrderItem] will have its `id` field set.
  Future<PurchaseOrderItem> insertRow(
    _i1.DatabaseSession session,
    PurchaseOrderItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<PurchaseOrderItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [PurchaseOrderItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<PurchaseOrderItem>> update(
    _i1.DatabaseSession session,
    List<PurchaseOrderItem> rows, {
    _i1.ColumnSelections<PurchaseOrderItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<PurchaseOrderItem>(
      rows,
      columns: columns?.call(PurchaseOrderItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PurchaseOrderItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PurchaseOrderItem> updateRow(
    _i1.DatabaseSession session,
    PurchaseOrderItem row, {
    _i1.ColumnSelections<PurchaseOrderItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<PurchaseOrderItem>(
      row,
      columns: columns?.call(PurchaseOrderItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PurchaseOrderItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PurchaseOrderItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<PurchaseOrderItemUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<PurchaseOrderItem>(
      id,
      columnValues: columnValues(PurchaseOrderItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PurchaseOrderItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<PurchaseOrderItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<PurchaseOrderItemUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<PurchaseOrderItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PurchaseOrderItemTable>? orderBy,
    _i1.OrderByListBuilder<PurchaseOrderItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<PurchaseOrderItem>(
      columnValues: columnValues(PurchaseOrderItem.t.updateTable),
      where: where(PurchaseOrderItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PurchaseOrderItem.t),
      orderByList: orderByList?.call(PurchaseOrderItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [PurchaseOrderItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<PurchaseOrderItem>> delete(
    _i1.DatabaseSession session,
    List<PurchaseOrderItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<PurchaseOrderItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [PurchaseOrderItem].
  Future<PurchaseOrderItem> deleteRow(
    _i1.DatabaseSession session,
    PurchaseOrderItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PurchaseOrderItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<PurchaseOrderItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PurchaseOrderItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<PurchaseOrderItem>(
      where: where(PurchaseOrderItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PurchaseOrderItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<PurchaseOrderItem>(
      where: where?.call(PurchaseOrderItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PurchaseOrderItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PurchaseOrderItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PurchaseOrderItem>(
      where: where(PurchaseOrderItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
