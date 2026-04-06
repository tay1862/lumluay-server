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

abstract class VariantGroup
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  VariantGroup._({
    this.id,
    required this.itemId,
    required this.name,
    int? sortOrder,
    required this.createdAt,
    required this.updatedAt,
  }) : sortOrder = sortOrder ?? 0;

  factory VariantGroup({
    int? id,
    required _i1.UuidValue itemId,
    required String name,
    int? sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _VariantGroupImpl;

  factory VariantGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return VariantGroup(
      id: jsonSerialization['id'] as int?,
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      name: jsonSerialization['name'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = VariantGroupTable();

  static const db = VariantGroupRepository._();

  @override
  int? id;

  _i1.UuidValue itemId;

  String name;

  int sortOrder;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [VariantGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  VariantGroup copyWith({
    int? id,
    _i1.UuidValue? itemId,
    String? name,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VariantGroup',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      'name': name,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VariantGroup',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      'name': name,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static VariantGroupInclude include() {
    return VariantGroupInclude._();
  }

  static VariantGroupIncludeList includeList({
    _i1.WhereExpressionBuilder<VariantGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VariantGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VariantGroupTable>? orderByList,
    VariantGroupInclude? include,
  }) {
    return VariantGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VariantGroup.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(VariantGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VariantGroupImpl extends VariantGroup {
  _VariantGroupImpl({
    int? id,
    required _i1.UuidValue itemId,
    required String name,
    int? sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         itemId: itemId,
         name: name,
         sortOrder: sortOrder,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VariantGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  VariantGroup copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? itemId,
    String? name,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VariantGroup(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class VariantGroupUpdateTable extends _i1.UpdateTable<VariantGroupTable> {
  VariantGroupUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> itemId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.itemId,
        value,
      );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> sortOrder(int value) => _i1.ColumnValue(
    table.sortOrder,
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

class VariantGroupTable extends _i1.Table<int?> {
  VariantGroupTable({super.tableRelation})
    : super(tableName: 'variant_groups') {
    updateTable = VariantGroupUpdateTable(this);
    itemId = _i1.ColumnUuid(
      'itemId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    sortOrder = _i1.ColumnInt(
      'sortOrder',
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

  late final VariantGroupUpdateTable updateTable;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt sortOrder;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    itemId,
    name,
    sortOrder,
    createdAt,
    updatedAt,
  ];
}

class VariantGroupInclude extends _i1.IncludeObject {
  VariantGroupInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => VariantGroup.t;
}

class VariantGroupIncludeList extends _i1.IncludeList {
  VariantGroupIncludeList._({
    _i1.WhereExpressionBuilder<VariantGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VariantGroup.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => VariantGroup.t;
}

class VariantGroupRepository {
  const VariantGroupRepository._();

  /// Returns a list of [VariantGroup]s matching the given query parameters.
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
  Future<List<VariantGroup>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VariantGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VariantGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VariantGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VariantGroup>(
      where: where?.call(VariantGroup.t),
      orderBy: orderBy?.call(VariantGroup.t),
      orderByList: orderByList?.call(VariantGroup.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [VariantGroup] matching the given query parameters.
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
  Future<VariantGroup?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VariantGroupTable>? where,
    int? offset,
    _i1.OrderByBuilder<VariantGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<VariantGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VariantGroup>(
      where: where?.call(VariantGroup.t),
      orderBy: orderBy?.call(VariantGroup.t),
      orderByList: orderByList?.call(VariantGroup.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VariantGroup] by its [id] or null if no such row exists.
  Future<VariantGroup?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VariantGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VariantGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [VariantGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<VariantGroup>> insert(
    _i1.DatabaseSession session,
    List<VariantGroup> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<VariantGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [VariantGroup] and returns the inserted row.
  ///
  /// The returned [VariantGroup] will have its `id` field set.
  Future<VariantGroup> insertRow(
    _i1.DatabaseSession session,
    VariantGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<VariantGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [VariantGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<VariantGroup>> update(
    _i1.DatabaseSession session,
    List<VariantGroup> rows, {
    _i1.ColumnSelections<VariantGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<VariantGroup>(
      rows,
      columns: columns?.call(VariantGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VariantGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VariantGroup> updateRow(
    _i1.DatabaseSession session,
    VariantGroup row, {
    _i1.ColumnSelections<VariantGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<VariantGroup>(
      row,
      columns: columns?.call(VariantGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VariantGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VariantGroup?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<VariantGroupUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<VariantGroup>(
      id,
      columnValues: columnValues(VariantGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VariantGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<VariantGroup>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<VariantGroupUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<VariantGroupTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<VariantGroupTable>? orderBy,
    _i1.OrderByListBuilder<VariantGroupTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<VariantGroup>(
      columnValues: columnValues(VariantGroup.t.updateTable),
      where: where(VariantGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VariantGroup.t),
      orderByList: orderByList?.call(VariantGroup.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [VariantGroup]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<VariantGroup>> delete(
    _i1.DatabaseSession session,
    List<VariantGroup> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<VariantGroup>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [VariantGroup].
  Future<VariantGroup> deleteRow(
    _i1.DatabaseSession session,
    VariantGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VariantGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<VariantGroup>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<VariantGroupTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<VariantGroup>(
      where: where(VariantGroup.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<VariantGroupTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<VariantGroup>(
      where: where?.call(VariantGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VariantGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<VariantGroupTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VariantGroup>(
      where: where(VariantGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
