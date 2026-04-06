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

abstract class RecipeItem
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RecipeItem._({
    this.id,
    required this.recipeId,
    required this.ingredientItemId,
    double? quantity,
    required this.createdAt,
  }) : quantity = quantity ?? 1.0;

  factory RecipeItem({
    int? id,
    required _i1.UuidValue recipeId,
    required _i1.UuidValue ingredientItemId,
    double? quantity,
    required DateTime createdAt,
  }) = _RecipeItemImpl;

  factory RecipeItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecipeItem(
      id: jsonSerialization['id'] as int?,
      recipeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['recipeId'],
      ),
      ingredientItemId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['ingredientItemId'],
      ),
      quantity: (jsonSerialization['quantity'] as num?)?.toDouble(),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RecipeItemTable();

  static const db = RecipeItemRepository._();

  @override
  int? id;

  _i1.UuidValue recipeId;

  _i1.UuidValue ingredientItemId;

  double quantity;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecipeItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RecipeItem copyWith({
    int? id,
    _i1.UuidValue? recipeId,
    _i1.UuidValue? ingredientItemId,
    double? quantity,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecipeItem',
      if (id != null) 'id': id,
      'recipeId': recipeId.toJson(),
      'ingredientItemId': ingredientItemId.toJson(),
      'quantity': quantity,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecipeItem',
      if (id != null) 'id': id,
      'recipeId': recipeId.toJson(),
      'ingredientItemId': ingredientItemId.toJson(),
      'quantity': quantity,
      'createdAt': createdAt.toJson(),
    };
  }

  static RecipeItemInclude include() {
    return RecipeItemInclude._();
  }

  static RecipeItemIncludeList includeList({
    _i1.WhereExpressionBuilder<RecipeItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RecipeItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RecipeItemTable>? orderByList,
    RecipeItemInclude? include,
  }) {
    return RecipeItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecipeItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RecipeItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecipeItemImpl extends RecipeItem {
  _RecipeItemImpl({
    int? id,
    required _i1.UuidValue recipeId,
    required _i1.UuidValue ingredientItemId,
    double? quantity,
    required DateTime createdAt,
  }) : super._(
         id: id,
         recipeId: recipeId,
         ingredientItemId: ingredientItemId,
         quantity: quantity,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RecipeItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RecipeItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? recipeId,
    _i1.UuidValue? ingredientItemId,
    double? quantity,
    DateTime? createdAt,
  }) {
    return RecipeItem(
      id: id is int? ? id : this.id,
      recipeId: recipeId ?? this.recipeId,
      ingredientItemId: ingredientItemId ?? this.ingredientItemId,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RecipeItemUpdateTable extends _i1.UpdateTable<RecipeItemTable> {
  RecipeItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> recipeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.recipeId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> ingredientItemId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.ingredientItemId,
    value,
  );

  _i1.ColumnValue<double, double> quantity(double value) => _i1.ColumnValue(
    table.quantity,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class RecipeItemTable extends _i1.Table<int?> {
  RecipeItemTable({super.tableRelation}) : super(tableName: 'recipe_items') {
    updateTable = RecipeItemUpdateTable(this);
    recipeId = _i1.ColumnUuid(
      'recipeId',
      this,
    );
    ingredientItemId = _i1.ColumnUuid(
      'ingredientItemId',
      this,
    );
    quantity = _i1.ColumnDouble(
      'quantity',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RecipeItemUpdateTable updateTable;

  late final _i1.ColumnUuid recipeId;

  late final _i1.ColumnUuid ingredientItemId;

  late final _i1.ColumnDouble quantity;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    recipeId,
    ingredientItemId,
    quantity,
    createdAt,
  ];
}

class RecipeItemInclude extends _i1.IncludeObject {
  RecipeItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => RecipeItem.t;
}

class RecipeItemIncludeList extends _i1.IncludeList {
  RecipeItemIncludeList._({
    _i1.WhereExpressionBuilder<RecipeItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecipeItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RecipeItem.t;
}

class RecipeItemRepository {
  const RecipeItemRepository._();

  /// Returns a list of [RecipeItem]s matching the given query parameters.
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
  Future<List<RecipeItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RecipeItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RecipeItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RecipeItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecipeItem>(
      where: where?.call(RecipeItem.t),
      orderBy: orderBy?.call(RecipeItem.t),
      orderByList: orderByList?.call(RecipeItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RecipeItem] matching the given query parameters.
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
  Future<RecipeItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RecipeItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<RecipeItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RecipeItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecipeItem>(
      where: where?.call(RecipeItem.t),
      orderBy: orderBy?.call(RecipeItem.t),
      orderByList: orderByList?.call(RecipeItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecipeItem] by its [id] or null if no such row exists.
  Future<RecipeItem?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecipeItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecipeItem]s in the list and returns the inserted rows.
  ///
  /// The returned [RecipeItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RecipeItem>> insert(
    _i1.DatabaseSession session,
    List<RecipeItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RecipeItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RecipeItem] and returns the inserted row.
  ///
  /// The returned [RecipeItem] will have its `id` field set.
  Future<RecipeItem> insertRow(
    _i1.DatabaseSession session,
    RecipeItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecipeItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RecipeItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RecipeItem>> update(
    _i1.DatabaseSession session,
    List<RecipeItem> rows, {
    _i1.ColumnSelections<RecipeItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RecipeItem>(
      rows,
      columns: columns?.call(RecipeItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecipeItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecipeItem> updateRow(
    _i1.DatabaseSession session,
    RecipeItem row, {
    _i1.ColumnSelections<RecipeItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecipeItem>(
      row,
      columns: columns?.call(RecipeItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecipeItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecipeItem?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<RecipeItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RecipeItem>(
      id,
      columnValues: columnValues(RecipeItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecipeItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RecipeItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RecipeItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RecipeItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RecipeItemTable>? orderBy,
    _i1.OrderByListBuilder<RecipeItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RecipeItem>(
      columnValues: columnValues(RecipeItem.t.updateTable),
      where: where(RecipeItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecipeItem.t),
      orderByList: orderByList?.call(RecipeItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RecipeItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RecipeItem>> delete(
    _i1.DatabaseSession session,
    List<RecipeItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RecipeItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RecipeItem].
  Future<RecipeItem> deleteRow(
    _i1.DatabaseSession session,
    RecipeItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecipeItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RecipeItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RecipeItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RecipeItem>(
      where: where(RecipeItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RecipeItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RecipeItem>(
      where: where?.call(RecipeItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecipeItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RecipeItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecipeItem>(
      where: where(RecipeItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
