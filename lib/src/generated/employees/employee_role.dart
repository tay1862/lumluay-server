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

abstract class EmployeeRole
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  EmployeeRole._({
    this.id,
    required this.storeId,
    required this.name,
    this.permissions,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EmployeeRole({
    int? id,
    required _i1.UuidValue storeId,
    required String name,
    String? permissions,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _EmployeeRoleImpl;

  factory EmployeeRole.fromJson(Map<String, dynamic> jsonSerialization) {
    return EmployeeRole(
      id: jsonSerialization['id'] as int?,
      storeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['storeId'],
      ),
      name: jsonSerialization['name'] as String,
      permissions: jsonSerialization['permissions'] as String?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = EmployeeRoleTable();

  static const db = EmployeeRoleRepository._();

  @override
  int? id;

  _i1.UuidValue storeId;

  String name;

  String? permissions;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [EmployeeRole]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  EmployeeRole copyWith({
    int? id,
    _i1.UuidValue? storeId,
    String? name,
    String? permissions,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EmployeeRole',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'name': name,
      if (permissions != null) 'permissions': permissions,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EmployeeRole',
      if (id != null) 'id': id,
      'storeId': storeId.toJson(),
      'name': name,
      if (permissions != null) 'permissions': permissions,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EmployeeRoleInclude include() {
    return EmployeeRoleInclude._();
  }

  static EmployeeRoleIncludeList includeList({
    _i1.WhereExpressionBuilder<EmployeeRoleTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EmployeeRoleTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EmployeeRoleTable>? orderByList,
    EmployeeRoleInclude? include,
  }) {
    return EmployeeRoleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EmployeeRole.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(EmployeeRole.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EmployeeRoleImpl extends EmployeeRole {
  _EmployeeRoleImpl({
    int? id,
    required _i1.UuidValue storeId,
    required String name,
    String? permissions,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         storeId: storeId,
         name: name,
         permissions: permissions,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EmployeeRole]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  EmployeeRole copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? storeId,
    String? name,
    Object? permissions = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EmployeeRole(
      id: id is int? ? id : this.id,
      storeId: storeId ?? this.storeId,
      name: name ?? this.name,
      permissions: permissions is String? ? permissions : this.permissions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EmployeeRoleUpdateTable extends _i1.UpdateTable<EmployeeRoleTable> {
  EmployeeRoleUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> storeId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.storeId,
        value,
      );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> permissions(String? value) => _i1.ColumnValue(
    table.permissions,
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

class EmployeeRoleTable extends _i1.Table<int?> {
  EmployeeRoleTable({super.tableRelation})
    : super(tableName: 'employee_roles') {
    updateTable = EmployeeRoleUpdateTable(this);
    storeId = _i1.ColumnUuid(
      'storeId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    permissions = _i1.ColumnString(
      'permissions',
      this,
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

  late final EmployeeRoleUpdateTable updateTable;

  late final _i1.ColumnUuid storeId;

  late final _i1.ColumnString name;

  late final _i1.ColumnString permissions;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    storeId,
    name,
    permissions,
    createdAt,
    updatedAt,
  ];
}

class EmployeeRoleInclude extends _i1.IncludeObject {
  EmployeeRoleInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => EmployeeRole.t;
}

class EmployeeRoleIncludeList extends _i1.IncludeList {
  EmployeeRoleIncludeList._({
    _i1.WhereExpressionBuilder<EmployeeRoleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EmployeeRole.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => EmployeeRole.t;
}

class EmployeeRoleRepository {
  const EmployeeRoleRepository._();

  /// Returns a list of [EmployeeRole]s matching the given query parameters.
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
  Future<List<EmployeeRole>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<EmployeeRoleTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EmployeeRoleTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EmployeeRoleTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EmployeeRole>(
      where: where?.call(EmployeeRole.t),
      orderBy: orderBy?.call(EmployeeRole.t),
      orderByList: orderByList?.call(EmployeeRole.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EmployeeRole] matching the given query parameters.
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
  Future<EmployeeRole?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<EmployeeRoleTable>? where,
    int? offset,
    _i1.OrderByBuilder<EmployeeRoleTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EmployeeRoleTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EmployeeRole>(
      where: where?.call(EmployeeRole.t),
      orderBy: orderBy?.call(EmployeeRole.t),
      orderByList: orderByList?.call(EmployeeRole.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EmployeeRole] by its [id] or null if no such row exists.
  Future<EmployeeRole?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EmployeeRole>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EmployeeRole]s in the list and returns the inserted rows.
  ///
  /// The returned [EmployeeRole]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<EmployeeRole>> insert(
    _i1.DatabaseSession session,
    List<EmployeeRole> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<EmployeeRole>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [EmployeeRole] and returns the inserted row.
  ///
  /// The returned [EmployeeRole] will have its `id` field set.
  Future<EmployeeRole> insertRow(
    _i1.DatabaseSession session,
    EmployeeRole row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<EmployeeRole>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [EmployeeRole]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<EmployeeRole>> update(
    _i1.DatabaseSession session,
    List<EmployeeRole> rows, {
    _i1.ColumnSelections<EmployeeRoleTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<EmployeeRole>(
      rows,
      columns: columns?.call(EmployeeRole.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EmployeeRole]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EmployeeRole> updateRow(
    _i1.DatabaseSession session,
    EmployeeRole row, {
    _i1.ColumnSelections<EmployeeRoleTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<EmployeeRole>(
      row,
      columns: columns?.call(EmployeeRole.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EmployeeRole] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EmployeeRole?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<EmployeeRoleUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<EmployeeRole>(
      id,
      columnValues: columnValues(EmployeeRole.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EmployeeRole]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<EmployeeRole>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<EmployeeRoleUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<EmployeeRoleTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EmployeeRoleTable>? orderBy,
    _i1.OrderByListBuilder<EmployeeRoleTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<EmployeeRole>(
      columnValues: columnValues(EmployeeRole.t.updateTable),
      where: where(EmployeeRole.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EmployeeRole.t),
      orderByList: orderByList?.call(EmployeeRole.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [EmployeeRole]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<EmployeeRole>> delete(
    _i1.DatabaseSession session,
    List<EmployeeRole> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<EmployeeRole>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [EmployeeRole].
  Future<EmployeeRole> deleteRow(
    _i1.DatabaseSession session,
    EmployeeRole row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EmployeeRole>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<EmployeeRole>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<EmployeeRoleTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<EmployeeRole>(
      where: where(EmployeeRole.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<EmployeeRoleTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<EmployeeRole>(
      where: where?.call(EmployeeRole.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EmployeeRole] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<EmployeeRoleTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EmployeeRole>(
      where: where(EmployeeRole.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
