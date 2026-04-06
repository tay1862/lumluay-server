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

abstract class ItemModifierGroup
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ItemModifierGroup._({
    this.id,
    required this.itemId,
    required this.modifierGroupId,
  });

  factory ItemModifierGroup({
    int? id,
    required _i1.UuidValue itemId,
    required _i1.UuidValue modifierGroupId,
  }) = _ItemModifierGroupImpl;

  factory ItemModifierGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemModifierGroup(
      id: jsonSerialization['id'] as int?,
      itemId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['itemId']),
      modifierGroupId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['modifierGroupId'],
      ),
    );
  }

  static final t = ItemModifierGroupTable();

  static const db = ItemModifierGroupRepository._();

  @override
  int? id;

  _i1.UuidValue itemId;

  _i1.UuidValue modifierGroupId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ItemModifierGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ItemModifierGroup copyWith({
    int? id,
    _i1.UuidValue? itemId,
    _i1.UuidValue? modifierGroupId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ItemModifierGroup',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      'modifierGroupId': modifierGroupId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ItemModifierGroup',
      if (id != null) 'id': id,
      'itemId': itemId.toJson(),
      'modifierGroupId': modifierGroupId.toJson(),
    };
  }

  static ItemModifierGroupInclude include() {
    return ItemModifierGroupInclude._();
  }

  static ItemModifierGroupIncludeList includeList({
    _i1.WhereExpressionBuilder<ItemModifierGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemModifierGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemModifierGroupTable>? orderByList,
    ItemModifierGroupInclude? include,
  }) {
    return ItemModifierGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemModifierGroup.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ItemModifierGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemModifierGroupImpl extends ItemModifierGroup {
  _ItemModifierGroupImpl({
    int? id,
    required _i1.UuidValue itemId,
    required _i1.UuidValue modifierGroupId,
  }) : super._(
         id: id,
         itemId: itemId,
         modifierGroupId: modifierGroupId,
       );

  /// Returns a shallow copy of this [ItemModifierGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ItemModifierGroup copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? itemId,
    _i1.UuidValue? modifierGroupId,
  }) {
    return ItemModifierGroup(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      modifierGroupId: modifierGroupId ?? this.modifierGroupId,
    );
  }
}

class ItemModifierGroupUpdateTable
    extends _i1.UpdateTable<ItemModifierGroupTable> {
  ItemModifierGroupUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> itemId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.itemId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> modifierGroupId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.modifierGroupId,
    value,
  );
}

class ItemModifierGroupTable extends _i1.Table<int?> {
  ItemModifierGroupTable({super.tableRelation})
    : super(tableName: 'item_modifier_groups') {
    updateTable = ItemModifierGroupUpdateTable(this);
    itemId = _i1.ColumnUuid(
      'itemId',
      this,
    );
    modifierGroupId = _i1.ColumnUuid(
      'modifierGroupId',
      this,
    );
  }

  late final ItemModifierGroupUpdateTable updateTable;

  late final _i1.ColumnUuid itemId;

  late final _i1.ColumnUuid modifierGroupId;

  @override
  List<_i1.Column> get columns => [
    id,
    itemId,
    modifierGroupId,
  ];
}

class ItemModifierGroupInclude extends _i1.IncludeObject {
  ItemModifierGroupInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ItemModifierGroup.t;
}

class ItemModifierGroupIncludeList extends _i1.IncludeList {
  ItemModifierGroupIncludeList._({
    _i1.WhereExpressionBuilder<ItemModifierGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ItemModifierGroup.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ItemModifierGroup.t;
}

class ItemModifierGroupRepository {
  const ItemModifierGroupRepository._();

  /// Returns a list of [ItemModifierGroup]s matching the given query parameters.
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
  Future<List<ItemModifierGroup>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemModifierGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemModifierGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemModifierGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ItemModifierGroup>(
      where: where?.call(ItemModifierGroup.t),
      orderBy: orderBy?.call(ItemModifierGroup.t),
      orderByList: orderByList?.call(ItemModifierGroup.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ItemModifierGroup] matching the given query parameters.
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
  Future<ItemModifierGroup?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemModifierGroupTable>? where,
    int? offset,
    _i1.OrderByBuilder<ItemModifierGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemModifierGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ItemModifierGroup>(
      where: where?.call(ItemModifierGroup.t),
      orderBy: orderBy?.call(ItemModifierGroup.t),
      orderByList: orderByList?.call(ItemModifierGroup.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ItemModifierGroup] by its [id] or null if no such row exists.
  Future<ItemModifierGroup?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ItemModifierGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ItemModifierGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [ItemModifierGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ItemModifierGroup>> insert(
    _i1.DatabaseSession session,
    List<ItemModifierGroup> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ItemModifierGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ItemModifierGroup] and returns the inserted row.
  ///
  /// The returned [ItemModifierGroup] will have its `id` field set.
  Future<ItemModifierGroup> insertRow(
    _i1.DatabaseSession session,
    ItemModifierGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ItemModifierGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ItemModifierGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ItemModifierGroup>> update(
    _i1.DatabaseSession session,
    List<ItemModifierGroup> rows, {
    _i1.ColumnSelections<ItemModifierGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ItemModifierGroup>(
      rows,
      columns: columns?.call(ItemModifierGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ItemModifierGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ItemModifierGroup> updateRow(
    _i1.DatabaseSession session,
    ItemModifierGroup row, {
    _i1.ColumnSelections<ItemModifierGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ItemModifierGroup>(
      row,
      columns: columns?.call(ItemModifierGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ItemModifierGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ItemModifierGroup?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ItemModifierGroupUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ItemModifierGroup>(
      id,
      columnValues: columnValues(ItemModifierGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ItemModifierGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ItemModifierGroup>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ItemModifierGroupUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<ItemModifierGroupTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemModifierGroupTable>? orderBy,
    _i1.OrderByListBuilder<ItemModifierGroupTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ItemModifierGroup>(
      columnValues: columnValues(ItemModifierGroup.t.updateTable),
      where: where(ItemModifierGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemModifierGroup.t),
      orderByList: orderByList?.call(ItemModifierGroup.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ItemModifierGroup]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ItemModifierGroup>> delete(
    _i1.DatabaseSession session,
    List<ItemModifierGroup> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ItemModifierGroup>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ItemModifierGroup].
  Future<ItemModifierGroup> deleteRow(
    _i1.DatabaseSession session,
    ItemModifierGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ItemModifierGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ItemModifierGroup>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ItemModifierGroupTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ItemModifierGroup>(
      where: where(ItemModifierGroup.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ItemModifierGroupTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ItemModifierGroup>(
      where: where?.call(ItemModifierGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ItemModifierGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ItemModifierGroupTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ItemModifierGroup>(
      where: where(ItemModifierGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
