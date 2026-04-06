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

abstract class Modifier
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Modifier._({
    this.id,
    required this.modifierGroupId,
    required this.name,
    double? priceAdjustment,
    required this.createdAt,
    required this.updatedAt,
  }) : priceAdjustment = priceAdjustment ?? 0.0;

  factory Modifier({
    int? id,
    required _i1.UuidValue modifierGroupId,
    required String name,
    double? priceAdjustment,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ModifierImpl;

  factory Modifier.fromJson(Map<String, dynamic> jsonSerialization) {
    return Modifier(
      id: jsonSerialization['id'] as int?,
      modifierGroupId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['modifierGroupId'],
      ),
      name: jsonSerialization['name'] as String,
      priceAdjustment: (jsonSerialization['priceAdjustment'] as num?)
          ?.toDouble(),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ModifierTable();

  static const db = ModifierRepository._();

  @override
  int? id;

  _i1.UuidValue modifierGroupId;

  String name;

  double priceAdjustment;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Modifier]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Modifier copyWith({
    int? id,
    _i1.UuidValue? modifierGroupId,
    String? name,
    double? priceAdjustment,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Modifier',
      if (id != null) 'id': id,
      'modifierGroupId': modifierGroupId.toJson(),
      'name': name,
      'priceAdjustment': priceAdjustment,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Modifier',
      if (id != null) 'id': id,
      'modifierGroupId': modifierGroupId.toJson(),
      'name': name,
      'priceAdjustment': priceAdjustment,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ModifierInclude include() {
    return ModifierInclude._();
  }

  static ModifierIncludeList includeList({
    _i1.WhereExpressionBuilder<ModifierTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ModifierTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ModifierTable>? orderByList,
    ModifierInclude? include,
  }) {
    return ModifierIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Modifier.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Modifier.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModifierImpl extends Modifier {
  _ModifierImpl({
    int? id,
    required _i1.UuidValue modifierGroupId,
    required String name,
    double? priceAdjustment,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         modifierGroupId: modifierGroupId,
         name: name,
         priceAdjustment: priceAdjustment,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Modifier]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Modifier copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? modifierGroupId,
    String? name,
    double? priceAdjustment,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Modifier(
      id: id is int? ? id : this.id,
      modifierGroupId: modifierGroupId ?? this.modifierGroupId,
      name: name ?? this.name,
      priceAdjustment: priceAdjustment ?? this.priceAdjustment,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ModifierUpdateTable extends _i1.UpdateTable<ModifierTable> {
  ModifierUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> modifierGroupId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.modifierGroupId,
    value,
  );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<double, double> priceAdjustment(double value) =>
      _i1.ColumnValue(
        table.priceAdjustment,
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

class ModifierTable extends _i1.Table<int?> {
  ModifierTable({super.tableRelation}) : super(tableName: 'modifiers') {
    updateTable = ModifierUpdateTable(this);
    modifierGroupId = _i1.ColumnUuid(
      'modifierGroupId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    priceAdjustment = _i1.ColumnDouble(
      'priceAdjustment',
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

  late final ModifierUpdateTable updateTable;

  late final _i1.ColumnUuid modifierGroupId;

  late final _i1.ColumnString name;

  late final _i1.ColumnDouble priceAdjustment;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    modifierGroupId,
    name,
    priceAdjustment,
    createdAt,
    updatedAt,
  ];
}

class ModifierInclude extends _i1.IncludeObject {
  ModifierInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Modifier.t;
}

class ModifierIncludeList extends _i1.IncludeList {
  ModifierIncludeList._({
    _i1.WhereExpressionBuilder<ModifierTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Modifier.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Modifier.t;
}

class ModifierRepository {
  const ModifierRepository._();

  /// Returns a list of [Modifier]s matching the given query parameters.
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
  Future<List<Modifier>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ModifierTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ModifierTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ModifierTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Modifier>(
      where: where?.call(Modifier.t),
      orderBy: orderBy?.call(Modifier.t),
      orderByList: orderByList?.call(Modifier.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Modifier] matching the given query parameters.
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
  Future<Modifier?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ModifierTable>? where,
    int? offset,
    _i1.OrderByBuilder<ModifierTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ModifierTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Modifier>(
      where: where?.call(Modifier.t),
      orderBy: orderBy?.call(Modifier.t),
      orderByList: orderByList?.call(Modifier.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Modifier] by its [id] or null if no such row exists.
  Future<Modifier?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Modifier>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Modifier]s in the list and returns the inserted rows.
  ///
  /// The returned [Modifier]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Modifier>> insert(
    _i1.DatabaseSession session,
    List<Modifier> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Modifier>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Modifier] and returns the inserted row.
  ///
  /// The returned [Modifier] will have its `id` field set.
  Future<Modifier> insertRow(
    _i1.DatabaseSession session,
    Modifier row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Modifier>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Modifier]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Modifier>> update(
    _i1.DatabaseSession session,
    List<Modifier> rows, {
    _i1.ColumnSelections<ModifierTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Modifier>(
      rows,
      columns: columns?.call(Modifier.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Modifier]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Modifier> updateRow(
    _i1.DatabaseSession session,
    Modifier row, {
    _i1.ColumnSelections<ModifierTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Modifier>(
      row,
      columns: columns?.call(Modifier.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Modifier] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Modifier?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ModifierUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Modifier>(
      id,
      columnValues: columnValues(Modifier.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Modifier]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Modifier>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ModifierUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ModifierTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ModifierTable>? orderBy,
    _i1.OrderByListBuilder<ModifierTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Modifier>(
      columnValues: columnValues(Modifier.t.updateTable),
      where: where(Modifier.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Modifier.t),
      orderByList: orderByList?.call(Modifier.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Modifier]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Modifier>> delete(
    _i1.DatabaseSession session,
    List<Modifier> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Modifier>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Modifier].
  Future<Modifier> deleteRow(
    _i1.DatabaseSession session,
    Modifier row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Modifier>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Modifier>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ModifierTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Modifier>(
      where: where(Modifier.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ModifierTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Modifier>(
      where: where?.call(Modifier.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Modifier] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ModifierTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Modifier>(
      where: where(Modifier.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
