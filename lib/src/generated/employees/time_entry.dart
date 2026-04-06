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

abstract class TimeEntry
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  TimeEntry._({
    this.id,
    required this.employeeId,
    required this.clockIn,
    this.clockOut,
    required this.createdAt,
  });

  factory TimeEntry({
    int? id,
    required _i1.UuidValue employeeId,
    required DateTime clockIn,
    DateTime? clockOut,
    required DateTime createdAt,
  }) = _TimeEntryImpl;

  factory TimeEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return TimeEntry(
      id: jsonSerialization['id'] as int?,
      employeeId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['employeeId'],
      ),
      clockIn: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['clockIn']),
      clockOut: jsonSerialization['clockOut'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['clockOut']),
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = TimeEntryTable();

  static const db = TimeEntryRepository._();

  @override
  int? id;

  _i1.UuidValue employeeId;

  DateTime clockIn;

  DateTime? clockOut;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [TimeEntry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TimeEntry copyWith({
    int? id,
    _i1.UuidValue? employeeId,
    DateTime? clockIn,
    DateTime? clockOut,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TimeEntry',
      if (id != null) 'id': id,
      'employeeId': employeeId.toJson(),
      'clockIn': clockIn.toJson(),
      if (clockOut != null) 'clockOut': clockOut?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TimeEntry',
      if (id != null) 'id': id,
      'employeeId': employeeId.toJson(),
      'clockIn': clockIn.toJson(),
      if (clockOut != null) 'clockOut': clockOut?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static TimeEntryInclude include() {
    return TimeEntryInclude._();
  }

  static TimeEntryIncludeList includeList({
    _i1.WhereExpressionBuilder<TimeEntryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TimeEntryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TimeEntryTable>? orderByList,
    TimeEntryInclude? include,
  }) {
    return TimeEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TimeEntry.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TimeEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TimeEntryImpl extends TimeEntry {
  _TimeEntryImpl({
    int? id,
    required _i1.UuidValue employeeId,
    required DateTime clockIn,
    DateTime? clockOut,
    required DateTime createdAt,
  }) : super._(
         id: id,
         employeeId: employeeId,
         clockIn: clockIn,
         clockOut: clockOut,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TimeEntry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TimeEntry copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? employeeId,
    DateTime? clockIn,
    Object? clockOut = _Undefined,
    DateTime? createdAt,
  }) {
    return TimeEntry(
      id: id is int? ? id : this.id,
      employeeId: employeeId ?? this.employeeId,
      clockIn: clockIn ?? this.clockIn,
      clockOut: clockOut is DateTime? ? clockOut : this.clockOut,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TimeEntryUpdateTable extends _i1.UpdateTable<TimeEntryTable> {
  TimeEntryUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> employeeId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.employeeId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> clockIn(DateTime value) =>
      _i1.ColumnValue(
        table.clockIn,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> clockOut(DateTime? value) =>
      _i1.ColumnValue(
        table.clockOut,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class TimeEntryTable extends _i1.Table<int?> {
  TimeEntryTable({super.tableRelation}) : super(tableName: 'time_entries') {
    updateTable = TimeEntryUpdateTable(this);
    employeeId = _i1.ColumnUuid(
      'employeeId',
      this,
    );
    clockIn = _i1.ColumnDateTime(
      'clockIn',
      this,
    );
    clockOut = _i1.ColumnDateTime(
      'clockOut',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final TimeEntryUpdateTable updateTable;

  late final _i1.ColumnUuid employeeId;

  late final _i1.ColumnDateTime clockIn;

  late final _i1.ColumnDateTime clockOut;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    employeeId,
    clockIn,
    clockOut,
    createdAt,
  ];
}

class TimeEntryInclude extends _i1.IncludeObject {
  TimeEntryInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => TimeEntry.t;
}

class TimeEntryIncludeList extends _i1.IncludeList {
  TimeEntryIncludeList._({
    _i1.WhereExpressionBuilder<TimeEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TimeEntry.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TimeEntry.t;
}

class TimeEntryRepository {
  const TimeEntryRepository._();

  /// Returns a list of [TimeEntry]s matching the given query parameters.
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
  Future<List<TimeEntry>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TimeEntryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TimeEntryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TimeEntryTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TimeEntry>(
      where: where?.call(TimeEntry.t),
      orderBy: orderBy?.call(TimeEntry.t),
      orderByList: orderByList?.call(TimeEntry.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TimeEntry] matching the given query parameters.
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
  Future<TimeEntry?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TimeEntryTable>? where,
    int? offset,
    _i1.OrderByBuilder<TimeEntryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TimeEntryTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TimeEntry>(
      where: where?.call(TimeEntry.t),
      orderBy: orderBy?.call(TimeEntry.t),
      orderByList: orderByList?.call(TimeEntry.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TimeEntry] by its [id] or null if no such row exists.
  Future<TimeEntry?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TimeEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TimeEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [TimeEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<TimeEntry>> insert(
    _i1.DatabaseSession session,
    List<TimeEntry> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<TimeEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [TimeEntry] and returns the inserted row.
  ///
  /// The returned [TimeEntry] will have its `id` field set.
  Future<TimeEntry> insertRow(
    _i1.DatabaseSession session,
    TimeEntry row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TimeEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TimeEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TimeEntry>> update(
    _i1.DatabaseSession session,
    List<TimeEntry> rows, {
    _i1.ColumnSelections<TimeEntryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TimeEntry>(
      rows,
      columns: columns?.call(TimeEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TimeEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TimeEntry> updateRow(
    _i1.DatabaseSession session,
    TimeEntry row, {
    _i1.ColumnSelections<TimeEntryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TimeEntry>(
      row,
      columns: columns?.call(TimeEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TimeEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TimeEntry?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TimeEntryUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TimeEntry>(
      id,
      columnValues: columnValues(TimeEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TimeEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TimeEntry>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TimeEntryUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TimeEntryTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TimeEntryTable>? orderBy,
    _i1.OrderByListBuilder<TimeEntryTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TimeEntry>(
      columnValues: columnValues(TimeEntry.t.updateTable),
      where: where(TimeEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TimeEntry.t),
      orderByList: orderByList?.call(TimeEntry.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TimeEntry]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TimeEntry>> delete(
    _i1.DatabaseSession session,
    List<TimeEntry> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TimeEntry>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TimeEntry].
  Future<TimeEntry> deleteRow(
    _i1.DatabaseSession session,
    TimeEntry row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TimeEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TimeEntry>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TimeEntryTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TimeEntry>(
      where: where(TimeEntry.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TimeEntryTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TimeEntry>(
      where: where?.call(TimeEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TimeEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TimeEntryTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TimeEntry>(
      where: where(TimeEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
