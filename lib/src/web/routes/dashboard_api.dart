import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// JSON API route for dashboard data.
/// Mounted at /dashboard/api/* — returns JSON responses via GET.
/// Protected by HTTP Basic Authentication (same credentials as dashboard).
class DashboardApiRoute extends Route {
  static const _adminUser = 'admin';
  static String get _adminPassword {
    final pw = Platform.environment['DASHBOARD_PASSWORD'];
    if (pw == null || pw.isEmpty) {
      throw StateError('DASHBOARD_PASSWORD environment variable is required');
    }
    return pw;
  }

  DashboardApiRoute() : super(methods: {Method.get});

  @override
  FutureOr<Result> handleCall(Session session, Request request) async {
    // Check Basic Auth
    final authHeader = request.headers['authorization'];
    if (authHeader == null || authHeader.isEmpty || !authHeader.first.startsWith('Basic ')) {
      return _unauthorized();
    }

    try {
      final decoded = utf8.decode(base64Decode(authHeader.first.substring(6)));
      final parts = decoded.split(':');
      if (parts.length != 2 || parts[0] != _adminUser || parts[1] != _adminPassword) {
        return _unauthorized();
      }
    } catch (_) {
      return _unauthorized();
    }

    final path = request.url.path;

    try {
      Object? result;

      if (path.endsWith('/overview')) {
        result = await _overview(session, request);
      } else if (path.endsWith('/daily-sales')) {
        result = await _dailySales(session, request);
      } else if (path.endsWith('/accounts')) {
        result = await _allAccounts(session);
      } else if (path.endsWith('/low-stock')) {
        result = await _lowStock(session, request);
      } else if (path.endsWith('/employees')) {
        result = await _employees(session, request);
      } else if (path.endsWith('/stores')) {
        result = await _stores(session);
      } else {
        return Response.notFound();
      }

      final json = jsonEncode(result);
      return Response.ok(body: Body.fromString(json, mimeType: MimeType.json));
    } catch (e, st) {
      session.log('Dashboard API error: $e\n$st', level: LogLevel.error);
      return Response(
        500,
        body: Body.fromString('{"error":"internal server error"}',
            mimeType: MimeType.json),
      );
    }
  }

  Future<Map<String, dynamic>> _overview(
      Session session, Request request) async {
    final storeId = _getStoreId(request);
    if (storeId == null) return {'error': 'storeId required'};

    final now = DateTime.now().toUtc();
    final todayStart = DateTime.utc(now.year, now.month, now.day);

    final todayReceipts = await Receipt.db.find(
      session,
      where: (t) =>
          t.storeId.equals(storeId) &
          t.status.equals('completed') &
          (t.createdAt >= todayStart),
    );

    double todaySales = 0;
    for (final r in todayReceipts) {
      todaySales += r.total;
    }

    final weekStart = todayStart.subtract(Duration(days: now.weekday - 1));
    final weekReceipts = await Receipt.db.find(
      session,
      where: (t) =>
          t.storeId.equals(storeId) &
          t.status.equals('completed') &
          (t.createdAt >= weekStart),
    );

    double weekSales = 0;
    for (final r in weekReceipts) {
      weekSales += r.total;
    }

    final employeeCount = await Employee.db.count(
      session,
      where: (t) => t.storeId.equals(storeId) & t.active.equals(true),
    );

    final customerCount = await Customer.db.count(
      session,
      where: (t) => t.storeId.equals(storeId),
    );

    final itemCount = await Item.db.count(
      session,
      where: (t) => t.storeId.equals(storeId) & t.active.equals(true),
    );

    final inventory = await InventoryLevel.db.find(
      session,
      where: (t) => t.storeId.equals(storeId),
    );
    int lowStockCount = 0;
    for (final inv in inventory) {
      if (inv.lowStockThreshold != null &&
          inv.quantity < inv.lowStockThreshold!) {
        lowStockCount++;
      }
    }

    return {
      'todaySales': todaySales,
      'todayReceiptCount': todayReceipts.length,
      'weekSales': weekSales,
      'weekReceiptCount': weekReceipts.length,
      'avgTicket':
          todayReceipts.isEmpty ? 0.0 : todaySales / todayReceipts.length,
      'employeeCount': employeeCount,
      'customerCount': customerCount,
      'lowStockCount': lowStockCount,
      'itemCount': itemCount,
    };
  }

  Future<List<Map<String, dynamic>>> _dailySales(
      Session session, Request request) async {
    final storeId = _getStoreId(request);
    if (storeId == null) return [];

    final days =
        int.tryParse(request.url.queryParameters['days'] ?? '30') ?? 30;
    final now = DateTime.now().toUtc();
    final start = DateTime.utc(now.year, now.month, now.day)
        .subtract(Duration(days: days));

    final receipts = await Receipt.db.find(
      session,
      where: (t) =>
          t.storeId.equals(storeId) &
          t.status.equals('completed') &
          (t.createdAt >= start),
      orderBy: (t) => t.createdAt,
    );

    final Map<String, double> dailyMap = {};
    for (var i = 0; i < days; i++) {
      final d = start.add(Duration(days: i));
      dailyMap[_dateKey(d)] = 0;
    }

    for (final r in receipts) {
      final key = _dateKey(r.createdAt);
      dailyMap[key] = (dailyMap[key] ?? 0) + r.total;
    }

    return dailyMap.entries
        .map((e) => {'date': e.key, 'total': e.value})
        .toList();
  }

  Future<List<Map<String, dynamic>>> _allAccounts(Session session) async {
    final accounts = await Account.db.find(session);
    final allSubs = await Subscription.db.find(session);
    final allStores = await AccountStore.db.find(session);

    return accounts.map((acc) {
      final accId = acc.id;
      // Match subscriptions by accountId for this specific account
      final matchSubs = allSubs.where((s) => s.accountId.toString() == accId.toString()).toList();
      final matchStores = allStores.where((s) => s.accountId.toString() == accId.toString()).toList();
      final sub = matchSubs.isNotEmpty ? matchSubs.last : null;
      return {
        'id': acc.id,
        'email': acc.email,
        'name': acc.name,
        'createdAt': acc.createdAt.toIso8601String(),
        'plan': sub?.plan ?? 'none',
        'subscriptionStatus': sub?.status ?? 'none',
        'expiresAt': sub?.expiresAt?.toIso8601String(),
        'storeCount': matchStores.length,
      };
    }).toList();
  }

  Future<List<Map<String, dynamic>>> _lowStock(
      Session session, Request request) async {
    final storeId = _getStoreId(request);
    if (storeId == null) return [];

    final inventory = await InventoryLevel.db.find(
      session,
      where: (t) => t.storeId.equals(storeId),
    );

    return inventory
        .where((inv) =>
            inv.lowStockThreshold != null &&
            inv.quantity < inv.lowStockThreshold!)
        .map((inv) => {
              'itemId': inv.itemId.toString(),
              'quantity': inv.quantity,
              'threshold': inv.lowStockThreshold,
            })
        .toList();
  }

  Future<List<Map<String, dynamic>>> _employees(
      Session session, Request request) async {
    final storeId = _getStoreId(request);
    if (storeId == null) return [];

    final employees = await Employee.db.find(
      session,
      where: (t) => t.storeId.equals(storeId),
    );

    return employees
        .map((e) => {
              'id': e.id,
              'name': e.name,
              'active': e.active,
              'roleId': e.roleId.toString(),
            })
        .toList();
  }

  Future<List<Map<String, dynamic>>> _stores(Session session) async {
    final stores = await Store.db.find(session);
    return stores
        .map((s) => {
              'id': s.id.toString(),
              'name': s.name,
            })
        .toList();
  }

  UuidValue? _getStoreId(Request request) {
    final s = request.url.queryParameters['storeId'];
    if (s == null) return null;
    try {
      return UuidValue.fromString(s);
    } catch (_) {
      return null;
    }
  }

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Result _unauthorized() {
    return Response(
      401,
      body: Body.fromString('{"error":"unauthorized"}', mimeType: MimeType.json),
    );
  }
}
