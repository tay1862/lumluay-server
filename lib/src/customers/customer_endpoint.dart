import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD endpoints for customers and loyalty.
class CustomerEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Customer>> listCustomers(Session session, UuidValue storeId, {String? search, int limit = 100, int offset = 0}) async {
    return await Customer.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (search != null && search.isNotEmpty) {
          final escaped = _escapeLike(search);
          w = w & (t.name.ilike('%$escaped%') | t.phone.ilike('%$escaped%') | t.email.ilike('%$escaped%'));
        }
        return w;
      },
      limit: limit,
      offset: offset,
      orderBy: (t) => t.name,
    );
  }

  Future<Customer?> getCustomer(Session session, int id) async {
    return await Customer.db.findById(session, id);
  }

  Future<Customer> saveCustomer(Session session, Customer customer) async {
    if (customer.id != null) {
      final existing = await Customer.db.findById(session, customer.id!);
      if (existing != null) return await Customer.db.updateRow(session, customer);
    }
    return await Customer.db.insertRow(session, customer);
  }

  Future<bool> deleteCustomer(Session session, int id) async {
    final rows = await Customer.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<LoyaltySetting?> getLoyaltySettings(Session session, UuidValue storeId) async {
    final results = await LoyaltySetting.db.find(session, where: (t) => t.storeId.equals(storeId));
    return results.isEmpty ? null : results.first;
  }

  Future<LoyaltySetting> saveLoyaltySettings(Session session, LoyaltySetting settings) async {
    if (settings.id != null) {
      final existing = await LoyaltySetting.db.findById(session, settings.id!);
      if (existing != null) return await LoyaltySetting.db.updateRow(session, settings);
    }
    return await LoyaltySetting.db.insertRow(session, settings);
  }

  Future<List<LoyaltyTransaction>> getLoyaltyHistory(Session session, UuidValue customerId) async {
    return await LoyaltyTransaction.db.find(session, where: (t) => t.customerId.equals(customerId), orderBy: (t) => t.createdAt, orderDescending: true);
  }

  Future<LoyaltyTransaction> addLoyaltyTransaction(Session session, LoyaltyTransaction transaction) async {
    return await LoyaltyTransaction.db.insertRow(session, transaction);
  }

  static String _escapeLike(String input) =>
      input.replaceAll('\\', '\\\\').replaceAll('%', '\\%').replaceAll('_', '\\_');
}
