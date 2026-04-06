import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Handles offline-first sync between client devices and the server.
class SyncEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Allowed tables for sync operations (whitelist).
  static const _allowedTables = {
    'items', 'categories', 'variants', 'variant_groups',
    'modifier_groups', 'modifiers', 'customers', 'employees',
    'employee_roles', 'receipts', 'shifts', 'inventory_levels',
    'tax_rates', 'expense_categories', 'expenses', 'settings',
    'restaurant_tables', 'open_tickets', 'suppliers',
    'receipt_items', 'payments', 'cash_movements',
    'stock_adjustments', 'purchase_orders', 'purchase_order_items',
    'transfer_orders', 'transfer_order_items', 'inventory_counts',
    'inventory_count_items', 'item_modifier_groups', 'item_tax_rates',
    'time_entries', 'audit_logs', 'loyalty_settings',
  };

  /// Push local changes from client to server.
  Future<SyncResponse> push(Session session, SyncRequest request) async {
    for (final record in request.records) {
      try {
        await _processRecord(session, record);
      } catch (e) {
        session.log('Sync push error for ${record.entityTable}/${record.rowId}: $e', level: LogLevel.error);
      }
    }
    return SyncResponse(records: [], serverTimestamp: DateTime.now().toUtc());
  }

  /// Pull server changes since a given timestamp.
  Future<SyncResponse> pull(Session session, String storeId, DateTime since) async {
    final records = <SyncRecord>[];
    final now = DateTime.now().toUtc();

    final tables = [
      'items', 'categories', 'variants', 'variant_groups',
      'modifier_groups', 'modifiers', 'customers', 'employees',
      'employee_roles', 'receipts', 'shifts', 'inventory_levels',
      'tax_rates', 'expense_categories', 'expenses', 'settings',
      'restaurant_tables', 'open_tickets', 'suppliers',
    ];

    final sanitizedStoreId = _sanitizeUuid(storeId);

    for (final table in tables) {
      try {
        final rows = await _getChangedRows(session, table, sanitizedStoreId, since);
        records.addAll(rows);
      } catch (e) {
        session.log('Sync pull error for $table: $e', level: LogLevel.error);
      }
    }

    return SyncResponse(records: records, serverTimestamp: now);
  }

  Future<void> _processRecord(Session session, SyncRecord record) async {
    final table = _validateTable(record.entityTable);
    final id = _sanitizeUuid(record.rowId);

    // Parse and re-encode JSON to prevent injection
    final Map<String, dynamic> parsed;
    try {
      parsed = jsonDecode(record.payload) as Map<String, dynamic>;
    } catch (_) {
      throw ArgumentError('Invalid JSON payload');
    }

    switch (record.action) {
      case 'create':
      case 'update':
        // Use parameterized query with jsonb
        await session.db.unsafeExecute(
          'INSERT INTO "$table" '
          'SELECT * FROM json_populate_record(null::"$table", \$1::json) '
          'ON CONFLICT (id) DO UPDATE SET updated_at = now()',
          parameters: QueryParameters.positional([jsonEncode(parsed)]),
        );
        break;
      case 'delete':
        await session.db.unsafeExecute(
          'DELETE FROM "$table" WHERE id = \$1',
          parameters: QueryParameters.positional([id]),
        );
        break;
      default:
        throw ArgumentError('Invalid action: ${record.action}. Must be create, update, or delete.');
    }
  }

  Future<List<SyncRecord>> _getChangedRows(Session session, String table, String storeId, DateTime since) async {
    final sanitizedTable = _validateTable(table);
    final hasStoreId = !['item_modifier_groups', 'item_tax_rates', 'payments', 'receipt_items', 'cash_movements'].contains(table);
    final hasUpdatedAt = ['items', 'categories', 'stores', 'variants', 'variant_groups', 'modifier_groups', 'modifiers', 'customers', 'employees', 'employee_roles', 'receipts', 'shifts', 'suppliers', 'tax_rates', 'expense_categories', 'expenses', 'restaurant_tables', 'open_tickets', 'settings'].contains(table);

    final conditions = <String>[];
    final params = <dynamic>[];
    var paramIdx = 1;

    if (hasStoreId) {
      conditions.add('store_id = \$${paramIdx++}');
      params.add(storeId);
    }

    final timeCol = hasUpdatedAt ? 'updated_at' : 'created_at';
    conditions.add('$timeCol > \$${paramIdx++}');
    params.add(since.toIso8601String());

    final query = 'SELECT row_to_json(t) as data, t.id FROM "$sanitizedTable" t WHERE ${conditions.join(" AND ")} LIMIT 1000';
    final result = await session.db.unsafeQuery(
      query,
      parameters: QueryParameters.positional(params),
    );

    return result.map((row) => SyncRecord(
      entityTable: table,
      rowId: row[1].toString(),
      action: 'update',
      payload: row[0].toString(),
      timestamp: DateTime.now().toUtc(),
    )).toList();
  }

  String _validateTable(String table) {
    if (!_allowedTables.contains(table)) {
      throw ArgumentError('Invalid table name: $table');
    }
    return table;
  }

  String _sanitizeUuid(String id) {
    // Accept UUIDs and integer IDs only
    if (RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$', caseSensitive: false).hasMatch(id)) return id;
    if (RegExp(r'^\d+$').hasMatch(id)) return id;
    throw ArgumentError('Invalid ID: $id');
  }
}
