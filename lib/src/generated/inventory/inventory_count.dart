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

abstract class InventoryCount
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  InventoryCount._({
    this.id,
    required this.storeId,
    String? status,
    required this.createdAt,
    this.completedAt,
  }) : status = status ?? 'in_progress';

  factory InventoryCount({
    int? id,
    required _i1.UuidValue storeId,
    String? status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) = _InventoryCountImpl;

  factory InventoryCount.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryCount(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      status: jsonSerialization['status'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = InventoryCountTable();

  static const db = InventoryCountRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  String status;

  DateTime createdAt;

  DateTime? completedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [InventoryCount]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  InventoryCount copyWith({
    int? id,
    _i1.UuidValue? storeId,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryCount',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryCount',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  static InventoryCountInclude include() {
    return InventoryCountInclude._();
  }

  static InventoryCountIncludeList includeList({
    _i1.WhereExpressionBuilder<InventoryCountTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryCountTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryCountTable>? orderByList,
    InventoryCountInclude? include,
  }) {
    return InventoryCountIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryCount.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(InventoryCount.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryCountImpl extends InventoryCount {
  _InventoryCountImpl({
    int? id,
    required _i1.UuidValue storeId,
    String? status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         status: status,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [InventoryCount]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  InventoryCount copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    String? status,
    DateTime? createdAt,
    Object? completedAt = _Undefined,
  }) {
    return InventoryCount(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}

class InventoryCountUpdateTable extends _i1.UpdateTable<InventoryCountTable> {
  InventoryCountUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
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

  _i1.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.completedAt,
        value,
      );
}

class InventoryCountTable extends _i1.Table<int?> {
  InventoryCountTable({super.tableRelation})
    : super(tableName: 'inventory_counts') {
    updateTable = InventoryCountUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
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
    completedAt = _i1.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final InventoryCountUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime completedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    status,
    createdAt,
    completedAt,
  ];
}

class InventoryCountInclude extends _i1.IncludeObject {
  InventoryCountInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => InventoryCount.t;
}

class InventoryCountIncludeList extends _i1.IncludeList {
  InventoryCountIncludeList._({
    _i1.WhereExpressionBuilder<InventoryCountTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InventoryCount.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => InventoryCount.t;
}

class InventoryCountRepository {
  const InventoryCountRepository._();

  /// Returns a list of [InventoryCount]s matching the given query parameters.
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
  Future<List<InventoryCount>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryCountTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryCountTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryCountTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InventoryCount>(
      where: where?.call(InventoryCount.t),
      orderBy: orderBy?.call(InventoryCount.t),
      orderByList: orderByList?.call(InventoryCount.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [InventoryCount] matching the given query parameters.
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
  Future<InventoryCount?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryCountTable>? where,
    int? offset,
    _i1.OrderByBuilder<InventoryCountTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<InventoryCountTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InventoryCount>(
      where: where?.call(InventoryCount.t),
      orderBy: orderBy?.call(InventoryCount.t),
      orderByList: orderByList?.call(InventoryCount.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InventoryCount] by its [id] or null if no such row exists.
  Future<InventoryCount?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InventoryCount>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InventoryCount]s in the list and returns the inserted rows.
  ///
  /// The returned [InventoryCount]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<InventoryCount>> insert(
    _i1.DatabaseSession session,
    List<InventoryCount> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<InventoryCount>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [InventoryCount] and returns the inserted row.
  ///
  /// The returned [InventoryCount] will have its `id` field set.
  Future<InventoryCount> insertRow(
    _i1.DatabaseSession session,
    InventoryCount row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<InventoryCount>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [InventoryCount]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<InventoryCount>> update(
    _i1.DatabaseSession session,
    List<InventoryCount> rows, {
    _i1.ColumnSelections<InventoryCountTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<InventoryCount>(
      rows,
      columns: columns?.call(InventoryCount.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryCount]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InventoryCount> updateRow(
    _i1.DatabaseSession session,
    InventoryCount row, {
    _i1.ColumnSelections<InventoryCountTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<InventoryCount>(
      row,
      columns: columns?.call(InventoryCount.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InventoryCount] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InventoryCount?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<InventoryCountUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<InventoryCount>(
      id,
      columnValues: columnValues(InventoryCount.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InventoryCount]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<InventoryCount>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<InventoryCountUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<InventoryCountTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<InventoryCountTable>? orderBy,
    _i1.OrderByListBuilder<InventoryCountTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<InventoryCount>(
      columnValues: columnValues(InventoryCount.t.updateTable),
      where: where(InventoryCount.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InventoryCount.t),
      orderByList: orderByList?.call(InventoryCount.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [InventoryCount]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<InventoryCount>> delete(
    _i1.DatabaseSession session,
    List<InventoryCount> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<InventoryCount>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [InventoryCount].
  Future<InventoryCount> deleteRow(
    _i1.DatabaseSession session,
    InventoryCount row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InventoryCount>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<InventoryCount>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InventoryCountTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<InventoryCount>(
      where: where(InventoryCount.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<InventoryCountTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<InventoryCount>(
      where: where?.call(InventoryCount.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InventoryCount] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<InventoryCountTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InventoryCount>(
      where: where(InventoryCount.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
