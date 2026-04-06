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

abstract class Webhook
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Webhook._({
    this.id,
    required this.accountId,
    required this.url,
    this.events,
    bool? active,
    required this.secret,
    required this.createdAt,
  }) : active = active ?? true;

  factory Webhook({
    int? id,
    required _i1.UuidValue accountId,
    required String url,
    String? events,
    bool? active,
    required String secret,
    required DateTime createdAt,
  }) = _WebhookImpl;

  factory Webhook.fromJson(Map<String, dynamic> jsonSerialization) {
    return Webhook(
      id: jsonSerialization['id'] as int?,
      accountId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['accountId'],
      ),
      url: jsonSerialization['url'] as String,
      events: jsonSerialization['events'] as String?,
      active: jsonSerialization['active'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['active']),
      secret: jsonSerialization['secret'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = WebhookTable();

  static const db = WebhookRepository._();

  @override
  int? id;

  _i1.UuidValue accountId;

  String url;

  String? events;

  bool active;

  String secret;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Webhook]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Webhook copyWith({
    int? id,
    _i1.UuidValue? accountId,
    String? url,
    String? events,
    bool? active,
    String? secret,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Webhook',
      if (id != null) 'id': id,
      'accountId': accountId.toJson(),
      'url': url,
      if (events != null) 'events': events,
      'active': active,
      'secret': secret,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Webhook',
      if (id != null) 'id': id,
      'accountId': accountId.toJson(),
      'url': url,
      if (events != null) 'events': events,
      'active': active,
      'secret': secret,
      'createdAt': createdAt.toJson(),
    };
  }

  static WebhookInclude include() {
    return WebhookInclude._();
  }

  static WebhookIncludeList includeList({
    _i1.WhereExpressionBuilder<WebhookTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WebhookTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WebhookTable>? orderByList,
    WebhookInclude? include,
  }) {
    return WebhookIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Webhook.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Webhook.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WebhookImpl extends Webhook {
  _WebhookImpl({
    int? id,
    required _i1.UuidValue accountId,
    required String url,
    String? events,
    bool? active,
    required String secret,
    required DateTime createdAt,
  }) : super._(
         id: id,
         accountId: accountId,
         url: url,
         events: events,
         active: active,
         secret: secret,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Webhook]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Webhook copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? accountId,
    String? url,
    Object? events = _Undefined,
    bool? active,
    String? secret,
    DateTime? createdAt,
  }) {
    return Webhook(
      id: id is int? ? id : this.id,
      accountId: accountId ?? this.accountId,
      url: url ?? this.url,
      events: events is String? ? events : this.events,
      active: active ?? this.active,
      secret: secret ?? this.secret,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WebhookUpdateTable extends _i1.UpdateTable<WebhookTable> {
  WebhookUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> accountId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.accountId,
    value,
  );

  _i1.ColumnValue<String, String> url(String value) => _i1.ColumnValue(
    table.url,
    value,
  );

  _i1.ColumnValue<String, String> events(String? value) => _i1.ColumnValue(
    table.events,
    value,
  );

  _i1.ColumnValue<bool, bool> active(bool value) => _i1.ColumnValue(
    table.active,
    value,
  );

  _i1.ColumnValue<String, String> secret(String value) => _i1.ColumnValue(
    table.secret,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class WebhookTable extends _i1.Table<int?> {
  WebhookTable({super.tableRelation}) : super(tableName: 'webhooks') {
    updateTable = WebhookUpdateTable(this);
    accountId = _i1.ColumnUuid(
      'accountId',
      this,
    );
    url = _i1.ColumnString(
      'url',
      this,
    );
    events = _i1.ColumnString(
      'events',
      this,
    );
    active = _i1.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
    secret = _i1.ColumnString(
      'secret',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final WebhookUpdateTable updateTable;

  late final _i1.ColumnUuid accountId;

  late final _i1.ColumnString url;

  late final _i1.ColumnString events;

  late final _i1.ColumnBool active;

  late final _i1.ColumnString secret;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    accountId,
    url,
    events,
    active,
    secret,
    createdAt,
  ];
}

class WebhookInclude extends _i1.IncludeObject {
  WebhookInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Webhook.t;
}

class WebhookIncludeList extends _i1.IncludeList {
  WebhookIncludeList._({
    _i1.WhereExpressionBuilder<WebhookTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Webhook.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Webhook.t;
}

class WebhookRepository {
  const WebhookRepository._();

  /// Returns a list of [Webhook]s matching the given query parameters.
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
  Future<List<Webhook>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<WebhookTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WebhookTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WebhookTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Webhook>(
      where: where?.call(Webhook.t),
      orderBy: orderBy?.call(Webhook.t),
      orderByList: orderByList?.call(Webhook.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Webhook] matching the given query parameters.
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
  Future<Webhook?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<WebhookTable>? where,
    int? offset,
    _i1.OrderByBuilder<WebhookTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WebhookTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Webhook>(
      where: where?.call(Webhook.t),
      orderBy: orderBy?.call(Webhook.t),
      orderByList: orderByList?.call(Webhook.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Webhook] by its [id] or null if no such row exists.
  Future<Webhook?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Webhook>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Webhook]s in the list and returns the inserted rows.
  ///
  /// The returned [Webhook]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Webhook>> insert(
    _i1.DatabaseSession session,
    List<Webhook> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Webhook>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Webhook] and returns the inserted row.
  ///
  /// The returned [Webhook] will have its `id` field set.
  Future<Webhook> insertRow(
    _i1.DatabaseSession session,
    Webhook row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Webhook>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Webhook]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Webhook>> update(
    _i1.DatabaseSession session,
    List<Webhook> rows, {
    _i1.ColumnSelections<WebhookTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Webhook>(
      rows,
      columns: columns?.call(Webhook.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Webhook]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Webhook> updateRow(
    _i1.DatabaseSession session,
    Webhook row, {
    _i1.ColumnSelections<WebhookTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Webhook>(
      row,
      columns: columns?.call(Webhook.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Webhook] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Webhook?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<WebhookUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Webhook>(
      id,
      columnValues: columnValues(Webhook.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Webhook]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Webhook>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<WebhookUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<WebhookTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WebhookTable>? orderBy,
    _i1.OrderByListBuilder<WebhookTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Webhook>(
      columnValues: columnValues(Webhook.t.updateTable),
      where: where(Webhook.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Webhook.t),
      orderByList: orderByList?.call(Webhook.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Webhook]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Webhook>> delete(
    _i1.DatabaseSession session,
    List<Webhook> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Webhook>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Webhook].
  Future<Webhook> deleteRow(
    _i1.DatabaseSession session,
    Webhook row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Webhook>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Webhook>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<WebhookTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Webhook>(
      where: where(Webhook.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<WebhookTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Webhook>(
      where: where?.call(Webhook.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Webhook] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<WebhookTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Webhook>(
      where: where(Webhook.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
