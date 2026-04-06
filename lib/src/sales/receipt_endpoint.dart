import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/webhook_service.dart';

/// CRUD endpoints for receipts, items, and payments.
class ReceiptEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Receipt>> listReceipts(Session session, UuidValue storeId, {DateTime? from, DateTime? to, String? status, int limit = 100, int offset = 0}) async {
    return await Receipt.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (from != null) w = w & (t.createdAt > from);
        if (to != null) w = w & (t.createdAt < to);
        if (status != null) w = w & t.status.equals(status);
        return w;
      },
      limit: limit,
      offset: offset,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<Receipt?> getReceipt(Session session, int id) async {
    return await Receipt.db.findById(session, id);
  }

  Future<List<ReceiptItem>> getReceiptItems(Session session, UuidValue receiptId) async {
    return await ReceiptItem.db.find(session, where: (t) => t.receiptId.equals(receiptId));
  }

  Future<List<Payment>> getReceiptPayments(Session session, UuidValue receiptId) async {
    return await Payment.db.find(session, where: (t) => t.receiptId.equals(receiptId));
  }

  Future<Receipt> createReceipt(Session session, Receipt receipt, List<ReceiptItem> items, List<Payment> payments) async {
    final saved = await session.db.transaction((transaction) async {
      final saved = await Receipt.db.insertRow(session, receipt);
      for (final item in items) {
        await ReceiptItem.db.insertRow(session, item);
      }
      for (final payment in payments) {
        await Payment.db.insertRow(session, payment);
      }
      return saved;
    });

    // Fire webhook
    unawaited(WebhookService.deliverForStore(
      session,
      saved.storeId,
      WebhookEvent.orderCreated,
      saved.toJson(),
    ));

    return saved;
  }

  Future<Receipt?> updateReceiptStatus(Session session, int receiptId, String status) async {
    final receipt = await Receipt.db.findById(session, receiptId);
    if (receipt == null) return null;
    final updated = receipt.copyWith(status: status, updatedAt: DateTime.now().toUtc());
    return await Receipt.db.updateRow(session, updated);
  }
}
