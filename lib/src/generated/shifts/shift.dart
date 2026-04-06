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

abstract class Shift implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Shift._({
    this.id,
    required this.storeId,
    required this.employeeId,
    required this.openedAt,
    this.closedAt,
    double? openingCash,
    this.closingCash,
    this.expectedCash,
    required this.createdAt,
    required this.updatedAt,
  }) : openingCash = openingCash ?? 0.0;

  factory Shift({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue employeeId,
    required DateTime openedAt,
    DateTime? closedAt,
    double? openingCash,
    double? closingCash,
    double? expectedCash,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ShiftImpl;

  factory Shift.fromJson(Map<String, dynamic> jsonSerialization) {
    return Shift(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      employeeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['employeeId'],
      ),
      openedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['openedAt'],
      ),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
      openingCash: (jsonSerialization['openingCash'] as num?)?.toDouble(),
      closingCash: (jsonSerialization['closingCash'] as num?)?.toDouble(),
      expectedCash: (jsonSerialization['expectedCash'] as num?)?.toDouble(),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ShiftTable();

  static const db = ShiftRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  _i1.UuidValue employeeId;

  DateTime openedAt;

  DateTime? closedAt;

  double openingCash;

  double? closingCash;

  double? expectedCash;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Shift]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Shift copyWith({
    int? id,
    _i1.UuidValue? storeId,
    _i1.UuidValue? employeeId,
    DateTime? openedAt,
    DateTime? closedAt,
    double? openingCash,
    double? closingCash,
    double? expectedCash,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Shift',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'employeeId': employeeId.toJson(),
      'openedAt': openedAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
      'openingCash': openingCash,
      if (closingCash != null) 'closingCash': closingCash,
      if (expectedCash != null) 'expectedCash': expectedCash,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Shift',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'employeeId': employeeId.toJson(),
      'openedAt': openedAt.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
      'openingCash': openingCash,
      if (closingCash != null) 'closingCash': closingCash,
      if (expectedCash != null) 'expectedCash': expectedCash,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ShiftInclude include() {
    return ShiftInclude._();
  }

  static ShiftIncludeList includeList({
    _i1.WhereExpressionBuilder<ShiftTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ShiftTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ShiftTable>? orderByList,
    ShiftInclude? include,
  }) {
    return ShiftIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Shift.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Shift.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShiftImpl extends Shift {
  _ShiftImpl({
    int? id,
    required _i1.UuidValue storeId,
    required _i1.UuidValue employeeId,
    required DateTime openedAt,
    DateTime? closedAt,
    double? openingCash,
    double? closingCash,
    double? expectedCash,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         employeeId: employeeId,
         openedAt: openedAt,
         closedAt: closedAt,
         openingCash: openingCash,
         closingCash: closingCash,
         expectedCash: expectedCash,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Shift]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Shift copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    _i1.UuidValue? employeeId,
    DateTime? openedAt,
    Object? closedAt = _Undefined,
    double? openingCash,
    Object? closingCash = _Undefined,
    Object? expectedCash = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Shift(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      employeeId: employeeId ?? this.employeeId,
      openedAt: openedAt ?? this.openedAt,
      closedAt: closedAt is DateTime? ? closedAt : this.closedAt,
      openingCash: openingCash ?? this.openingCash,
      closingCash: closingCash is double? ? closingCash : this.closingCash,
      expectedCash: expectedCash is double? ? expectedCash : this.expectedCash,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ShiftUpdateTable extends _i1.UpdateTable<ShiftTable> {
  ShiftUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> employeeId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.employeeId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> openedAt(DateTime value) =>
      _i1.ColumnValue(
        table.openedAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> closedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.closedAt,
        value,
      );

  _i1.ColumnValue<double, double> openingCash(double value) => _i1.ColumnValue(
    table.openingCash,
    value,
  );

  _i1.ColumnValue<double, double> closingCash(double? value) => _i1.ColumnValue(
    table.closingCash,
    value,
  );

  _i1.ColumnValue<double, double> expectedCash(double? value) =>
      _i1.ColumnValue(
        table.expectedCash,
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

class ShiftTable extends _i1.Table<int?> {
  ShiftTable({super.tableRelation}) : super(tableName: 'shifts') {
    updateTable = ShiftUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    employeeId = _i1.ColumnUuid(
      'employeeId',
      this,
    );
    openedAt = _i1.ColumnDateTime(
      'openedAt',
      this,
    );
    closedAt = _i1.ColumnDateTime(
      'closedAt',
      this,
    );
    openingCash = _i1.ColumnDouble(
      'openingCash',
      this,
      hasDefault: true,
    );
    closingCash = _i1.ColumnDouble(
      'closingCash',
      this,
    );
    expectedCash = _i1.ColumnDouble(
      'expectedCash',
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

  late final ShiftUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnUuid employeeId;

  late final _i1.ColumnDateTime openedAt;

  late final _i1.ColumnDateTime closedAt;

  late final _i1.ColumnDouble openingCash;

  late final _i1.ColumnDouble closingCash;

  late final _i1.ColumnDouble expectedCash;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    employeeId,
    openedAt,
    closedAt,
    openingCash,
    closingCash,
    expectedCash,
    createdAt,
    updatedAt,
  ];
}

class ShiftInclude extends _i1.IncludeObject {
  ShiftInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Shift.t;
}

class ShiftIncludeList extends _i1.IncludeList {
  ShiftIncludeList._({
    _i1.WhereExpressionBuilder<ShiftTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Shift.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Shift.t;
}

class ShiftRepository {
  const ShiftRepository._();

  /// Returns a list of [Shift]s matching the given query parameters.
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
  Future<List<Shift>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ShiftTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ShiftTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ShiftTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Shift>(
      where: where?.call(Shift.t),
      orderBy: orderBy?.call(Shift.t),
      orderByList: orderByList?.call(Shift.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Shift] matching the given query parameters.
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
  Future<Shift?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ShiftTable>? where,
    int? offset,
    _i1.OrderByBuilder<ShiftTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ShiftTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Shift>(
      where: where?.call(Shift.t),
      orderBy: orderBy?.call(Shift.t),
      orderByList: orderByList?.call(Shift.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Shift] by its [id] or null if no such row exists.
  Future<Shift?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Shift>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Shift]s in the list and returns the inserted rows.
  ///
  /// The returned [Shift]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Shift>> insert(
    _i1.DatabaseSession session,
    List<Shift> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Shift>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Shift] and returns the inserted row.
  ///
  /// The returned [Shift] will have its `id` field set.
  Future<Shift> insertRow(
    _i1.DatabaseSession session,
    Shift row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Shift>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Shift]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Shift>> update(
    _i1.DatabaseSession session,
    List<Shift> rows, {
    _i1.ColumnSelections<ShiftTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Shift>(
      rows,
      columns: columns?.call(Shift.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Shift]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Shift> updateRow(
    _i1.DatabaseSession session,
    Shift row, {
    _i1.ColumnSelections<ShiftTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Shift>(
      row,
      columns: columns?.call(Shift.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Shift] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Shift?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ShiftUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Shift>(
      id,
      columnValues: columnValues(Shift.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Shift]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Shift>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ShiftUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ShiftTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ShiftTable>? orderBy,
    _i1.OrderByListBuilder<ShiftTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Shift>(
      columnValues: columnValues(Shift.t.updateTable),
      where: where(Shift.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Shift.t),
      orderByList: orderByList?.call(Shift.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Shift]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Shift>> delete(
    _i1.DatabaseSession session,
    List<Shift> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Shift>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Shift].
  Future<Shift> deleteRow(
    _i1.DatabaseSession session,
    Shift row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Shift>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Shift>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ShiftTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Shift>(
      where: where(Shift.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ShiftTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Shift>(
      where: where?.call(Shift.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Shift] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ShiftTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Shift>(
      where: where(Shift.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
