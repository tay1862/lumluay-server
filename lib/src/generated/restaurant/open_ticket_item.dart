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

abstract class OpenTicketItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  OpenTicketItem._({
    this.id,
    required this.ticketId,
    this.itemId,
    this.variantId,
    required this.name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? total,
    this.modifiers,
    this.notes,
    String? kdsStatus,
    this.kdsStation,
    required this.createdAt,
  }) : quantity = quantity ?? 1.0,
       unitPrice = unitPrice ?? 0.0,
       discount = discount ?? 0.0,
       total = total ?? 0.0,
       kdsStatus = kdsStatus ?? 'pending';

  factory OpenTicketItem({
    int? id,
    required _i1.UuidValue ticketId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    required String name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? total,
    String? modifiers,
    String? notes,
    String? kdsStatus,
    String? kdsStation,
    required DateTime createdAt,
  }) = _OpenTicketItemImpl;

  factory OpenTicketItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpenTicketItem(
      id: jsonSerialization['id'] as int?,
      ticketId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['ticketId'],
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
      total: (jsonSerialization['total'] as num?)?.toDouble(),
      modifiers: jsonSerialization['modifiers'] as String?,
      notes: jsonSerialization['notes'] as String?,
      kdsStatus: jsonSerialization['kdsStatus'] as String?,
      kdsStation: jsonSerialization['kdsStation'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = OpenTicketItemTable();

  static const db = OpenTicketItemRepository._();

  @override
  int? id;

  _i1.UuidValue ticketId;

  _i1.UuidValue? itemId;

  _i1.UuidValue? variantId;

  String name;

  double quantity;

  double unitPrice;

  double discount;

  double total;

  String? modifiers;

  String? notes;

  String kdsStatus;

  String? kdsStation;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [OpenTicketItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  OpenTicketItem copyWith({
    int? id,
    _i1.UuidValue? ticketId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    String? name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? total,
    String? modifiers,
    String? notes,
    String? kdsStatus,
    String? kdsStation,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpenTicketItem',
      if (id != null) 'id': id,
      'ticketId': ticketId.toJson(),
      if (itemId != null) 'itemId': itemId?.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'name': name,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'discount': discount,
      'total': total,
      if (modifiers != null) 'modifiers': modifiers,
      if (notes != null) 'notes': notes,
      'kdsStatus': kdsStatus,
      if (kdsStation != null) 'kdsStation': kdsStation,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpenTicketItem',
      if (id != null) 'id': id,
      'ticketId': ticketId.toJson(),
      if (itemId != null) 'itemId': itemId?.toJson(),
      if (variantId != null) 'variantId': variantId?.toJson(),
      'name': name,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'discount': discount,
      'total': total,
      if (modifiers != null) 'modifiers': modifiers,
      if (notes != null) 'notes': notes,
      'kdsStatus': kdsStatus,
      if (kdsStation != null) 'kdsStation': kdsStation,
      'createdAt': createdAt.toJson(),
    };
  }

  static OpenTicketItemInclude include() {
    return OpenTicketItemInclude._();
  }

  static OpenTicketItemIncludeList includeList({
    _i1.WhereExpressionBuilder<OpenTicketItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OpenTicketItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OpenTicketItemTable>? orderByList,
    OpenTicketItemInclude? include,
  }) {
    return OpenTicketItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OpenTicketItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(OpenTicketItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpenTicketItemImpl extends OpenTicketItem {
  _OpenTicketItemImpl({
    int? id,
    required _i1.UuidValue ticketId,
    _i1.UuidValue? itemId,
    _i1.UuidValue? variantId,
    required String name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? total,
    String? modifiers,
    String? notes,
    String? kdsStatus,
    String? kdsStation,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ticketId: ticketId,
         itemId: itemId,
         variantId: variantId,
         name: name,
         quantity: quantity,
         unitPrice: unitPrice,
         discount: discount,
         total: total,
         modifiers: modifiers,
         notes: notes,
         kdsStatus: kdsStatus,
         kdsStation: kdsStation,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OpenTicketItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  OpenTicketItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? ticketId,
    Object? itemId = _Undefined,
    Object? variantId = _Undefined,
    String? name,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? total,
    Object? modifiers = _Undefined,
    Object? notes = _Undefined,
    String? kdsStatus,
    Object? kdsStation = _Undefined,
    DateTime? createdAt,
  }) {
    return OpenTicketItem(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      itemId: itemId is _i1.UuidValue? ? itemId : this.itemId,
      variantId: variantId is _i1.UuidValue? ? variantId : this.variantId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      modifiers: modifiers is String? ? modifiers : this.modifiers,
      notes: notes is String? ? notes : this.notes,
      kdsStatus: kdsStatus ?? this.kdsStatus,
      kdsStation: kdsStation is String? ? kdsStation : this.kdsStation,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class OpenTicketItemUpdateTable extends _i1.UpdateTable<OpenTicketItemTable> {
  OpenTicketItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> ticketId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.ticketId,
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

  _i1.ColumnValue<String, String> kdsStatus(String value) => _i1.ColumnValue(
    table.kdsStatus,
    value,
  );

  _i1.ColumnValue<String, String> kdsStation(String? value) => _i1.ColumnValue(
    table.kdsStation,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class OpenTicketItemTable extends _i1.Table<int?> {
  OpenTicketItemTable({super.tableRelation})
    : super(tableName: 'open_ticket_items') {
    updateTable = OpenTicketItemUpdateTable(this);
    ticketId = _i1.ColumnUuid(
      'ticketId',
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
    kdsStatus = _i1.ColumnString(
      'kdsStatus',
      this,
      hasDefault: true,
    );
    kdsStation = _i1.ColumnString(
      'kdsStation',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final OpenTicketItemUpdateTable updateTable;

  late final _i1.ColumnUuid ticketId;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid variantId;

  late final _i1.ColumnString name;

  late final _i1.ColumnDouble quantity;

  late final _i1.ColumnDouble unitPrice;

  late final _i1.ColumnDouble discount;

  late final _i1.ColumnDouble total;

  late final _i1.ColumnString modifiers;

  late final _i1.ColumnString notes;

  late final _i1.ColumnString kdsStatus;

  late final _i1.ColumnString kdsStation;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    ticketId,
    itemId,
    variantId,
    name,
    quantity,
    unitPrice,
    discount,
    total,
    modifiers,
    notes,
    kdsStatus,
    kdsStation,
    createdAt,
  ];
}

class OpenTicketItemInclude extends _i1.IncludeObject {
  OpenTicketItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => OpenTicketItem.t;
}

class OpenTicketItemIncludeList extends _i1.IncludeList {
  OpenTicketItemIncludeList._({
    _i1.WhereExpressionBuilder<OpenTicketItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OpenTicketItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => OpenTicketItem.t;
}

class OpenTicketItemRepository {
  const OpenTicketItemRepository._();

  /// Returns a list of [OpenTicketItem]s matching the given query parameters.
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
  Future<List<OpenTicketItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OpenTicketItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OpenTicketItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OpenTicketItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OpenTicketItem>(
      where: where?.call(OpenTicketItem.t),
      orderBy: orderBy?.call(OpenTicketItem.t),
      orderByList: orderByList?.call(OpenTicketItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [OpenTicketItem] matching the given query parameters.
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
  Future<OpenTicketItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OpenTicketItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<OpenTicketItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OpenTicketItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OpenTicketItem>(
      where: where?.call(OpenTicketItem.t),
      orderBy: orderBy?.call(OpenTicketItem.t),
      orderByList: orderByList?.call(OpenTicketItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OpenTicketItem] by its [id] or null if no such row exists.
  Future<OpenTicketItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OpenTicketItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OpenTicketItem]s in the list and returns the inserted rows.
  ///
  /// The returned [OpenTicketItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<OpenTicketItem>> insert(
    _i1.DatabaseSession session,
    List<OpenTicketItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<OpenTicketItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [OpenTicketItem] and returns the inserted row.
  ///
  /// The returned [OpenTicketItem] will have its `id` field set.
  Future<OpenTicketItem> insertRow(
    _i1.DatabaseSession session,
    OpenTicketItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<OpenTicketItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [OpenTicketItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<OpenTicketItem>> update(
    _i1.DatabaseSession session,
    List<OpenTicketItem> rows, {
    _i1.ColumnSelections<OpenTicketItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<OpenTicketItem>(
      rows,
      columns: columns?.call(OpenTicketItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OpenTicketItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OpenTicketItem> updateRow(
    _i1.DatabaseSession session,
    OpenTicketItem row, {
    _i1.ColumnSelections<OpenTicketItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<OpenTicketItem>(
      row,
      columns: columns?.call(OpenTicketItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OpenTicketItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OpenTicketItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<OpenTicketItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<OpenTicketItem>(
      id,
      columnValues: columnValues(OpenTicketItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OpenTicketItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<OpenTicketItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<OpenTicketItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<OpenTicketItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OpenTicketItemTable>? orderBy,
    _i1.OrderByListBuilder<OpenTicketItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<OpenTicketItem>(
      columnValues: columnValues(OpenTicketItem.t.updateTable),
      where: where(OpenTicketItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OpenTicketItem.t),
      orderByList: orderByList?.call(OpenTicketItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [OpenTicketItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<OpenTicketItem>> delete(
    _i1.DatabaseSession session,
    List<OpenTicketItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<OpenTicketItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [OpenTicketItem].
  Future<OpenTicketItem> deleteRow(
    _i1.DatabaseSession session,
    OpenTicketItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OpenTicketItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<OpenTicketItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OpenTicketItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<OpenTicketItem>(
      where: where(OpenTicketItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OpenTicketItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<OpenTicketItem>(
      where: where?.call(OpenTicketItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OpenTicketItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OpenTicketItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OpenTicketItem>(
      where: where(OpenTicketItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
