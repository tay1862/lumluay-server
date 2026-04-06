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

abstract class Variant
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Variant._({
    this.id,
    required this.variantGroupId,
    required this.itemId,
    required this.name,
    this.sku,
    this.barcode,
    double? price,
    this.cost,
    required this.createdAt,
    required this.updatedAt,
  }) : price = price ?? 0.0;

  factory Variant({
    int? id,
    required _i1.UuidValue variantGroupId,
    required _i1.UuidValue itemId,
    required String name,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _VariantImpl;

  factory Variant.fromJson(Map<String, dynamic> jsonSerialization) {
    return Variant(
      id: jsonSerialization['id'] as int?,
      variantGroupId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['variantGroupId'],
      ),
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      name: jsonSerialization['name'] as String,
      sku: jsonSerialization['sku'] as String?,
      barcode: jsonSerialization['barcode'] as String?,
      price: (jsonSerialization['price'] as num?)?.toDouble(),
      cost: (jsonSerialization['cost'] as num?)?.toDouble(),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = VariantTable();

  static const db = VariantRepository._();

  @override
  int? id;

  _i1.UuidValue variantGroupId;

  _i1.UuidValue itemId;

  String name;

  String? sku;

  String? barcode;

  double price;

  double? cost;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Variant]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Variant copyWith({
    int? id,
    _i1.UuidValue? variantGroupId,
    _i1.UuidValue? itemId,
    String? name,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Variant',
      if (id != null) 'id': id,
      'variantGroupId': variantGroupId.toJson(),
      'itemId': itemId.toJson(),
      'name': name,
      if (sku != null) 'sku': sku,
      if (barcode != null) 'barcode': barcode,
      'price': price,
      if (cost != null) 'cost': cost,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Variant',
      if (id != null) 'id': id,
      'variantGroupId': variantGroupId.toJson(),
      'itemId': itemId.toJson(),
      'name': name,
      if (sku != null) 'sku': sku,
      if (barcode != null) 'barcode': barcode,
      'price': price,
      if (cost != null) 'cost': cost,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static VariantInclude include() {
    return VariantInclude._();
  }

  static VariantIncludeList includeList({
    _i1.WhereExpressionBuilder<VariantTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VariantTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VariantTable>? orderByList,
    VariantInclude? include,
  }) {
    return VariantIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Variant.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Variant.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VariantImpl extends Variant {
  _VariantImpl({
    int? id,
    required _i1.UuidValue variantGroupId,
    required _i1.UuidValue itemId,
    required String name,
    String? sku,
    String? barcode,
    double? price,
    double? cost,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         variantGroupId: variantGroupId,
         itemId: itemId,
         name: name,
         sku: sku,
         barcode: barcode,
         price: price,
         cost: cost,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Variant]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Variant copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? variantGroupId,
    _i1.UuidValue? itemId,
    String? name,
    Object? sku = _Undefined,
    Object? barcode = _Undefined,
    double? price,
    Object? cost = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Variant(
      id: id is int? ? id : this.id,
      variantGroupId: variantGroupId ?? this.variantGroupId,
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      sku: sku is String? ? sku : this.sku,
      barcode: barcode is String? ? barcode : this.barcode,
      price: price ?? this.price,
      cost: cost is double? ? cost : this.cost,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class VariantUpdateTable extends _i1.UpdateTable<VariantTable> {
  VariantUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> variantGroupId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.variantGroupId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> itemId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.itemId,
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

class VariantTable extends _i1.Table<int?> {
  VariantTable({super.tableRelation}) : super(tableName: 'variants') {
    updateTable = VariantUpdateTable(this);
    variantGroupId = _i1.ColumnUuid(
      'variantGroupId',
      this,
    );
    itemId = _i1.ColumnUuid(
      'itemId',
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
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final VariantUpdateTable updateTable;

  late final _i1.ColumnUuid variantGroupId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnString name;

  late final _i1.ColumnString sku;

  late final _i1.ColumnString barcode;

  late final _i1.ColumnDouble price;

  late final _i1.ColumnDouble cost;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    variantGroupId,
    itemId,
    name,
    sku,
    barcode,
    price,
    cost,
    createdAt,
    updatedAt,
  ];
}

class VariantInclude extends _i1.IncludeObject {
  VariantInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Variant.t;
}

class VariantIncludeList extends _i1.IncludeList {
  VariantIncludeList._({
    _i1.WhereExpressionBuilder<VariantTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Variant.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Variant.t;
}

class VariantRepository {
  const VariantRepository._();

  /// Returns a list of [Variant]s matching the given query parameters.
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
  Future<List<Variant>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VariantTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VariantTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VariantTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Variant>(
      where: where?.call(Variant.t),
      orderBy: orderBy?.call(Variant.t),
      orderByList: orderByList?.call(Variant.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Variant] matching the given query parameters.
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
  Future<Variant?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VariantTable>? where,
    int? offset,
    _i1.OrderByBuilder<VariantTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VariantTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Variant>(
      where: where?.call(Variant.t),
      orderBy: orderBy?.call(Variant.t),
      orderByList: orderByList?.call(Variant.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Variant] by its [id] or null if no such row exists.
  Future<Variant?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Variant>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Variant]s in the list and returns the inserted rows.
  ///
  /// The returned [Variant]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Variant>> insert(
    _i1.DatabaseSession session,
    List<Variant> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Variant>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Variant] and returns the inserted row.
  ///
  /// The returned [Variant] will have its `id` field set.
  Future<Variant> insertRow(
    _i1.DatabaseSession session,
    Variant row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Variant>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Variant]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Variant>> update(
    _i1.DatabaseSession session,
    List<Variant> rows, {
    _i1.ColumnSelections<VariantTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Variant>(
      rows,
      columns: columns?.call(Variant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Variant]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Variant> updateRow(
    _i1.DatabaseSession session,
    Variant row, {
    _i1.ColumnSelections<VariantTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Variant>(
      row,
      columns: columns?.call(Variant.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Variant] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Variant?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<VariantUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Variant>(
      id,
      columnValues: columnValues(Variant.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Variant]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Variant>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<VariantUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<VariantTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VariantTable>? orderBy,
    _i1.OrderByListBuilder<VariantTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Variant>(
      columnValues: columnValues(Variant.t.updateTable),
      where: where(Variant.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Variant.t),
      orderByList: orderByList?.call(Variant.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Variant]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Variant>> delete(
    _i1.DatabaseSession session,
    List<Variant> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Variant>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Variant].
  Future<Variant> deleteRow(
    _i1.DatabaseSession session,
    Variant row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Variant>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Variant>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<VariantTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Variant>(
      where: where(Variant.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VariantTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Variant>(
      where: where?.call(Variant.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Variant] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<VariantTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Variant>(
      where: where(Variant.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
