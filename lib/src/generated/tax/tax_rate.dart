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

abstract class TaxRate
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  TaxRate._({
    this.id,
    required this.storeId,
    required this.name,
    double? rate,
    bool? isInclusive,
    bool? isDefault,
    String? country,
    required this.createdAt,
    required this.updatedAt,
  }) : rate = rate ?? 0.0,
       isInclusive = isInclusive ?? false,
       isDefault = isDefault ?? false,
       country = country ?? 'LA';

  factory TaxRate({
    int? id,
    required _i1.UuidValue storeId,
    required String name,
    double? rate,
    bool? isInclusive,
    bool? isDefault,
    String? country,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TaxRateImpl;

  factory TaxRate.fromJson(Map<String, dynamic> jsonSerialization) {
    return TaxRate(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      name: jsonSerialization['name'] as String,
      rate: (jsonSerialization['rate'] as num?)?.toDouble(),
      isInclusive: jsonSerialization['isInclusive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isInclusive']),
      isDefault: jsonSerialization['isDefault'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isDefault']),
      country: jsonSerialization['country'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = TaxRateTable();

  static const db = TaxRateRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  String name;

  double rate;

  bool isInclusive;

  bool isDefault;

  String country;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [TaxRate]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TaxRate copyWith({
    int? id,
    _i1.UuidValue? storeId,
    String? name,
    double? rate,
    bool? isInclusive,
    bool? isDefault,
    String? country,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TaxRate',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'name': name,
      'rate': rate,
      'isInclusive': isInclusive,
      'isDefault': isDefault,
      'country': country,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TaxRate',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'name': name,
      'rate': rate,
      'isInclusive': isInclusive,
      'isDefault': isDefault,
      'country': country,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static TaxRateInclude include() {
    return TaxRateInclude._();
  }

  static TaxRateIncludeList includeList({
    _i1.WhereExpressionBuilder<TaxRateTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TaxRateTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TaxRateTable>? orderByList,
    TaxRateInclude? include,
  }) {
    return TaxRateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TaxRate.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TaxRate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TaxRateImpl extends TaxRate {
  _TaxRateImpl({
    int? id,
    required _i1.UuidValue storeId,
    required String name,
    double? rate,
    bool? isInclusive,
    bool? isDefault,
    String? country,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         name: name,
         rate: rate,
         isInclusive: isInclusive,
         isDefault: isDefault,
         country: country,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TaxRate]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TaxRate copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    String? name,
    double? rate,
    bool? isInclusive,
    bool? isDefault,
    String? country,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TaxRate(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      name: name ?? this.name,
      rate: rate ?? this.rate,
      isInclusive: isInclusive ?? this.isInclusive,
      isDefault: isDefault ?? this.isDefault,
      country: country ?? this.country,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TaxRateUpdateTable extends _i1.UpdateTable<TaxRateTable> {
  TaxRateUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<double, double> rate(double value) => _i1.ColumnValue(
    table.rate,
    value,
  );

  _i1.ColumnValue<bool, bool> isInclusive(bool value) => _i1.ColumnValue(
    table.isInclusive,
    value,
  );

  _i1.ColumnValue<bool, bool> isDefault(bool value) => _i1.ColumnValue(
    table.isDefault,
    value,
  );

  _i1.ColumnValue<String, String> country(String value) => _i1.ColumnValue(
    table.country,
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

class TaxRateTable extends _i1.Table<int?> {
  TaxRateTable({super.tableRelation}) : super(tableName: 'tax_rates') {
    updateTable = TaxRateUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    rate = _i1.ColumnDouble(
      'rate',
      this,
      hasDefault: true,
    );
    isInclusive = _i1.ColumnBool(
      'isInclusive',
      this,
      hasDefault: true,
    );
    isDefault = _i1.ColumnBool(
      'isDefault',
      this,
      hasDefault: true,
    );
    country = _i1.ColumnString(
      'country',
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

  late final TaxRateUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnString name;

  late final _i1.ColumnDouble rate;

  late final _i1.ColumnBool isInclusive;

  late final _i1.ColumnBool isDefault;

  late final _i1.ColumnString country;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    name,
    rate,
    isInclusive,
    isDefault,
    country,
    createdAt,
    updatedAt,
  ];
}

class TaxRateInclude extends _i1.IncludeObject {
  TaxRateInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TaxRate.t;
}

class TaxRateIncludeList extends _i1.IncludeList {
  TaxRateIncludeList._({
    _i1.WhereExpressionBuilder<TaxRateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TaxRate.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TaxRate.t;
}

class TaxRateRepository {
  const TaxRateRepository._();

  /// Returns a list of [TaxRate]s matching the given query parameters.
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
  Future<List<TaxRate>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TaxRateTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TaxRateTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TaxRateTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TaxRate>(
      where: where?.call(TaxRate.t),
      orderBy: orderBy?.call(TaxRate.t),
      orderByList: orderByList?.call(TaxRate.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TaxRate] matching the given query parameters.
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
  Future<TaxRate?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TaxRateTable>? where,
    int? offset,
    _i1.OrderByBuilder<TaxRateTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TaxRateTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TaxRate>(
      where: where?.call(TaxRate.t),
      orderBy: orderBy?.call(TaxRate.t),
      orderByList: orderByList?.call(TaxRate.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TaxRate] by its [id] or null if no such row exists.
  Future<TaxRate?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TaxRate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TaxRate]s in the list and returns the inserted rows.
  ///
  /// The returned [TaxRate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<TaxRate>> insert(
    _i1.DatabaseSession session,
    List<TaxRate> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<TaxRate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [TaxRate] and returns the inserted row.
  ///
  /// The returned [TaxRate] will have its `id` field set.
  Future<TaxRate> insertRow(
    _i1.DatabaseSession session,
    TaxRate row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TaxRate>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TaxRate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TaxRate>> update(
    _i1.DatabaseSession session,
    List<TaxRate> rows, {
    _i1.ColumnSelections<TaxRateTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TaxRate>(
      rows,
      columns: columns?.call(TaxRate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TaxRate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TaxRate> updateRow(
    _i1.DatabaseSession session,
    TaxRate row, {
    _i1.ColumnSelections<TaxRateTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TaxRate>(
      row,
      columns: columns?.call(TaxRate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TaxRate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TaxRate?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TaxRateUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TaxRate>(
      id,
      columnValues: columnValues(TaxRate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TaxRate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TaxRate>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TaxRateUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TaxRateTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TaxRateTable>? orderBy,
    _i1.OrderByListBuilder<TaxRateTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TaxRate>(
      columnValues: columnValues(TaxRate.t.updateTable),
      where: where(TaxRate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TaxRate.t),
      orderByList: orderByList?.call(TaxRate.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TaxRate]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TaxRate>> delete(
    _i1.DatabaseSession session,
    List<TaxRate> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TaxRate>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TaxRate].
  Future<TaxRate> deleteRow(
    _i1.DatabaseSession session,
    TaxRate row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TaxRate>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TaxRate>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TaxRateTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TaxRate>(
      where: where(TaxRate.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TaxRateTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TaxRate>(
      where: where?.call(TaxRate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TaxRate] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TaxRateTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TaxRate>(
      where: where(TaxRate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
