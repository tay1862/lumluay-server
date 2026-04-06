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

abstract class ModifierGroup
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ModifierGroup._({
    this.id,
    required this.storeId,
    required this.name,
    int? minSelect,
    int? maxSelect,
    required this.createdAt,
    required this.updatedAt,
  }) : minSelect = minSelect ?? 0,
       maxSelect = maxSelect ?? 1;

  factory ModifierGroup({
    int? id,
    required _i1.UuidValue storeId,
    required String name,
    int? minSelect,
    int? maxSelect,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ModifierGroupImpl;

  factory ModifierGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModifierGroup(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      name: jsonSerialization['name'] as String,
      minSelect: jsonSerialization['minSelect'] as int?,
      maxSelect: jsonSerialization['maxSelect'] as int?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ModifierGroupTable();

  static const db = ModifierGroupRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  String name;

  int minSelect;

  int maxSelect;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ModifierGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ModifierGroup copyWith({
    int? id,
    _i1.UuidValue? storeId,
    String? name,
    int? minSelect,
    int? maxSelect,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModifierGroup',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'name': name,
      'minSelect': minSelect,
      'maxSelect': maxSelect,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModifierGroup',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'name': name,
      'minSelect': minSelect,
      'maxSelect': maxSelect,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ModifierGroupInclude include() {
    return ModifierGroupInclude._();
  }

  static ModifierGroupIncludeList includeList({
    _i1.WhereExpressionBuilder<ModifierGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ModifierGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ModifierGroupTable>? orderByList,
    ModifierGroupInclude? include,
  }) {
    return ModifierGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModifierGroup.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ModifierGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModifierGroupImpl extends ModifierGroup {
  _ModifierGroupImpl({
    int? id,
    required _i1.UuidValue storeId,
    required String name,
    int? minSelect,
    int? maxSelect,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         name: name,
         minSelect: minSelect,
         maxSelect: maxSelect,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ModifierGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ModifierGroup copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    String? name,
    int? minSelect,
    int? maxSelect,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ModifierGroup(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      name: name ?? this.name,
      minSelect: minSelect ?? this.minSelect,
      maxSelect: maxSelect ?? this.maxSelect,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ModifierGroupUpdateTable extends _i1.UpdateTable<ModifierGroupTable> {
  ModifierGroupUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> minSelect(int value) => _i1.ColumnValue(
    table.minSelect,
    value,
  );

  _i1.ColumnValue<int, int> maxSelect(int value) => _i1.ColumnValue(
    table.maxSelect,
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

class ModifierGroupTable extends _i1.Table<int?> {
  ModifierGroupTable({super.tableRelation})
    : super(tableName: 'modifier_groups') {
    updateTable = ModifierGroupUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    minSelect = _i1.ColumnInt(
      'minSelect',
      this,
      hasDefault: true,
    );
    maxSelect = _i1.ColumnInt(
      'maxSelect',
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

  late final ModifierGroupUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt minSelect;

  late final _i1.ColumnInt maxSelect;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    name,
    minSelect,
    maxSelect,
    createdAt,
    updatedAt,
  ];
}

class ModifierGroupInclude extends _i1.IncludeObject {
  ModifierGroupInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ModifierGroup.t;
}

class ModifierGroupIncludeList extends _i1.IncludeList {
  ModifierGroupIncludeList._({
    _i1.WhereExpressionBuilder<ModifierGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ModifierGroup.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ModifierGroup.t;
}

class ModifierGroupRepository {
  const ModifierGroupRepository._();

  /// Returns a list of [ModifierGroup]s matching the given query parameters.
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
  Future<List<ModifierGroup>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ModifierGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ModifierGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ModifierGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ModifierGroup>(
      where: where?.call(ModifierGroup.t),
      orderBy: orderBy?.call(ModifierGroup.t),
      orderByList: orderByList?.call(ModifierGroup.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ModifierGroup] matching the given query parameters.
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
  Future<ModifierGroup?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ModifierGroupTable>? where,
    int? offset,
    _i1.OrderByBuilder<ModifierGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ModifierGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ModifierGroup>(
      where: where?.call(ModifierGroup.t),
      orderBy: orderBy?.call(ModifierGroup.t),
      orderByList: orderByList?.call(ModifierGroup.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ModifierGroup] by its [id] or null if no such row exists.
  Future<ModifierGroup?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ModifierGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ModifierGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [ModifierGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ModifierGroup>> insert(
    _i1.DatabaseSession session,
    List<ModifierGroup> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ModifierGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ModifierGroup] and returns the inserted row.
  ///
  /// The returned [ModifierGroup] will have its `id` field set.
  Future<ModifierGroup> insertRow(
    _i1.DatabaseSession session,
    ModifierGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ModifierGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ModifierGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ModifierGroup>> update(
    _i1.DatabaseSession session,
    List<ModifierGroup> rows, {
    _i1.ColumnSelections<ModifierGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ModifierGroup>(
      rows,
      columns: columns?.call(ModifierGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ModifierGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ModifierGroup> updateRow(
    _i1.DatabaseSession session,
    ModifierGroup row, {
    _i1.ColumnSelections<ModifierGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ModifierGroup>(
      row,
      columns: columns?.call(ModifierGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ModifierGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ModifierGroup?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ModifierGroupUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ModifierGroup>(
      id,
      columnValues: columnValues(ModifierGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ModifierGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ModifierGroup>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ModifierGroupUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ModifierGroupTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ModifierGroupTable>? orderBy,
    _i1.OrderByListBuilder<ModifierGroupTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ModifierGroup>(
      columnValues: columnValues(ModifierGroup.t.updateTable),
      where: where(ModifierGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModifierGroup.t),
      orderByList: orderByList?.call(ModifierGroup.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ModifierGroup]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ModifierGroup>> delete(
    _i1.DatabaseSession session,
    List<ModifierGroup> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ModifierGroup>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ModifierGroup].
  Future<ModifierGroup> deleteRow(
    _i1.DatabaseSession session,
    ModifierGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ModifierGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ModifierGroup>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ModifierGroupTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ModifierGroup>(
      where: where(ModifierGroup.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ModifierGroupTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ModifierGroup>(
      where: where?.call(ModifierGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ModifierGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ModifierGroupTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ModifierGroup>(
      where: where(ModifierGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
