import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/webhook_service.dart';

/// CRUD endpoints for items, categories, variants, modifiers.
class ItemEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Item>> listItems(
    Session session,
    UuidValue storeId, {
    UuidValue? categoryId,
    bool? activeOnly,
    int limit = 100,
    int offset = 0,
  }) async {
    return await Item.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (activeOnly == true) w = w & t.active.equals(true);
        if (categoryId != null) w = w & t.categoryId.equals(categoryId);
        return w;
      },
      limit: limit,
      offset: offset,
      orderBy: (t) => t.name,
    );
  }

  Future<Item?> getItem(Session session, int id) async {
    return await Item.db.findById(session, id);
  }

  Future<Item> saveItem(Session session, Item item) async {
    Item saved;
    if (item.id != null) {
      final existing = await Item.db.findById(session, item.id!);
      if (existing != null) {
        saved = await Item.db.updateRow(session, item);
      } else {
        saved = await Item.db.insertRow(session, item);
      }
    } else {
      saved = await Item.db.insertRow(session, item);
    }

    // Fire webhook
    unawaited(WebhookService.deliverForStore(
      session,
      saved.storeId,
      WebhookEvent.itemUpdated,
      saved.toJson(),
    ));

    return saved;
  }

  Future<bool> deleteItem(Session session, int id) async {
    final rows = await Item.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<int> bulkSaveItems(Session session, List<Item> items) async {
    int count = 0;
    for (final item in items) {
      await saveItem(session, item);
      count++;
    }
    return count;
  }

  Future<List<Category>> listCategories(Session session, UuidValue storeId) async {
    return await Category.db.find(session, where: (t) => t.storeId.equals(storeId), orderBy: (t) => t.sortOrder);
  }

  Future<Category> saveCategory(Session session, Category category) async {
    if (category.id != null) {
      final existing = await Category.db.findById(session, category.id!);
      if (existing != null) return await Category.db.updateRow(session, category);
    }
    return await Category.db.insertRow(session, category);
  }

  Future<bool> deleteCategory(Session session, int id) async {
    final rows = await Category.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<List<Variant>> listVariants(Session session, UuidValue itemId) async {
    return await Variant.db.find(session, where: (t) => t.itemId.equals(itemId));
  }

  Future<Variant> saveVariant(Session session, Variant variant) async {
    if (variant.id != null) {
      final existing = await Variant.db.findById(session, variant.id!);
      if (existing != null) return await Variant.db.updateRow(session, variant);
    }
    return await Variant.db.insertRow(session, variant);
  }

  Future<List<VariantGroup>> listVariantGroups(Session session, UuidValue itemId) async {
    return await VariantGroup.db.find(session, where: (t) => t.itemId.equals(itemId), orderBy: (t) => t.sortOrder);
  }

  Future<VariantGroup> saveVariantGroup(Session session, VariantGroup group) async {
    if (group.id != null) {
      final existing = await VariantGroup.db.findById(session, group.id!);
      if (existing != null) return await VariantGroup.db.updateRow(session, group);
    }
    return await VariantGroup.db.insertRow(session, group);
  }

  Future<List<ModifierGroup>> listModifierGroups(Session session, UuidValue storeId) async {
    return await ModifierGroup.db.find(session, where: (t) => t.storeId.equals(storeId));
  }

  Future<ModifierGroup> saveModifierGroup(Session session, ModifierGroup group) async {
    if (group.id != null) {
      final existing = await ModifierGroup.db.findById(session, group.id!);
      if (existing != null) return await ModifierGroup.db.updateRow(session, group);
    }
    return await ModifierGroup.db.insertRow(session, group);
  }

  Future<List<Modifier>> listModifiers(Session session, UuidValue groupId) async {
    return await Modifier.db.find(session, where: (t) => t.modifierGroupId.equals(groupId));
  }

  Future<Modifier> saveModifier(Session session, Modifier modifier) async {
    if (modifier.id != null) {
      final existing = await Modifier.db.findById(session, modifier.id!);
      if (existing != null) return await Modifier.db.updateRow(session, modifier);
    }
    return await Modifier.db.insertRow(session, modifier);
  }

  Future<List<Item>> searchItems(Session session, UuidValue storeId, String query) async {
    final escaped = _escapeLike(query);
    return await Item.db.find(
      session,
      where: (t) => t.storeId.equals(storeId) & (t.name.ilike('%$escaped%') | t.barcode.ilike('%$escaped%') | t.sku.ilike('%$escaped%')),
      limit: 50,
    );
  }

  static String _escapeLike(String input) =>
      input.replaceAll('\\', '\\\\').replaceAll('%', '\\%').replaceAll('_', '\\_');
}
