import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/webhook_service.dart';

/// CRUD endpoints for inventory management.
class InventoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<InventoryLevel>> getInventoryLevels(Session session, UuidValue storeId) async {
    return await InventoryLevel.db.find(session, where: (t) => t.storeId.equals(storeId));
  }

  Future<InventoryLevel> saveInventoryLevel(Session session, InventoryLevel level) async {
    if (level.id != null) {
      final existing = await InventoryLevel.db.findById(session, level.id!);
      if (existing != null) return await InventoryLevel.db.updateRow(session, level);
    }
    return await InventoryLevel.db.insertRow(session, level);
  }

  Future<StockAdjustment> createAdjustment(Session session, StockAdjustment adjustment) async {
    final saved = await session.db.transaction((transaction) async {
      final saved = await StockAdjustment.db.insertRow(session, adjustment);
      final levels = await InventoryLevel.db.find(session, where: (t) => t.itemId.equals(adjustment.itemId) & t.storeId.equals(adjustment.storeId));
      if (levels.isNotEmpty) {
        final level = levels.first;
        final updated = level.copyWith(quantity: level.quantity + adjustment.quantityChange, updatedAt: DateTime.now().toUtc());
        await InventoryLevel.db.updateRow(session, updated);
      }
      return saved;
    });

    // Fire webhook
    unawaited(WebhookService.deliverForStore(
      session,
      adjustment.storeId,
      WebhookEvent.inventoryChanged,
      saved.toJson(),
    ));

    return saved;
  }

  Future<InventoryCount> createCount(Session session, InventoryCount count, List<InventoryCountItem> items) async {
    return await session.db.transaction((transaction) async {
      final saved = await InventoryCount.db.insertRow(session, count);
      for (final item in items) {
        await InventoryCountItem.db.insertRow(session, item);
      }
      return saved;
    });
  }

  Future<InventoryCount?> completeCount(Session session, int countId) async {
    final count = await InventoryCount.db.findById(session, countId);
    if (count == null) return null;
    final updated = count.copyWith(status: 'completed', completedAt: DateTime.now().toUtc());
    return await InventoryCount.db.updateRow(session, updated);
  }

  Future<List<PurchaseOrder>> listPurchaseOrders(Session session, UuidValue storeId) async {
    return await PurchaseOrder.db.find(session, where: (t) => t.storeId.equals(storeId), orderBy: (t) => t.createdAt, orderDescending: true);
  }

  Future<PurchaseOrder> savePurchaseOrder(Session session, PurchaseOrder po) async {
    if (po.id != null) {
      final existing = await PurchaseOrder.db.findById(session, po.id!);
      if (existing != null) return await PurchaseOrder.db.updateRow(session, po);
    }
    return await PurchaseOrder.db.insertRow(session, po);
  }

  Future<List<TransferOrder>> listTransferOrders(Session session, UuidValue storeId) async {
    return await TransferOrder.db.find(session, where: (t) => t.fromStoreId.equals(storeId) | t.toStoreId.equals(storeId), orderBy: (t) => t.createdAt, orderDescending: true);
  }
}
