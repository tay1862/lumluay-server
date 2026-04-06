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

abstract class LoyaltyTransaction
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  LoyaltyTransaction._({
    this.id,
    required this.customerId,
    this.receiptId,
    required this.points,
    required this.type,
    this.description,
    required this.createdAt,
  });

  factory LoyaltyTransaction({
    int? id,
    required _i1.UuidValue customerId,
    _i1.UuidValue? receiptId,
    required int points,
    required String type,
    String? description,
    required DateTime createdAt,
  }) = _LoyaltyTransactionImpl;

  factory LoyaltyTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoyaltyTransaction(
      id: jsonSerialization['id'] as int?,
      customerId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['customerId'],
      ),
      receiptId: jsonSerialization['receiptId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['receiptId']),
      points: jsonSerialization['points'] as int,
      type: jsonSerialization['type'] as String,
      description: jsonSerialization['description'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = LoyaltyTransactionTable();

  static const db = LoyaltyTransactionRepository._();

  @override
  int? id;

  _i1.UuidValue customerId;

  _i1.UuidValue? receiptId;

  int points;

  String type;

  String? description;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [LoyaltyTransaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LoyaltyTransaction copyWith({
    int? id,
    _i1.UuidValue? customerId,
    _i1.UuidValue? receiptId,
    int? points,
    String? type,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoyaltyTransaction',
      if (id != null) 'id': id,
      'customerId': customerId.toJson(),
      if (receiptId != null) 'receiptId': receiptId?.toJson(),
      'points': points,
      'type': type,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoyaltyTransaction',
      if (id != null) 'id': id,
      'customerId': customerId.toJson(),
      if (receiptId != null) 'receiptId': receiptId?.toJson(),
      'points': points,
      'type': type,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  static LoyaltyTransactionInclude include() {
    return LoyaltyTransactionInclude._();
  }

  static LoyaltyTransactionIncludeList includeList({
    _i1.WhereExpressionBuilder<LoyaltyTransactionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LoyaltyTransactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LoyaltyTransactionTable>? orderByList,
    LoyaltyTransactionInclude? include,
  }) {
    return LoyaltyTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoyaltyTransaction.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(LoyaltyTransaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoyaltyTransactionImpl extends LoyaltyTransaction {
  _LoyaltyTransactionImpl({
    int? id,
    required _i1.UuidValue customerId,
    _i1.UuidValue? receiptId,
    required int points,
    required String type,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         customerId: customerId,
         receiptId: receiptId,
         points: points,
         type: type,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LoyaltyTransaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LoyaltyTransaction copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? customerId,
    Object? receiptId = _Undefined,
    int? points,
    String? type,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return LoyaltyTransaction(
      id: id is int? ? id : this.id,
      customerId: customerId ?? this.customerId,
      receiptId: receiptId is _i1.UuidValue? ? receiptId : this.receiptId,
      points: points ?? this.points,
      type: type ?? this.type,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class LoyaltyTransactionUpdateTable
    extends _i1.UpdateTable<LoyaltyTransactionTable> {
  LoyaltyTransactionUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> customerId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.customerId,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> receiptId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.receiptId,
    value,
  );

  _i1.ColumnValue<int, int> points(int value) => _i1.ColumnValue(
    table.points,
    value,
  );

  _i1.ColumnValue<String, String> type(String value) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class LoyaltyTransactionTable extends _i1.Table<int?> {
  LoyaltyTransactionTable({super.tableRelation})
    : super(tableName: 'loyalty_transactions') {
    updateTable = LoyaltyTransactionUpdateTable(this);
    customerId = _i1.ColumnUuid(
      'customerId',
      this,
    );
    receiptId = _i1.ColumnUuid(
      'receiptId',
      this,
    );
    points = _i1.ColumnInt(
      'points',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final LoyaltyTransactionUpdateTable updateTable;

  late final _i1.ColumnUuid customerId;

  late final _i1.ColumnUuid receiptId;

  late final _i1.ColumnInt points;

  late final _i1.ColumnString type;

  late final _i1.ColumnString description;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    customerId,
    receiptId,
    points,
    type,
    description,
    createdAt,
  ];
}

class LoyaltyTransactionInclude extends _i1.IncludeObject {
  LoyaltyTransactionInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => LoyaltyTransaction.t;
}

class LoyaltyTransactionIncludeList extends _i1.IncludeList {
  LoyaltyTransactionIncludeList._({
    _i1.WhereExpressionBuilder<LoyaltyTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LoyaltyTransaction.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => LoyaltyTransaction.t;
}

class LoyaltyTransactionRepository {
  const LoyaltyTransactionRepository._();

  /// Returns a list of [LoyaltyTransaction]s matching the given query parameters.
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
  Future<List<LoyaltyTransaction>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LoyaltyTransactionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LoyaltyTransactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LoyaltyTransactionTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LoyaltyTransaction>(
      where: where?.call(LoyaltyTransaction.t),
      orderBy: orderBy?.call(LoyaltyTransaction.t),
      orderByList: orderByList?.call(LoyaltyTransaction.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [LoyaltyTransaction] matching the given query parameters.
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
  Future<LoyaltyTransaction?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LoyaltyTransactionTable>? where,
    int? offset,
    _i1.OrderByBuilder<LoyaltyTransactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LoyaltyTransactionTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LoyaltyTransaction>(
      where: where?.call(LoyaltyTransaction.t),
      orderBy: orderBy?.call(LoyaltyTransaction.t),
      orderByList: orderByList?.call(LoyaltyTransaction.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LoyaltyTransaction] by its [id] or null if no such row exists.
  Future<LoyaltyTransaction?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LoyaltyTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LoyaltyTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [LoyaltyTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<LoyaltyTransaction>> insert(
    _i1.DatabaseSession session,
    List<LoyaltyTransaction> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<LoyaltyTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [LoyaltyTransaction] and returns the inserted row.
  ///
  /// The returned [LoyaltyTransaction] will have its `id` field set.
  Future<LoyaltyTransaction> insertRow(
    _i1.DatabaseSession session,
    LoyaltyTransaction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<LoyaltyTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [LoyaltyTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<LoyaltyTransaction>> update(
    _i1.DatabaseSession session,
    List<LoyaltyTransaction> rows, {
    _i1.ColumnSelections<LoyaltyTransactionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<LoyaltyTransaction>(
      rows,
      columns: columns?.call(LoyaltyTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LoyaltyTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LoyaltyTransaction> updateRow(
    _i1.DatabaseSession session,
    LoyaltyTransaction row, {
    _i1.ColumnSelections<LoyaltyTransactionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<LoyaltyTransaction>(
      row,
      columns: columns?.call(LoyaltyTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LoyaltyTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LoyaltyTransaction?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<LoyaltyTransactionUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<LoyaltyTransaction>(
      id,
      columnValues: columnValues(LoyaltyTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LoyaltyTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<LoyaltyTransaction>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<LoyaltyTransactionUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<LoyaltyTransactionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LoyaltyTransactionTable>? orderBy,
    _i1.OrderByListBuilder<LoyaltyTransactionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<LoyaltyTransaction>(
      columnValues: columnValues(LoyaltyTransaction.t.updateTable),
      where: where(LoyaltyTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoyaltyTransaction.t),
      orderByList: orderByList?.call(LoyaltyTransaction.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [LoyaltyTransaction]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<LoyaltyTransaction>> delete(
    _i1.DatabaseSession session,
    List<LoyaltyTransaction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<LoyaltyTransaction>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [LoyaltyTransaction].
  Future<LoyaltyTransaction> deleteRow(
    _i1.DatabaseSession session,
    LoyaltyTransaction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LoyaltyTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<LoyaltyTransaction>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LoyaltyTransactionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<LoyaltyTransaction>(
      where: where(LoyaltyTransaction.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LoyaltyTransactionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<LoyaltyTransaction>(
      where: where?.call(LoyaltyTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LoyaltyTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LoyaltyTransactionTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LoyaltyTransaction>(
      where: where(LoyaltyTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
