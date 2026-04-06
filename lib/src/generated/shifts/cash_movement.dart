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

abstract class CashMovement
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CashMovement._({
    this.id,
    required this.shiftId,
    required this.type,
    double? amount,
    this.reason,
    required this.createdAt,
  }) : amount = amount ?? 0.0;

  factory CashMovement({
    int? id,
    required _i1.UuidValue shiftId,
    required String type,
    double? amount,
    String? reason,
    required DateTime createdAt,
  }) = _CashMovementImpl;

  factory CashMovement.fromJson(Map<String, dynamic> jsonSerialization) {
    return CashMovement(
      id: jsonSerialization['id'] as int?,
      shiftId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['shiftId'],
      ),
      type: jsonSerialization['type'] as String,
      amount: (jsonSerialization['amount'] as num?)?.toDouble(),
      reason: jsonSerialization['reason'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CashMovementTable();

  static const db = CashMovementRepository._();

  @override
  int? id;

  _i1.UuidValue shiftId;

  String type;

  double amount;

  String? reason;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CashMovement]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CashMovement copyWith({
    int? id,
    _i1.UuidValue? shiftId,
    String? type,
    double? amount,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CashMovement',
      if (id != null) 'id': id,
      'shiftId': shiftId.toJson(),
      'type': type,
      'amount': amount,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CashMovement',
      if (id != null) 'id': id,
      'shiftId': shiftId.toJson(),
      'type': type,
      'amount': amount,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  static CashMovementInclude include() {
    return CashMovementInclude._();
  }

  static CashMovementIncludeList includeList({
    _i1.WhereExpressionBuilder<CashMovementTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CashMovementTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CashMovementTable>? orderByList,
    CashMovementInclude? include,
  }) {
    return CashMovementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CashMovement.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CashMovement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CashMovementImpl extends CashMovement {
  _CashMovementImpl({
    int? id,
    required _i1.UuidValue shiftId,
    required String type,
    double? amount,
    String? reason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         shiftId: shiftId,
         type: type,
         amount: amount,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CashMovement]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CashMovement copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? shiftId,
    String? type,
    double? amount,
    Object? reason = _Undefined,
    DateTime? createdAt,
  }) {
    return CashMovement(
      id: id is int? ? id : this.id,
      shiftId: shiftId ?? this.shiftId,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      reason: reason is String? ? reason : this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CashMovementUpdateTable extends _i1.UpdateTable<CashMovementTable> {
  CashMovementUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> shiftId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.shiftId,
        value,
      );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<double, double> amount(double value) => _i1.ColumnValue(
    table.amount,
    value,
  );

  _i1.ColumnValue<String, String> reason(String? value) => _i1.ColumnValue(
    table.reason,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class CashMovementTable extends _i1.Table<int?> {
  CashMovementTable({super.tableRelation})
    : super(tableName: 'cash_movements') {
    updateTable = CashMovementUpdateTable(this);
    shiftId = _i1.ColumnUuid(
      'shiftId',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    amount = _i1.ColumnDouble(
      'amount',
      this,
      hasDefault: true,
    );
    reason = _i1.ColumnString(
      'reason',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CashMovementUpdateTable updateTable;

  late final _i1.ColumnUuid shiftId;

  late final _i1.ColumnString type;

  late final _i1.ColumnDouble amount;

  late final _i1.ColumnString reason;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    shiftId,
    type,
    amount,
    reason,
    createdAt,
  ];
}

class CashMovementInclude extends _i1.IncludeObject {
  CashMovementInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CashMovement.t;
}

class CashMovementIncludeList extends _i1.IncludeList {
  CashMovementIncludeList._({
    _i1.WhereExpressionBuilder<CashMovementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CashMovement.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CashMovement.t;
}

class CashMovementRepository {
  const CashMovementRepository._();

  /// Returns a list of [CashMovement]s matching the given query parameters.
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
  Future<List<CashMovement>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CashMovementTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CashMovementTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CashMovementTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CashMovement>(
      where: where?.call(CashMovement.t),
      orderBy: orderBy?.call(CashMovement.t),
      orderByList: orderByList?.call(CashMovement.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CashMovement] matching the given query parameters.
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
  Future<CashMovement?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CashMovementTable>? where,
    int? offset,
    _i1.OrderByBuilder<CashMovementTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CashMovementTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CashMovement>(
      where: where?.call(CashMovement.t),
      orderBy: orderBy?.call(CashMovement.t),
      orderByList: orderByList?.call(CashMovement.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CashMovement] by its [id] or null if no such row exists.
  Future<CashMovement?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CashMovement>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CashMovement]s in the list and returns the inserted rows.
  ///
  /// The returned [CashMovement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<CashMovement>> insert(
    _i1.DatabaseSession session,
    List<CashMovement> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<CashMovement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [CashMovement] and returns the inserted row.
  ///
  /// The returned [CashMovement] will have its `id` field set.
  Future<CashMovement> insertRow(
    _i1.DatabaseSession session,
    CashMovement row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CashMovement>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CashMovement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CashMovement>> update(
    _i1.DatabaseSession session,
    List<CashMovement> rows, {
    _i1.ColumnSelections<CashMovementTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CashMovement>(
      rows,
      columns: columns?.call(CashMovement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CashMovement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CashMovement> updateRow(
    _i1.DatabaseSession session,
    CashMovement row, {
    _i1.ColumnSelections<CashMovementTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CashMovement>(
      row,
      columns: columns?.call(CashMovement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CashMovement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CashMovement?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CashMovementUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CashMovement>(
      id,
      columnValues: columnValues(CashMovement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CashMovement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CashMovement>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CashMovementUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CashMovementTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CashMovementTable>? orderBy,
    _i1.OrderByListBuilder<CashMovementTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CashMovement>(
      columnValues: columnValues(CashMovement.t.updateTable),
      where: where(CashMovement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CashMovement.t),
      orderByList: orderByList?.call(CashMovement.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CashMovement]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CashMovement>> delete(
    _i1.DatabaseSession session,
    List<CashMovement> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CashMovement>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CashMovement].
  Future<CashMovement> deleteRow(
    _i1.DatabaseSession session,
    CashMovement row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CashMovement>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CashMovement>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CashMovementTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CashMovement>(
      where: where(CashMovement.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CashMovementTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CashMovement>(
      where: where?.call(CashMovement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CashMovement] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CashMovementTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CashMovement>(
      where: where(CashMovement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
