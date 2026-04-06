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

abstract class Item implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Item._({
    this.id,
    required this.storeId,
    this.categoryId,
    required this.name,
    this.sku,
    this.barcode,
    double? price,
    this.cost,
    this.taxGroupId,
    bool? trackStock,
    bool? soldByWeight,
    this.imagePath,
    bool? active,
    required this.createdAt,
    required this.updatedAt,
  }) : price = price ?? 0.0,
       trackStock = trackStock ?? false,
       soldByWeight = soldByWeight ?? false,
       active = active ?? true;

  factory Item({
    int? id,
    required _i1.UuidValue storeId,
    _i1.UuidValue? categoryId,
    required String name,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    _i1.UuidValue? taxGroupId,
    bool? trackStock,
    bool? soldByWeight,
    String? imagePath,
    bool? active,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ItemImpl;

  factory Item.fromJson(Map<String, dynamic> jsonSerialization) {
    return Item(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      categoryId: jsonSerialization['categoryId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['categoryId'],
            ),
      name: jsonSerialization['name'] as String,
      sku: jsonSerialization['sku'] as String?,
      barcode: jsonSerialization['barcode'] as String?,
      price: (jsonSerialization['price'] as num?)?.toDouble(),
      cost: (jsonSerialization['cost'] as num?)?.toDouble(),
      taxGroupId: jsonSerialization['taxGroupId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['taxGroupId'],
            ),
      trackStock: jsonSerialization['trackStock'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['trackStock']),
      soldByWeight: jsonSerialization['soldByWeight'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['soldByWeight']),
      imagePath: jsonSerialization['imagePath'] as String?,
      active: jsonSerialization['active'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['active']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ItemTable();

  static const db = ItemRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue? categoryId;

  String name;

  String? sku;

  String? barcode;

  double price;

  double? cost;

  _i1.UuidValue? taxGroupId;

  bool trackStock;

  bool soldByWeight;

  String? imagePath;

  bool active;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Item]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Item copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? categoryId,
    String? name,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    _i1.UuidValue? taxGroupId,
    bool? trackStock,
    bool? soldByWeight,
    String? imagePath,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Item',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      'name': name,
      if (sku != null) 'sku': sku,
      if (barcode != null) 'barcode': barcode,
      'price': price,
      if (cost != null) 'cost': cost,
      if (taxGroupId != null) 'taxGroupId': taxGroupId?.toJson(),
      'trackStock': trackStock,
      'soldByWeight': soldByWeight,
      if (imagePath != null) 'imagePath': imagePath,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Item',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      if (categoryId != null) 'categoryId': categoryId?.toJson(),
      'name': name,
      if (sku != null) 'sku': sku,
      if (barcode != null) 'barcode': barcode,
      'price': price,
      if (cost != null) 'cost': cost,
      if (taxGroupId != null) 'taxGroupId': taxGroupId?.toJson(),
      'trackStock': trackStock,
      'soldByWeight': soldByWeight,
      if (imagePath != null) 'imagePath': imagePath,
      'active': active,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ItemInclude include() {
    return ItemInclude._();
  }

  static ItemIncludeList includeList({
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    ItemInclude? include,
  }) {
    return ItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Item.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Item.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemImpl extends Item {
  _ItemImpl({
    int? id,
    required _i1.UuidValue storeId,
    _i1.UuidValue? categoryId,
    required String name,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    _i1.UuidValue? taxGroupId,
    bool? trackStock,
    bool? soldByWeight,
    String? imagePath,
    bool? active,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         categoryId: categoryId,
         name: name,
         sku: sku,
         barcode: barcode,
         price: price,
         cost: cost,
         taxGroupId: taxGroupId,
         trackStock: trackStock,
         soldByWeight: soldByWeight,
         imagePath: imagePath,
         active: active,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Item]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Item copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    Object? categoryId = _Undefined,
    String? name,
    Object? sku = _Undefined,
    Object? barcode = _Undefined,
    double? price,
    Object? cost = _Undefined,
    Object? taxGroupId = _Undefined,
    bool? trackStock,
    bool? soldByWeight,
    Object? imagePath = _Undefined,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Item(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      categoryId: categoryId is _i1.UuidValue? ? categoryId : this.categoryId,
      name: name ?? this.name,
      sku: sku is String? ? sku : this.sku,
      barcode: barcode is String? ? barcode : this.barcode,
      price: price ?? this.price,
      cost: cost is double? ? cost : this.cost,
      taxGroupId: taxGroupId is _i1.UuidValue? ? taxGroupId : this.taxGroupId,
      trackStock: trackStock ?? this.trackStock,
      soldByWeight: soldByWeight ?? this.soldByWeight,
      imagePath: imagePath is String? ? imagePath : this.imagePath,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ItemUpdateTable extends _i1.UpdateTable<ItemTable> {
  ItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> categoryId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.categoryId,
    value,
  );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> sku(String? value) => _i1.ColumnValue(
    table.sku,
    value,
  );

  _i1.ColumnValue<String, String> barcode(String? value) => _i1.ColumnValue(
    table.barcode,
    value,
  );

  _i1.ColumnValue<double, double> price(double value) => _i1.ColumnValue(
    table.price,
    value,
  );

  _i1.ColumnValue<double, double> cost(double? value) => _i1.ColumnValue(
    table.cost,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> taxGroupId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.taxGroupId,
    value,
  );

  _i1.ColumnValue<bool, bool> trackStock(bool value) => _i1.ColumnValue(
    table.trackStock,
    value,
  );

  _i1.ColumnValue<bool, bool> soldByWeight(bool value) => _i1.ColumnValue(
    table.soldByWeight,
    value,
  );

  _i1.ColumnValue<String, String> imagePath(String? value) => _i1.ColumnValue(
    table.imagePath,
    value,
  );

  _i1.ColumnValue<bool, bool> active(bool value) => _i1.ColumnValue(
    table.active,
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

class ItemTable extends _i1.Table<int?> {
  ItemTable({super.tableRelation}) : super(tableName: 'items') {
    updateTable = ItemUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    categoryId = _i1.ColumnUuid(
      'categoryId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    sku = _i1.ColumnString(
      'sku',
      this,
    );
    barcode = _i1.ColumnString(
      'barcode',
      this,
    );
    price = _i1.ColumnDouble(
      'price',
      this,
      hasDefault: true,
    );
    cost = _i1.ColumnDouble(
      'cost',
      this,
    );
    taxGroupId = _i1.ColumnUuid(
      'taxGroupId',
      this,
    );
    trackStock = _i1.ColumnBool(
      'trackStock',
      this,
      hasDefault: true,
    );
    soldByWeight = _i1.ColumnBool(
      'soldByWeight',
      this,
      hasDefault: true,
    );
    imagePath = _i1.ColumnString(
      'imagePath',
      this,
    );
    active = _i1.ColumnBool(
      'active',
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

  late final ItemUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid categoryId;

  late final _i1.ColumnString name;

  late final _i1.ColumnString sku;

  late final _i1.ColumnString barcode;

  late final _i1.ColumnDouble price;

  late final _i1.ColumnDouble cost;

  late final _i1.ColumnUuid taxGroupId;

  late final _i1.ColumnBool trackStock;

  late final _i1.ColumnBool soldByWeight;

  late final _i1.ColumnString imagePath;

  late final _i1.ColumnBool active;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    categoryId,
    name,
    sku,
    barcode,
    price,
    cost,
    taxGroupId,
    trackStock,
    soldByWeight,
    imagePath,
    active,
    createdAt,
    updatedAt,
  ];
}

class ItemInclude extends _i1.IncludeObject {
  ItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Item.t;
}

class ItemIncludeList extends _i1.IncludeList {
  ItemIncludeList._({
    _i1.WhereExpressionBuilder<ItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Item.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Item.t;
}

class ItemRepository {
  const ItemRepository._();

  /// Returns a list of [Item]s matching the given query parameters.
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
  Future<List<Item>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Item>(
      where: where?.call(Item.t),
      orderBy: orderBy?.call(Item.t),
      orderByList: orderByList?.call(Item.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Item] matching the given query parameters.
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
  Future<Item?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Item>(
      where: where?.call(Item.t),
      orderBy: orderBy?.call(Item.t),
      orderByList: orderByList?.call(Item.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Item] by its [id] or null if no such row exists.
  Future<Item?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Item>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Item]s in the list and returns the inserted rows.
  ///
  /// The returned [Item]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Item>> insert(
    _i1.DatabaseSession session,
    List<Item> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Item>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Item] and returns the inserted row.
  ///
  /// The returned [Item] will have its `id` field set.
  Future<Item> insertRow(
    _i1.DatabaseSession session,
    Item row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Item>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Item]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Item>> update(
    _i1.DatabaseSession session,
    List<Item> rows, {
    _i1.ColumnSelections<ItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Item>(
      rows,
      columns: columns?.call(Item.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Item]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Item> updateRow(
    _i1.DatabaseSession session,
    Item row, {
    _i1.ColumnSelections<ItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Item>(
      row,
      columns: columns?.call(Item.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Item] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Item?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Item>(
      id,
      columnValues: columnValues(Item.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Item]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Item>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Item>(
      columnValues: columnValues(Item.t.updateTable),
      where: where(Item.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Item.t),
      orderByList: orderByList?.call(Item.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Item]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Item>> delete(
    _i1.DatabaseSession session,
    List<Item> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Item>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Item].
  Future<Item> deleteRow(
    _i1.DatabaseSession session,
    Item row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Item>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Item>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Item>(
      where: where(Item.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Item>(
      where: where?.call(Item.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Item] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Item>(
      where: where(Item.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
