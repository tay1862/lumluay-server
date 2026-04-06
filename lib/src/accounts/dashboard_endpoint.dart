import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Dashboard API — JSON endpoints for the admin web dashboard.
class DashboardEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Overview stats for a store: today's sales, receipt count, top items.
  Future<Map<String, dynamic>> overview(
    Session session,
    UuidValue storeId,
  ) async {
    final now = DateTime.now().toUtc();
    final todayStart = DateTime.utc(now.year, now.month, now.day);

    // Today's receipts
    final todayReceipts = await Receipt.db.find(
      session,
      where: (t) =>
          t.storeId.equals(storeId) &
          t.status.equals('completed') &
          (t.createdAt >= todayStart),
    );

    double todaySales = 0;
    double todayTax = 0;
    for (final r in todayReceipts) {
      todaySales += r.total;
      todayTax += r.taxTotal;
    }

    // This week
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

    // Active employees
    final employees = await Employee.db.find(
      session,
      where: (t) => t.storeId.equals(storeId) & t.active.equals(true),
    );

    // Customer count
    final customers = await Customer.db.count(
      session,
      where: (t) => t.storeId.equals(storeId),
    );

    // Low stock items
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

    // Item count
    final itemCount = await Item.db.count(
      session,
      where: (t) => t.storeId.equals(storeId) & t.active.equals(true),
    );

    return {
      'todaySales': todaySales,
      'todayTax': todayTax,
      'todayReceiptCount': todayReceipts.length,
      'weekSales': weekSales,
      'weekReceiptCount': weekReceipts.length,
      'avgTicket':
          todayReceipts.isEmpty ? 0.0 : todaySales / todayReceipts.length,
      'employeeCount': employees.length,
      'customerCount': customers,
      'lowStockCount': lowStockCount,
      'itemCount': itemCount,
    };
  }

  /// Daily sales for the past N days (for chart).
  Future<List<Map<String, dynamic>>> dailySales(
    Session session,
    UuidValue storeId,
    int days,
  ) async {
    final now = DateTime.now().toUtc();
    final start =
        DateTime.utc(now.year, now.month, now.day).subtract(Duration(days: days));

    final receipts = await Receipt.db.find(
      session,
      where: (t) =>
          t.storeId.equals(storeId) &
          t.status.equals('completed') &
          (t.createdAt >= start),
      orderBy: (t) => t.createdAt,
    );

    // Group by date
    final Map<String, double> dailyMap = {};
    for (var i = 0; i < days; i++) {
      final d = start.add(Duration(days: i));
      dailyMap['${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}'] =
          0;
    }

    for (final r in receipts) {
      final d = r.createdAt;
      final key =
          '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
      dailyMap[key] = (dailyMap[key] ?? 0) + r.total;
    }

    return dailyMap.entries
        .map((e) => {'date': e.key, 'total': e.value})
        .toList();
  }

  /// All accounts with subscription status (admin panel).
  Future<List<Map<String, dynamic>>> allAccounts(Session session) async {
    final accounts = await Account.db.find(session);
    final result = <Map<String, dynamic>>[];

    for (final acc in accounts) {
      result.add({
        'id': acc.id,
        'uuid': acc.uuid.toString(),
        'email': acc.email,
        'name': acc.name,
        'createdAt': acc.createdAt.toIso8601String(),
      });
    }

    // Also gather all subscriptions
    final allSubs = await Subscription.db.find(session);
    final allStores = await AccountStore.db.find(session);

    for (final entry in result) {
      final accId = entry['id'] as int?;
      if (accId == null) continue;
      // Get the account's UUID for matching with subscriptions and stores
      final accUuid = entry['uuid'] as String?;
      if (accUuid == null) continue;
      final matchSubs = allSubs.where((s) => s.accountId.toString() == accUuid).toList();
      final matchStores = allStores.where((s) => s.accountId.toString() == accUuid).toList();
      final sub = matchSubs.isNotEmpty ? matchSubs.last : null;
      entry['plan'] = sub?.plan ?? 'none';
      entry['subscriptionStatus'] = sub?.status ?? 'none';
      entry['expiresAt'] = sub?.expiresAt?.toIso8601String();
      entry['storeCount'] = matchStores.length;
    }

    return result;
  }

  /// Sales by payment method breakdown.
  /// Uses payment createdAt range as proxy for store filtering.
  Future<List<Map<String, dynamic>>> salesByPaymentMethod(
    Session session,
    UuidValue storeId,
    DateTime from,
    DateTime to,
  ) async {
    final payments = await Payment.db.find(
      session,
      where: (t) =>
          (t.createdAt >= from) &
          (t.createdAt <= to),
    );

    final Map<String, double> byMethod = {};
    for (final p in payments) {
      byMethod[p.method] = (byMethod[p.method] ?? 0) + p.amount;
    }

    return byMethod.entries
        .map((e) => {'method': e.key, 'total': e.value})
        .toList();
  }
}
