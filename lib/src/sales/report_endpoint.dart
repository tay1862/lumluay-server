import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Server-side report aggregation endpoints.
class ReportEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Receipt>> salesInRange(Session session, UuidValue storeId, DateTime from, DateTime to) async {
    return await Receipt.db.find(
      session,
      where: (t) => t.storeId.equals(storeId) & (t.createdAt > from) & (t.createdAt < to) & t.status.equals('completed'),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<List<Item>> topSellingItems(Session session, UuidValue storeId, {int limit = 20}) async {
    // Use raw SQL to join receipt_items and aggregate by quantity sold
    final rows = await session.db.unsafeQuery(
      '''
      SELECT i."id" FROM items i
      INNER JOIN receipt_items ri ON ri."itemId" = i."uuid"
      INNER JOIN receipts r ON r."uuid" = ri."receiptId"
      WHERE i."storeId" = \$1
        AND i."active" = true
        AND r."status" = 'completed'
      GROUP BY i."id"
      ORDER BY COALESCE(SUM(ri."quantity"), 0) DESC
      LIMIT \$2
      ''',
      parameters: QueryParameters.positional([storeId.toString(), limit]),
    );
    if (rows.isEmpty) return [];
    final ids = rows.map((r) => r[0] as int).toSet();
    return await Item.db.find(
      session,
      where: (t) => t.id.inSet(ids),
    );
  }

  Future<List<Expense>> expensesInRange(Session session, UuidValue storeId, DateTime from, DateTime to) async {
    return await Expense.db.find(
      session,
      where: (t) => t.storeId.equals(storeId) & (t.date > from) & (t.date < to),
      orderBy: (t) => t.date,
      orderDescending: true,
    );
  }

  Future<List<InventoryLevel>> lowStockItems(Session session, UuidValue storeId) async {
    return await InventoryLevel.db.find(
      session,
      where: (t) => t.storeId.equals(storeId),
    );
  }
}
