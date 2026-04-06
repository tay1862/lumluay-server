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

abstract class Receipt
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Receipt._({
    this.id,
    required this.storeId,
    required this.receiptNumber,
    required this.employeeId,
    this.customerId,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? currency,
    double? exchangeRate,
    String? diningOption,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : subtotal = subtotal ?? 0.0,
       discountTotal = discountTotal ?? 0.0,
       taxTotal = taxTotal ?? 0.0,
       total = total ?? 0.0,
       currency = currency ?? 'LAK',
       exchangeRate = exchangeRate ?? 1.0,
       diningOption = diningOption ?? 'dine_in',
       status = status ?? 'completed';

  factory Receipt({
    int? id,
    required _i1.UuidValue storeId,
    required String receiptNumber,
    required _i1.UuidValue employeeId,
    _i1.UuidValue? customerId,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? currency,
    double? exchangeRate,
    String? diningOption,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ReceiptImpl;

  factory Receipt.fromJson(Map<String, dynamic> jsonSerialization) {
    return Receipt(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      receiptNumber: jsonSerialization['receiptNumber'] as String,
      employeeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['employeeId'],
      ),
      customerId: jsonSerialization['customerId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['customerId'],
            ),
      subtotal: (jsonSerialization['subtotal'] as num?)?.toDouble(),
      discountTotal: (jsonSerialization['discountTotal'] as num?)?.toDouble(),
      taxTotal: (jsonSerialization['taxTotal'] as num?)?.toDouble(),
      total: (jsonSerialization['total'] as num?)?.toDouble(),
      currency: jsonSerialization['currency'] as String?,
      exchangeRate: (jsonSerialization['exchangeRate'] as num?)?.toDouble(),
      diningOption: jsonSerialization['diningOption'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ReceiptTable();

  static const db = ReceiptRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  String receiptNumber;

  _i1.UuidValue employeeId;

  _i1.UuidValue? customerId;

  double subtotal;

  double discountTotal;

  double taxTotal;

  double total;

  String currency;

  double exchangeRate;

  String diningOption;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Receipt]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Receipt copyWith({
    int? id,
    _i1.UuidValue? storeId,
    String? receiptNumber,
    _i1.UuidValue? employeeId,
    _i1.UuidValue? customerId,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? currency,
    double? exchangeRate,
    String? diningOption,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Receipt',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'receiptNumber': receiptNumber,
      'employeeId': employeeId.toJson(),
      if (customerId != null) 'customerId': customerId?.toJson(),
      'subtotal': subtotal,
      'discountTotal': discountTotal,
      'taxTotal': taxTotal,
      'total': total,
      'currency': currency,
      'exchangeRate': exchangeRate,
      'diningOption': diningOption,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Receipt',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'receiptNumber': receiptNumber,
      'employeeId': employeeId.toJson(),
      if (customerId != null) 'customerId': customerId?.toJson(),
      'subtotal': subtotal,
      'discountTotal': discountTotal,
      'taxTotal': taxTotal,
      'total': total,
      'currency': currency,
      'exchangeRate': exchangeRate,
      'diningOption': diningOption,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ReceiptInclude include() {
    return ReceiptInclude._();
  }

  static ReceiptIncludeList includeList({
    _i1.WhereExpressionBuilder<ReceiptTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReceiptTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReceiptTable>? orderByList,
    ReceiptInclude? include,
  }) {
    return ReceiptIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Receipt.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Receipt.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReceiptImpl extends Receipt {
  _ReceiptImpl({
    int? id,
    required _i1.UuidValue storeId,
    required String receiptNumber,
    required _i1.UuidValue employeeId,
    _i1.UuidValue? customerId,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? currency,
    double? exchangeRate,
    String? diningOption,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         receiptNumber: receiptNumber,
         employeeId: employeeId,
         customerId: customerId,
         subtotal: subtotal,
         discountTotal: discountTotal,
         taxTotal: taxTotal,
         total: total,
         currency: currency,
         exchangeRate: exchangeRate,
         diningOption: diningOption,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Receipt]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Receipt copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    String? receiptNumber,
    _i1.UuidValue? employeeId,
    Object? customerId = _Undefined,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? currency,
    double? exchangeRate,
    String? diningOption,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Receipt(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      employeeId: employeeId ?? this.employeeId,
      customerId: customerId is _i1.UuidValue? ? customerId : this.customerId,
      subtotal: subtotal ?? this.subtotal,
      discountTotal: discountTotal ?? this.discountTotal,
      taxTotal: taxTotal ?? this.taxTotal,
      total: total ?? this.total,
      currency: currency ?? this.currency,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      diningOption: diningOption ?? this.diningOption,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ReceiptUpdateTable extends _i1.UpdateTable<ReceiptTable> {
  ReceiptUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<String, String> receiptNumber(String value) =>
      _i1.ColumnValue(
        table.receiptNumber,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> employeeId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.employeeId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> customerId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.customerId,
    value,
  );

  _i1.ColumnValue<double, double> subtotal(double value) => _i1.ColumnValue(
    table.subtotal,
    value,
  );

  _i1.ColumnValue<double, double> discountTotal(double value) =>
      _i1.ColumnValue(
        table.discountTotal,
        value,
      );

  _i1.ColumnValue<double, double> taxTotal(double value) => _i1.ColumnValue(
    table.taxTotal,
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

  _i1.ColumnValue<double, double> exchangeRate(double value) => _i1.ColumnValue(
    table.exchangeRate,
    value,
  );

  _i1.ColumnValue<String, String> diningOption(String value) => _i1.ColumnValue(
    table.diningOption,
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

class ReceiptTable extends _i1.Table<int?> {
  ReceiptTable({super.tableRelation}) : super(tableName: 'receipts') {
    updateTable = ReceiptUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    receiptNumber = _i1.ColumnString(
      'receiptNumber',
      this,
    );
    employeeId = _i1.ColumnUuid(
      'employeeId',
      this,
    );
    customerId = _i1.ColumnUuid(
      'customerId',
      this,
    );
    subtotal = _i1.ColumnDouble(
      'subtotal',
      this,
      hasDefault: true,
    );
    discountTotal = _i1.ColumnDouble(
      'discountTotal',
      this,
      hasDefault: true,
    );
    taxTotal = _i1.ColumnDouble(
      'taxTotal',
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
    exchangeRate = _i1.ColumnDouble(
      'exchangeRate',
      this,
      hasDefault: true,
    );
    diningOption = _i1.ColumnString(
      'diningOption',
      this,
      hasDefault: true,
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

  late final ReceiptUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnString receiptNumber;

  late final _i1.ColumnUuid employeeId;

  late final _i1.ColumnUuid customerId;

  late final _i1.ColumnDouble subtotal;

  late final _i1.ColumnDouble discountTotal;

  late final _i1.ColumnDouble taxTotal;

  late final _i1.ColumnDouble total;

  late final _i1.ColumnString currency;

  late final _i1.ColumnDouble exchangeRate;

  late final _i1.ColumnString diningOption;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    receiptNumber,
    employeeId,
    customerId,
    subtotal,
    discountTotal,
    taxTotal,
    total,
    currency,
    exchangeRate,
    diningOption,
    status,
    createdAt,
    updatedAt,
  ];
}

class ReceiptInclude extends _i1.IncludeObject {
  ReceiptInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Receipt.t;
}

class ReceiptIncludeList extends _i1.IncludeList {
  ReceiptIncludeList._({
    _i1.WhereExpressionBuilder<ReceiptTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Receipt.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Receipt.t;
}

class ReceiptRepository {
  const ReceiptRepository._();

  /// Returns a list of [Receipt]s matching the given query parameters.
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
  Future<List<Receipt>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ReceiptTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReceiptTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReceiptTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Receipt>(
      where: where?.call(Receipt.t),
      orderBy: orderBy?.call(Receipt.t),
      orderByList: orderByList?.call(Receipt.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Receipt] matching the given query parameters.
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
  Future<Receipt?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ReceiptTable>? where,
    int? offset,
    _i1.OrderByBuilder<ReceiptTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReceiptTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Receipt>(
      where: where?.call(Receipt.t),
      orderBy: orderBy?.call(Receipt.t),
      orderByList: orderByList?.call(Receipt.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Receipt] by its [id] or null if no such row exists.
  Future<Receipt?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Receipt>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Receipt]s in the list and returns the inserted rows.
  ///
  /// The returned [Receipt]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Receipt>> insert(
    _i1.DatabaseSession session,
    List<Receipt> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Receipt>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Receipt] and returns the inserted row.
  ///
  /// The returned [Receipt] will have its `id` field set.
  Future<Receipt> insertRow(
    _i1.DatabaseSession session,
    Receipt row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Receipt>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Receipt]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Receipt>> update(
    _i1.DatabaseSession session,
    List<Receipt> rows, {
    _i1.ColumnSelections<ReceiptTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Receipt>(
      rows,
      columns: columns?.call(Receipt.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Receipt]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Receipt> updateRow(
    _i1.DatabaseSession session,
    Receipt row, {
    _i1.ColumnSelections<ReceiptTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Receipt>(
      row,
      columns: columns?.call(Receipt.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Receipt] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Receipt?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ReceiptUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Receipt>(
      id,
      columnValues: columnValues(Receipt.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Receipt]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Receipt>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ReceiptUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ReceiptTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReceiptTable>? orderBy,
    _i1.OrderByListBuilder<ReceiptTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Receipt>(
      columnValues: columnValues(Receipt.t.updateTable),
      where: where(Receipt.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Receipt.t),
      orderByList: orderByList?.call(Receipt.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Receipt]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Receipt>> delete(
    _i1.DatabaseSession session,
    List<Receipt> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Receipt>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Receipt].
  Future<Receipt> deleteRow(
    _i1.DatabaseSession session,
    Receipt row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Receipt>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Receipt>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ReceiptTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Receipt>(
      where: where(Receipt.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ReceiptTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Receipt>(
      where: where?.call(Receipt.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Receipt] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ReceiptTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Receipt>(
      where: where(Receipt.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
