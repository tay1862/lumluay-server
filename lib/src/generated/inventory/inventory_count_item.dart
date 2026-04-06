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

abstract class InventoryCountItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  InventoryCountItem._({
    this.id,
    required this.countId,
    required this.itemId,
    this.variantId,
    double? expectedQty,
    this.countedQty,
  }) : expectedQty = expectedQty ?? 0.0;

  factory InventoryCountItem({
    int? id,
    required _i1.UuidValue countId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    double? expectedQty,
    double? countedQty,
  }) = _InventoryCountItemImpl;

  factory InventoryCountItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryCountItem(
      id: jsonSerialization['id'] as int?,
      countId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['countId'],
      ),
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      variantId: jsonSerialization['variantId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['variantId']),
      expectedQty: (jsonSerialization['expectedQty'] as num?)?.toDouble(),
      countedQty: (jsonSerialization['countedQty'] as num?)?.toDouble(),
    );
  }

  static final t = InventoryCountItemTable();

  static const db = InventoryCountItemRepository._();

  @override
  int? id;

  _i1.UuidValue countId;

  _i1.UuidValue itemId;

  _i1.UuidValue? variantId;

  double expectedQty;

  double? countedQty;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [InventoryCountItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  InventoryCountItem copyWith({
    int? id,
    _i1.UuidValue? countId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    double? expectedQty,
    double? countedQty,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryCountItem',
      if (id != null) 'id': id,
      'countId': countId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'expectedQty': expectedQty,
      if (countedQty != null) 'countedQty': countedQty,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryCountItem',
      if (id != null) 'id': id,
      'countId': countId.toJson(),
      'itemId': itemId.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'expectedQty': expectedQty,
      if (countedQty != null) 'countedQty': countedQty,
    };
  }

  static InventoryCountItemInclude include() {
    return InventoryCountItemInclude._();
  }

  static InventoryCountItemIncludeList includeList({
    _i1.WhereExpressionBuilder<InventoryCountItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryCountItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryCountItemTable>? orderByList,
    InventoryCountItemInclude? include,
  }) {
    return InventoryCountItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryCountItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(InventoryCountItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryCountItemImpl extends InventoryCountItem {
  _InventoryCountItemImpl({
    int? id,
    required _i1.UuidValue countId,
    required _i1.UuidValue itemId,
    _i1.UuidValue? variantId,
    double? expectedQty,
    double? countedQty,
  }) : super._(
         id: id,
         countId: countId,
         itemId: itemId,
         variantId: variantId,
         expectedQty: expectedQty,
         countedQty: countedQty,
       );

  /// Returns a shallow copy of this [InventoryCountItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  InventoryCountItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? countId,
    _i1.UuidValue? itemId,
    Object? variantId = _Undefined,
    double? expectedQty,
    Object? countedQty = _Undefined,
  }) {
    return InventoryCountItem(
      id: id is int? ? id : this.id,
      countId: countId ?? this.countId,
      itemId: itemId ?? this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      expectedQty: expectedQty ?? this.expectedQty,
      countedQty: countedQty is double? ? countedQty : this.countedQty,
    );
  }
}

class InventoryCountItemUpdateTable
    extends _i1.UpdateTable<InventoryCountItemTable> {
  InventoryCountItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> countId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.countId,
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

  _i1.ColumnValue<double, double> expectedQty(double value) => _i1.ColumnValue(
    table.expectedQty,
    value,
  );

  _i1.ColumnValue<double, double> countedQty(double? value) => _i1.ColumnValue(
    table.countedQty,
    value,
  );
}

class InventoryCountItemTable extends _i1.Table<int?> {
  InventoryCountItemTable({super.tableRelation})
    : super(tableName: 'inventory_count_items') {
    updateTable = InventoryCountItemUpdateTable(this);
    countId = _i1.ColumnUuid(
      'countId',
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
    expectedQty = _i1.ColumnDouble(
      'expectedQty',
      this,
      hasDefault: true,
    );
    countedQty = _i1.ColumnDouble(
      'countedQty',
      this,
    );
  }

  late final InventoryCountItemUpdateTable updateTable;

  late final _i1.ColumnUuid countId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnDouble expectedQty;

  late final _i1.ColumnDouble countedQty;

  @override
  List<_i1.Column> get columns => [
    id,
    countId,
    itemId,
    variantId,
    expectedQty,
    countedQty,
  ];
}

class InventoryCountItemInclude extends _i1.IncludeObject {
  InventoryCountItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => InventoryCountItem.t;
}

class InventoryCountItemIncludeList extends _i1.IncludeList {
  InventoryCountItemIncludeList._({
    _i1.WhereExpressionBuilder<InventoryCountItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InventoryCountItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => InventoryCountItem.t;
}

class InventoryCountItemRepository {
  const InventoryCountItemRepository._();

  /// Returns a list of [InventoryCountItem]s matching the given query parameters.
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
  Future<List<InventoryCountItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryCountItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryCountItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryCountItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InventoryCountItem>(
      where: where?.call(InventoryCountItem.t),
      orderBy: orderBy?.call(InventoryCountItem.t),
      orderByList: orderByList?.call(InventoryCountItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [InventoryCountItem] matching the given query parameters.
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
  Future<InventoryCountItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryCountItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<InventoryCountItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryCountItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InventoryCountItem>(
      where: where?.call(InventoryCountItem.t),
      orderBy: orderBy?.call(InventoryCountItem.t),
      orderByList: orderByList?.call(InventoryCountItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InventoryCountItem] by its [id] or null if no such row exists.
  Future<InventoryCountItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InventoryCountItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InventoryCountItem]s in the list and returns the inserted rows.
  ///
  /// The returned [InventoryCountItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<InventoryCountItem>> insert(
    _i1.DatabaseSession session,
    List<InventoryCountItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<InventoryCountItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [InventoryCountItem] and returns the inserted row.
  ///
  /// The returned [InventoryCountItem] will have its `id` field set.
  Future<InventoryCountItem> insertRow(
    _i1.DatabaseSession session,
    InventoryCountItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<InventoryCountItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [InventoryCountItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<InventoryCountItem>> update(
    _i1.DatabaseSession session,
    List<InventoryCountItem> rows, {
    _i1.ColumnSelections<InventoryCountItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<InventoryCountItem>(
      rows,
      columns: columns?.call(InventoryCountItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryCountItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InventoryCountItem> updateRow(
    _i1.DatabaseSession session,
    InventoryCountItem row, {
    _i1.ColumnSelections<InventoryCountItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<InventoryCountItem>(
      row,
      columns: columns?.call(InventoryCountItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryCountItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InventoryCountItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<InventoryCountItemUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<InventoryCountItem>(
      id,
      columnValues: columnValues(InventoryCountItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryCountItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<InventoryCountItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<InventoryCountItemUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<InventoryCountItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryCountItemTable>? orderBy,
    _i1.OrderByListBuilder<InventoryCountItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<InventoryCountItem>(
      columnValues: columnValues(InventoryCountItem.t.updateTable),
      where: where(InventoryCountItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryCountItem.t),
      orderByList: orderByList?.call(InventoryCountItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [InventoryCountItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<InventoryCountItem>> delete(
    _i1.DatabaseSession session,
    List<InventoryCountItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<InventoryCountItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [InventoryCountItem].
  Future<InventoryCountItem> deleteRow(
    _i1.DatabaseSession session,
    InventoryCountItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InventoryCountItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<InventoryCountItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InventoryCountItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<InventoryCountItem>(
      where: where(InventoryCountItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryCountItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<InventoryCountItem>(
      where: where?.call(InventoryCountItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InventoryCountItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InventoryCountItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InventoryCountItem>(
      where: where(InventoryCountItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
