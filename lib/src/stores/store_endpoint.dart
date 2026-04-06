import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD endpoints for store management.
class StoreEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Store>> listStores(Session session, UuidValue accountId) async {
    final links = await AccountStore.db.find(session, where: (t) => t.accountId.equals(accountId));
    if (links.isEmpty) return [];
    final stores = <Store>[];
    for (final link in links) {
      final found = await Store.db.find(session, where: (t) => t.uuid.equals(link.storeId));
      stores.addAll(found);
    }
    return stores;
  }

  Future<Store?> getStore(Session session, int id) async {
    return await Store.db.findById(session, id);
  }

  Future<Store> saveStore(Session session, Store store) async {
    if (store.id != null) {
      final existing = await Store.db.findById(session, store.id!);
      if (existing != null) return await Store.db.updateRow(session, store);
    }
    return await Store.db.insertRow(session, store);
  }

  Future<bool> deleteStore(Session session, int id) async {
    final rows = await Store.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<List<Setting>> getSettings(Session session, UuidValue storeId) async {
    return await Setting.db.find(session, where: (t) => t.storeId.equals(storeId));
  }

  Future<Setting> saveSetting(Session session, Setting setting) async {
    final existing = await Setting.db.find(session, where: (t) => t.storeId.equals(setting.storeId) & t.key.equals(setting.key));
    if (existing.isNotEmpty) {
      final updated = existing.first.copyWith(value: setting.value, updatedAt: DateTime.now().toUtc());
      return await Setting.db.updateRow(session, updated);
    }
    return await Setting.db.insertRow(session, setting);
  }
}
