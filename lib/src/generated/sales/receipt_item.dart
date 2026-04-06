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

abstract class ReceiptItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ReceiptItem._({
    this.id,
    required this.receiptId,
    this.itemId,
    this.variantId,
    required this.name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? tax,
    double? total,
    this.modifiers,
    this.notes,
    required this.createdAt,
  }) : quantity = quantity ?? 1.0,
       unitPrice = unitPrice ?? 0.0,
       discount = discount ?? 0.0,
       tax = tax ?? 0.0,
       total = total ?? 0.0;

  factory ReceiptItem({
    int? id,
    required _i1.UuidValue receiptId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    required String name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? tax,
    double? total,
    String? modifiers,
    String? notes,
    required DateTime createdAt,
  }) = _ReceiptItemImpl;

  factory ReceiptItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReceiptItem(
      id: jsonSerialization['id'] as int?,
      receiptId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['receiptId'],
      ),
      itemId: jsonSerialization['itemId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      variantId: jsonSerialization['variantId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['variantId']),
      name: jsonSerialization['name'] as String,
      quantity: (jsonSerialization['quantity'] as num?)?.toDouble(),
      unitPrice: (jsonSerialization['unitPrice'] as num?)?.toDouble(),
      discount: (jsonSerialization['discount'] as num?)?.toDouble(),
      tax: (jsonSerialization['tax'] as num?)?.toDouble(),
      total: (jsonSerialization['total'] as num?)?.toDouble(),
      modifiers: jsonSerialization['modifiers'] as String?,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ReceiptItemTable();

  static const db = ReceiptItemRepository._();

  @override
  int? id;

  _i1.UuidValue receiptId;

  _i1.UuidValue? itemId;

  _i1.UuidValue? variantId;

  String name;

  double quantity;

  double unitPrice;

  double discount;

  double tax;

  double total;

  String? modifiers;

  String? notes;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ReceiptItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ReceiptItem copyWith({
    int? id,
    _i1.UuidValue? receiptId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    String? name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? tax,
    double? total,
    String? modifiers,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReceiptItem',
      if (id != null) 'id': id,
      'receiptId': receiptId.toJson(),
      if (itemId != null) 'itemId': itemId?.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'name': name,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'discount': discount,
      'tax': tax,
      'total': total,
      if (modifiers != null) 'modifiers': modifiers,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReceiptItem',
      if (id != null) 'id': id,
      'receiptId': receiptId.toJson(),
      if (itemId != null) 'itemId': itemId?.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'name': name,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'discount': discount,
      'tax': tax,
      'total': total,
      if (modifiers != null) 'modifiers': modifiers,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static ReceiptItemInclude include() {
    return ReceiptItemInclude._();
  }

  static ReceiptItemIncludeList includeList({
    _i1.WhereExpressionBuilder<ReceiptItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReceiptItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReceiptItemTable>? orderByList,
    ReceiptItemInclude? include,
  }) {
    return ReceiptItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReceiptItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ReceiptItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReceiptItemImpl extends ReceiptItem {
  _ReceiptItemImpl({
    int? id,
    required _i1.UuidValue receiptId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    required String name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? tax,
    double? total,
    String? modifiers,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         receiptId: receiptId,
         itemId: itemId,
         variantId: variantId,
         name: name,
         quantity: quantity,
         unitPrice: unitPrice,
         discount: discount,
         tax: tax,
         total: total,
         modifiers: modifiers,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReceiptItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ReceiptItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? receiptId,
    Object? itemId = _Undefined,
    Object? variantId = _Undefined,
    String? name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? tax,
    double? total,
    Object? modifiers = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return ReceiptItem(
      id: id is int? ? id : this.id,
      receiptId: receiptId ?? this.receiptId,
      itemId: itemId is _i1.UuidValue? ? itemId : this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discount: discount ?? this.discount,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      modifiers: modifiers is String? ? modifiers : this.modifiers,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ReceiptItemUpdateTable extends _i1.UpdateTable<ReceiptItemTable> {
  ReceiptItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> receiptId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.receiptId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> itemId(_i1.UuidValue? value) =>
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

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<double, double> quantity(double value) => _i1.ColumnValue(
    table.quantity,
    value,
  );

  _i1.ColumnValue<double, double> unitPrice(double value) => _i1.ColumnValue(
    table.unitPrice,
    value,
  );

  _i1.ColumnValue<double, double> discount(double value) => _i1.ColumnValue(
    table.discount,
    value,
  );

  _i1.ColumnValue<double, double> tax(double value) => _i1.ColumnValue(
    table.tax,
    value,
  );

  _i1.ColumnValue<double, double> total(double value) => _i1.ColumnValue(
    table.total,
    value,
  );

  _i1.ColumnValue<String, String> modifiers(String? value) => _i1.ColumnValue(
    table.modifiers,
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

class ReceiptItemTable extends _i1.Table<int?> {
  ReceiptItemTable({super.tableRelation}) : super(tableName: 'receipt_items') {
    updateTable = ReceiptItemUpdateTable(this);
    receiptId = _i1.ColumnUuid(
      'receiptId',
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
    name = _i1.ColumnString(
      'name',
      this,
    );
    quantity = _i1.ColumnDouble(
      'quantity',
      this,
      hasDefault: true,
    );
    unitPrice = _i1.ColumnDouble(
      'unitPrice',
      this,
      hasDefault: true,
    );
    discount = _i1.ColumnDouble(
      'discount',
      this,
      hasDefault: true,
    );
    tax = _i1.ColumnDouble(
      'tax',
      this,
      hasDefault: true,
    );
    total = _i1.ColumnDouble(
      'total',
      this,
      hasDefault: true,
    );
    modifiers = _i1.ColumnString(
      'modifiers',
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

  late final ReceiptItemUpdateTable updateTable;

  late final _i1.ColumnUuid receiptId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnString name;

  late final _i1.ColumnDouble quantity;

  late final _i1.ColumnDouble unitPrice;

  late final _i1.ColumnDouble discount;

  late final _i1.ColumnDouble tax;

  late final _i1.ColumnDouble total;

  late final _i1.ColumnString modifiers;

  late final _i1.ColumnString notes;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    receiptId,
    itemId,
    variantId,
    name,
    quantity,
    unitPrice,
    discount,
    tax,
    total,
    modifiers,
    notes,
    createdAt,
  ];
}

class ReceiptItemInclude extends _i1.IncludeObject {
  ReceiptItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ReceiptItem.t;
}

class ReceiptItemIncludeList extends _i1.IncludeList {
  ReceiptItemIncludeList._({
    _i1.WhereExpressionBuilder<ReceiptItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReceiptItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ReceiptItem.t;
}

class ReceiptItemRepository {
  const ReceiptItemRepository._();

  /// Returns a list of [ReceiptItem]s matching the given query parameters.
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
  Future<List<ReceiptItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ReceiptItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReceiptItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReceiptItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReceiptItem>(
      where: where?.call(ReceiptItem.t),
      orderBy: orderBy?.call(ReceiptItem.t),
      orderByList: orderByList?.call(ReceiptItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ReceiptItem] matching the given query parameters.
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
  Future<ReceiptItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ReceiptItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<ReceiptItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReceiptItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReceiptItem>(
      where: where?.call(ReceiptItem.t),
      orderBy: orderBy?.call(ReceiptItem.t),
      orderByList: orderByList?.call(ReceiptItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReceiptItem] by its [id] or null if no such row exists.
  Future<ReceiptItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReceiptItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReceiptItem]s in the list and returns the inserted rows.
  ///
  /// The returned [ReceiptItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ReceiptItem>> insert(
    _i1.DatabaseSession session,
    List<ReceiptItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ReceiptItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ReceiptItem] and returns the inserted row.
  ///
  /// The returned [ReceiptItem] will have its `id` field set.
  Future<ReceiptItem> insertRow(
    _i1.DatabaseSession session,
    ReceiptItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReceiptItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ReceiptItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ReceiptItem>> update(
    _i1.DatabaseSession session,
    List<ReceiptItem> rows, {
    _i1.ColumnSelections<ReceiptItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ReceiptItem>(
      rows,
      columns: columns?.call(ReceiptItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReceiptItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReceiptItem> updateRow(
    _i1.DatabaseSession session,
    ReceiptItem row, {
    _i1.ColumnSelections<ReceiptItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReceiptItem>(
      row,
      columns: columns?.call(ReceiptItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReceiptItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReceiptItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ReceiptItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ReceiptItem>(
      id,
      columnValues: columnValues(ReceiptItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReceiptItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ReceiptItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ReceiptItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ReceiptItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReceiptItemTable>? orderBy,
    _i1.OrderByListBuilder<ReceiptItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ReceiptItem>(
      columnValues: columnValues(ReceiptItem.t.updateTable),
      where: where(ReceiptItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReceiptItem.t),
      orderByList: orderByList?.call(ReceiptItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ReceiptItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ReceiptItem>> delete(
    _i1.DatabaseSession session,
    List<ReceiptItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ReceiptItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ReceiptItem].
  Future<ReceiptItem> deleteRow(
    _i1.DatabaseSession session,
    ReceiptItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReceiptItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ReceiptItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ReceiptItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ReceiptItem>(
      where: where(ReceiptItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ReceiptItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ReceiptItem>(
      where: where?.call(ReceiptItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReceiptItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ReceiptItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReceiptItem>(
      where: where(ReceiptItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
