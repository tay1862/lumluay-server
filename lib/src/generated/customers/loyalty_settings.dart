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

abstract class LoyaltySetting
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  LoyaltySetting._({
    this.id,
    required this.storeId,
    double? pointsPerCurrency,
    double? currencyPerPoint,
    required this.createdAt,
    required this.updatedAt,
  }) : pointsPerCurrency = pointsPerCurrency ?? 1.0,
       currencyPerPoint = currencyPerPoint ?? 1.0;

  factory LoyaltySetting({
    int? id,
    required _i1.UuidValue storeId,
    double? pointsPerCurrency,
    double? currencyPerPoint,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LoyaltySettingImpl;

  factory LoyaltySetting.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoyaltySetting(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      pointsPerCurrency: (jsonSerialization['pointsPerCurrency'] as num?)
          ?.toDouble(),
      currencyPerPoint: (jsonSerialization['currencyPerPoint'] as num?)
          ?.toDouble(),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = LoyaltySettingTable();

  static const db = LoyaltySettingRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  double pointsPerCurrency;

  double currencyPerPoint;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [LoyaltySetting]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LoyaltySetting copyWith({
    int? id,
    _i1.UuidValue? storeId,
    double? pointsPerCurrency,
    double? currencyPerPoint,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoyaltySetting',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'pointsPerCurrency': pointsPerCurrency,
      'currencyPerPoint': currencyPerPoint,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoyaltySetting',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'pointsPerCurrency': pointsPerCurrency,
      'currencyPerPoint': currencyPerPoint,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LoyaltySettingInclude include() {
    return LoyaltySettingInclude._();
  }

  static LoyaltySettingIncludeList includeList({
    _i1.WhereExpressionBuilder<LoyaltySettingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LoyaltySettingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LoyaltySettingTable>? orderByList,
    LoyaltySettingInclude? include,
  }) {
    return LoyaltySettingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoyaltySetting.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(LoyaltySetting.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoyaltySettingImpl extends LoyaltySetting {
  _LoyaltySettingImpl({
    int? id,
    required _i1.UuidValue storeId,
    double? pointsPerCurrency,
    double? currencyPerPoint,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         pointsPerCurrency: pointsPerCurrency,
         currencyPerPoint: currencyPerPoint,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LoyaltySetting]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LoyaltySetting copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    double? pointsPerCurrency,
    double? currencyPerPoint,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LoyaltySetting(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      pointsPerCurrency: pointsPerCurrency ?? this.pointsPerCurrency,
      currencyPerPoint: currencyPerPoint ?? this.currencyPerPoint,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LoyaltySettingUpdateTable extends _i1.UpdateTable<LoyaltySettingTable> {
  LoyaltySettingUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<double, double> pointsPerCurrency(double value) =>
      _i1.ColumnValue(
        table.pointsPerCurrency,
        value,
      );

  _i1.ColumnValue<double, double> currencyPerPoint(double value) =>
      _i1.ColumnValue(
        table.currencyPerPoint,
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

class LoyaltySettingTable extends _i1.Table<int?> {
  LoyaltySettingTable({super.tableRelation})
    : super(tableName: 'loyalty_settings') {
    updateTable = LoyaltySettingUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    pointsPerCurrency = _i1.ColumnDouble(
      'pointsPerCurrency',
      this,
      hasDefault: true,
    );
    currencyPerPoint = _i1.ColumnDouble(
      'currencyPerPoint',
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

  late final LoyaltySettingUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnDouble pointsPerCurrency;

  late final _i1.ColumnDouble currencyPerPoint;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    pointsPerCurrency,
    currencyPerPoint,
    createdAt,
    updatedAt,
  ];
}

class LoyaltySettingInclude extends _i1.IncludeObject {
  LoyaltySettingInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => LoyaltySetting.t;
}

class LoyaltySettingIncludeList extends _i1.IncludeList {
  LoyaltySettingIncludeList._({
    _i1.WhereExpressionBuilder<LoyaltySettingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LoyaltySetting.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => LoyaltySetting.t;
}

class LoyaltySettingRepository {
  const LoyaltySettingRepository._();

  /// Returns a list of [LoyaltySetting]s matching the given query parameters.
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
  Future<List<LoyaltySetting>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LoyaltySettingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LoyaltySettingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LoyaltySettingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LoyaltySetting>(
      where: where?.call(LoyaltySetting.t),
      orderBy: orderBy?.call(LoyaltySetting.t),
      orderByList: orderByList?.call(LoyaltySetting.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [LoyaltySetting] matching the given query parameters.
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
  Future<LoyaltySetting?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LoyaltySettingTable>? where,
    int? offset,
    _i1.OrderByBuilder<LoyaltySettingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LoyaltySettingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LoyaltySetting>(
      where: where?.call(LoyaltySetting.t),
      orderBy: orderBy?.call(LoyaltySetting.t),
      orderByList: orderByList?.call(LoyaltySetting.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LoyaltySetting] by its [id] or null if no such row exists.
  Future<LoyaltySetting?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LoyaltySetting>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LoyaltySetting]s in the list and returns the inserted rows.
  ///
  /// The returned [LoyaltySetting]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<LoyaltySetting>> insert(
    _i1.DatabaseSession session,
    List<LoyaltySetting> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<LoyaltySetting>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [LoyaltySetting] and returns the inserted row.
  ///
  /// The returned [LoyaltySetting] will have its `id` field set.
  Future<LoyaltySetting> insertRow(
    _i1.DatabaseSession session,
    LoyaltySetting row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<LoyaltySetting>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [LoyaltySetting]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<LoyaltySetting>> update(
    _i1.DatabaseSession session,
    List<LoyaltySetting> rows, {
    _i1.ColumnSelections<LoyaltySettingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<LoyaltySetting>(
      rows,
      columns: columns?.call(LoyaltySetting.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LoyaltySetting]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LoyaltySetting> updateRow(
    _i1.DatabaseSession session,
    LoyaltySetting row, {
    _i1.ColumnSelections<LoyaltySettingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<LoyaltySetting>(
      row,
      columns: columns?.call(LoyaltySetting.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LoyaltySetting] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LoyaltySetting?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<LoyaltySettingUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<LoyaltySetting>(
      id,
      columnValues: columnValues(LoyaltySetting.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LoyaltySetting]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<LoyaltySetting>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<LoyaltySettingUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<LoyaltySettingTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LoyaltySettingTable>? orderBy,
    _i1.OrderByListBuilder<LoyaltySettingTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<LoyaltySetting>(
      columnValues: columnValues(LoyaltySetting.t.updateTable),
      where: where(LoyaltySetting.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoyaltySetting.t),
      orderByList: orderByList?.call(LoyaltySetting.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [LoyaltySetting]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<LoyaltySetting>> delete(
    _i1.DatabaseSession session,
    List<LoyaltySetting> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<LoyaltySetting>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [LoyaltySetting].
  Future<LoyaltySetting> deleteRow(
    _i1.DatabaseSession session,
    LoyaltySetting row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LoyaltySetting>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<LoyaltySetting>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LoyaltySettingTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<LoyaltySetting>(
      where: where(LoyaltySetting.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LoyaltySettingTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<LoyaltySetting>(
      where: where?.call(LoyaltySetting.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LoyaltySetting] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LoyaltySettingTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LoyaltySetting>(
      where: where(LoyaltySetting.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
