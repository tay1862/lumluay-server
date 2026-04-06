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

abstract class ItemTaxRate
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ItemTaxRate._({
    this.id,
    required this.itemId,
    required this.taxRateId,
  });

  factory ItemTaxRate({
    int? id,
    required _i1.UuidValue itemId,
    required _i1.UuidValue taxRateId,
  }) = _ItemTaxRateImpl;

  factory ItemTaxRate.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemTaxRate(
      id: jsonSerialization['id'] as int?,
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      taxRateId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['taxRateId'],
      ),
    );
  }

  static final t = ItemTaxRateTable();

  static const db = ItemTaxRateRepository._();

  @override
  int? id;

  _i1.UuidValue itemId;

  _i1.UuidValue taxRateId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ItemTaxRate]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ItemTaxRate copyWith({
    int? id,
    _i1.UuidValue? itemId,
    _i1.UuidValue? taxRateId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ItemTaxRate',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      'taxRateId': taxRateId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ItemTaxRate',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      'taxRateId': taxRateId.toJson(),
    };
  }

  static ItemTaxRateInclude include() {
    return ItemTaxRateInclude._();
  }

  static ItemTaxRateIncludeList includeList({
    _i1.WhereExpressionBuilder<ItemTaxRateTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTaxRateTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTaxRateTable>? orderByList,
    ItemTaxRateInclude? include,
  }) {
    return ItemTaxRateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemTaxRate.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ItemTaxRate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemTaxRateImpl extends ItemTaxRate {
  _ItemTaxRateImpl({
    int? id,
    required _i1.UuidValue itemId,
    required _i1.UuidValue taxRateId,
  }) : super._(
         id: id,
         itemId: itemId,
         taxRateId: taxRateId,
       );

  /// Returns a shallow copy of this [ItemTaxRate]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ItemTaxRate copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? itemId,
    _i1.UuidValue? taxRateId,
  }) {
    return ItemTaxRate(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      taxRateId: taxRateId ?? this.taxRateId,
    );
  }
}

class ItemTaxRateUpdateTable extends _i1.UpdateTable<ItemTaxRateTable> {
  ItemTaxRateUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> itemId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.itemId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> taxRateId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.taxRateId,
    value,
  );
}

class ItemTaxRateTable extends _i1.Table<int?> {
  ItemTaxRateTable({super.tableRelation}) : super(tableName: 'item_tax_rates') {
    updateTable = ItemTaxRateUpdateTable(this);
    itemId = _i1.ColumnUuid(
      'itemId',
      this,
    );
    taxRateId = _i1.ColumnUuid(
      'taxRateId',
      this,
    );
  }

  late final ItemTaxRateUpdateTable updateTable;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid taxRateId;

  @override
  List<_i1.Column> get columns => [
    id,
    itemId,
    taxRateId,
  ];
}

class ItemTaxRateInclude extends _i1.IncludeObject {
  ItemTaxRateInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ItemTaxRate.t;
}

class ItemTaxRateIncludeList extends _i1.IncludeList {
  ItemTaxRateIncludeList._({
    _i1.WhereExpressionBuilder<ItemTaxRateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ItemTaxRate.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ItemTaxRate.t;
}

class ItemTaxRateRepository {
  const ItemTaxRateRepository._();

  /// Returns a list of [ItemTaxRate]s matching the given query parameters.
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
  Future<List<ItemTaxRate>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemTaxRateTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTaxRateTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTaxRateTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ItemTaxRate>(
      where: where?.call(ItemTaxRate.t),
      orderBy: orderBy?.call(ItemTaxRate.t),
      orderByList: orderByList?.call(ItemTaxRate.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ItemTaxRate] matching the given query parameters.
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
  Future<ItemTaxRate?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemTaxRateTable>? where,
    int? offset,
    _i1.OrderByBuilder<ItemTaxRateTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTaxRateTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ItemTaxRate>(
      where: where?.call(ItemTaxRate.t),
      orderBy: orderBy?.call(ItemTaxRate.t),
      orderByList: orderByList?.call(ItemTaxRate.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ItemTaxRate] by its [id] or null if no such row exists.
  Future<ItemTaxRate?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ItemTaxRate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ItemTaxRate]s in the list and returns the inserted rows.
  ///
  /// The returned [ItemTaxRate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ItemTaxRate>> insert(
    _i1.DatabaseSession session,
    List<ItemTaxRate> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ItemTaxRate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ItemTaxRate] and returns the inserted row.
  ///
  /// The returned [ItemTaxRate] will have its `id` field set.
  Future<ItemTaxRate> insertRow(
    _i1.DatabaseSession session,
    ItemTaxRate row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ItemTaxRate>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ItemTaxRate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ItemTaxRate>> update(
    _i1.DatabaseSession session,
    List<ItemTaxRate> rows, {
    _i1.ColumnSelections<ItemTaxRateTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ItemTaxRate>(
      rows,
      columns: columns?.call(ItemTaxRate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ItemTaxRate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ItemTaxRate> updateRow(
    _i1.DatabaseSession session,
    ItemTaxRate row, {
    _i1.ColumnSelections<ItemTaxRateTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ItemTaxRate>(
      row,
      columns: columns?.call(ItemTaxRate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ItemTaxRate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ItemTaxRate?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ItemTaxRateUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ItemTaxRate>(
      id,
      columnValues: columnValues(ItemTaxRate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ItemTaxRate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ItemTaxRate>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ItemTaxRateUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ItemTaxRateTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTaxRateTable>? orderBy,
    _i1.OrderByListBuilder<ItemTaxRateTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ItemTaxRate>(
      columnValues: columnValues(ItemTaxRate.t.updateTable),
      where: where(ItemTaxRate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemTaxRate.t),
      orderByList: orderByList?.call(ItemTaxRate.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ItemTaxRate]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ItemTaxRate>> delete(
    _i1.DatabaseSession session,
    List<ItemTaxRate> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ItemTaxRate>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ItemTaxRate].
  Future<ItemTaxRate> deleteRow(
    _i1.DatabaseSession session,
    ItemTaxRate row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ItemTaxRate>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ItemTaxRate>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ItemTaxRateTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ItemTaxRate>(
      where: where(ItemTaxRate.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemTaxRateTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ItemTaxRate>(
      where: where?.call(ItemTaxRate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ItemTaxRate] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ItemTaxRateTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ItemTaxRate>(
      where: where(ItemTaxRate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
