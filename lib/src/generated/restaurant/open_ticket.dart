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

abstract class OpenTicket
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  OpenTicket._({
    this.id,
    required this.storeId,
    this.employeeId,
    this.customerId,
    this.tableId,
    this.ticketName,
    String? diningOption,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : diningOption = diningOption ?? 'dine_in',
       subtotal = subtotal ?? 0.0,
       discountTotal = discountTotal ?? 0.0,
       taxTotal = taxTotal ?? 0.0,
       total = total ?? 0.0,
       status = status ?? 'open';

  factory OpenTicket({
    int? id,
    required _i1.UuidValue storeId,
    _i1.UuidValue? employeeId,
    _i1.UuidValue? customerId,
    _i1.UuidValue? tableId,
    String? ticketName,
    String? diningOption,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OpenTicketImpl;

  factory OpenTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return OpenTicket(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      employeeId: jsonSerialization['employeeId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['employeeId'],
            ),
      customerId: jsonSerialization['customerId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['customerId'],
            ),
      tableId: jsonSerialization['tableId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['tableId']),
      ticketName: jsonSerialization['ticketName'] as String?,
      diningOption: jsonSerialization['diningOption'] as String?,
      subtotal: (jsonSerialization['subtotal'] as num?)?.toDouble(),
      discountTotal: (jsonSerialization['discountTotal'] as num?)?.toDouble(),
      taxTotal: (jsonSerialization['taxTotal'] as num?)?.toDouble(),
      total: (jsonSerialization['total'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = OpenTicketTable();

  static const db = OpenTicketRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue? employeeId;

  _i1.UuidValue? customerId;

  _i1.UuidValue? tableId;

  String? ticketName;

  String diningOption;

  double subtotal;

  double discountTotal;

  double taxTotal;

  double total;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [OpenTicket]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  OpenTicket copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? employeeId,
    _i1.UuidValue? customerId,
    _i1.UuidValue? tableId,
    String? ticketName,
    String? diningOption,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OpenTicket',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      if (employeeId != null) 'employeeId': employeeId?.toJson(),
      if (customerId != null) 'customerId': customerId?.toJson(),
      if (tableId != null) 'tableId': tableId?.toJson(),
      if (ticketName != null) 'ticketName': ticketName,
      'diningOption': diningOption,
      'subtotal': subtotal,
      'discountTotal': discountTotal,
      'taxTotal': taxTotal,
      'total': total,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OpenTicket',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      if (employeeId != null) 'employeeId': employeeId?.toJson(),
      if (customerId != null) 'customerId': customerId?.toJson(),
      if (tableId != null) 'tableId': tableId?.toJson(),
      if (ticketName != null) 'ticketName': ticketName,
      'diningOption': diningOption,
      'subtotal': subtotal,
      'discountTotal': discountTotal,
      'taxTotal': taxTotal,
      'total': total,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static OpenTicketInclude include() {
    return OpenTicketInclude._();
  }

  static OpenTicketIncludeList includeList({
    _i1.WhereExpressionBuilder<OpenTicketTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OpenTicketTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OpenTicketTable>? orderByList,
    OpenTicketInclude? include,
  }) {
    return OpenTicketIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OpenTicket.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(OpenTicket.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OpenTicketImpl extends OpenTicket {
  _OpenTicketImpl({
    int? id,
    required _i1.UuidValue storeId,
    _i1.UuidValue? employeeId,
    _i1.UuidValue? customerId,
    _i1.UuidValue? tableId,
    String? ticketName,
    String? diningOption,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         employeeId: employeeId,
         customerId: customerId,
         tableId: tableId,
         ticketName: ticketName,
         diningOption: diningOption,
         subtotal: subtotal,
         discountTotal: discountTotal,
         taxTotal: taxTotal,
         total: total,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [OpenTicket]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  OpenTicket copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    Object? employeeId = _Undefined,
    Object? customerId = _Undefined,
    Object? tableId = _Undefined,
    Object? ticketName = _Undefined,
    String? diningOption,
    double? subtotal,
    double? discountTotal,
    double? taxTotal,
    double? total,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OpenTicket(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      employeeId: employeeId is _i1.UuidValue? ? employeeId : this.employeeId,
      customerId: customerId is _i1.UuidValue? ? customerId : this.customerId,
      tableId: tableId is _i1.UuidValue? ? tableId : this.tableId,
      ticketName: ticketName is String? ? ticketName : this.ticketName,
      diningOption: diningOption ?? this.diningOption,
      subtotal: subtotal ?? this.subtotal,
      discountTotal: discountTotal ?? this.discountTotal,
      taxTotal: taxTotal ?? this.taxTotal,
      total: total ?? this.total,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OpenTicketUpdateTable extends _i1.UpdateTable<OpenTicketTable> {
  OpenTicketUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> employeeId(
    _i1.UuidValue? value,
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

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> tableId(_i1.UuidValue? value) =>
      _i1.ColumnValue(
        table.tableId,
        value,
      );

  _i1.ColumnValue<String, String> ticketName(String? value) => _i1.ColumnValue(
    table.ticketName,
    value,
  );

  _i1.ColumnValue<String, String> diningOption(String value) => _i1.ColumnValue(
    table.diningOption,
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

class OpenTicketTable extends _i1.Table<int?> {
  OpenTicketTable({super.tableRelation}) : super(tableName: 'open_tickets') {
    updateTable = OpenTicketUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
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
    tableId = _i1.ColumnUuid(
      'tableId',
      this,
    );
    ticketName = _i1.ColumnString(
      'ticketName',
      this,
    );
    diningOption = _i1.ColumnString(
      'diningOption',
      this,
      hasDefault: true,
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

  late final OpenTicketUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid employeeId;

  late final _i1.ColumnUuid customerId;

  late final _i1.ColumnUuid tableId;

  late final _i1.ColumnString ticketName;

  late final _i1.ColumnString diningOption;

  late final _i1.ColumnDouble subtotal;

  late final _i1.ColumnDouble discountTotal;

  late final _i1.ColumnDouble taxTotal;

  late final _i1.ColumnDouble total;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    employeeId,
    customerId,
    tableId,
    ticketName,
    diningOption,
    subtotal,
    discountTotal,
    taxTotal,
    total,
    status,
    createdAt,
    updatedAt,
  ];
}

class OpenTicketInclude extends _i1.IncludeObject {
  OpenTicketInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => OpenTicket.t;
}

class OpenTicketIncludeList extends _i1.IncludeList {
  OpenTicketIncludeList._({
    _i1.WhereExpressionBuilder<OpenTicketTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OpenTicket.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => OpenTicket.t;
}

class OpenTicketRepository {
  const OpenTicketRepository._();

  /// Returns a list of [OpenTicket]s matching the given query parameters.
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
  Future<List<OpenTicket>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OpenTicketTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OpenTicketTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OpenTicketTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OpenTicket>(
      where: where?.call(OpenTicket.t),
      orderBy: orderBy?.call(OpenTicket.t),
      orderByList: orderByList?.call(OpenTicket.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [OpenTicket] matching the given query parameters.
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
  Future<OpenTicket?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OpenTicketTable>? where,
    int? offset,
    _i1.OrderByBuilder<OpenTicketTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OpenTicketTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OpenTicket>(
      where: where?.call(OpenTicket.t),
      orderBy: orderBy?.call(OpenTicket.t),
      orderByList: orderByList?.call(OpenTicket.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OpenTicket] by its [id] or null if no such row exists.
  Future<OpenTicket?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OpenTicket>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OpenTicket]s in the list and returns the inserted rows.
  ///
  /// The returned [OpenTicket]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<OpenTicket>> insert(
    _i1.DatabaseSession session,
    List<OpenTicket> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<OpenTicket>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [OpenTicket] and returns the inserted row.
  ///
  /// The returned [OpenTicket] will have its `id` field set.
  Future<OpenTicket> insertRow(
    _i1.DatabaseSession session,
    OpenTicket row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<OpenTicket>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [OpenTicket]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<OpenTicket>> update(
    _i1.DatabaseSession session,
    List<OpenTicket> rows, {
    _i1.ColumnSelections<OpenTicketTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<OpenTicket>(
      rows,
      columns: columns?.call(OpenTicket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OpenTicket]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OpenTicket> updateRow(
    _i1.DatabaseSession session,
    OpenTicket row, {
    _i1.ColumnSelections<OpenTicketTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<OpenTicket>(
      row,
      columns: columns?.call(OpenTicket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OpenTicket] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OpenTicket?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<OpenTicketUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<OpenTicket>(
      id,
      columnValues: columnValues(OpenTicket.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OpenTicket]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<OpenTicket>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<OpenTicketUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<OpenTicketTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OpenTicketTable>? orderBy,
    _i1.OrderByListBuilder<OpenTicketTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<OpenTicket>(
      columnValues: columnValues(OpenTicket.t.updateTable),
      where: where(OpenTicket.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OpenTicket.t),
      orderByList: orderByList?.call(OpenTicket.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [OpenTicket]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<OpenTicket>> delete(
    _i1.DatabaseSession session,
    List<OpenTicket> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<OpenTicket>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [OpenTicket].
  Future<OpenTicket> deleteRow(
    _i1.DatabaseSession session,
    OpenTicket row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OpenTicket>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<OpenTicket>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OpenTicketTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<OpenTicket>(
      where: where(OpenTicket.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OpenTicketTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<OpenTicket>(
      where: where?.call(OpenTicket.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OpenTicket] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OpenTicketTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OpenTicket>(
      where: where(OpenTicket.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
