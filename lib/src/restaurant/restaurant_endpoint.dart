import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD endpoints for restaurant features.
class RestaurantEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<RestaurantTable>> listTables(Session session, UuidValue storeId) async {
    return await RestaurantTable.db.find(session, where: (t) => t.storeId.equals(storeId), orderBy: (t) => t.name);
  }

  Future<RestaurantTable> saveTable(Session session, RestaurantTable table) async {
    if (table.id != null) {
      final existing = await RestaurantTable.db.findById(session, table.id!);
      if (existing != null) return await RestaurantTable.db.updateRow(session, table);
    }
    return await RestaurantTable.db.insertRow(session, table);
  }

  Future<bool> deleteTable(Session session, int id) async {
    final rows = await RestaurantTable.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<List<OpenTicket>> listOpenTickets(Session session, UuidValue storeId, {String? status}) async {
    return await OpenTicket.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (status != null) w = w & t.status.equals(status);
        return w;
      },
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<OpenTicket> saveOpenTicket(Session session, OpenTicket ticket) async {
    if (ticket.id != null) {
      final existing = await OpenTicket.db.findById(session, ticket.id!);
      if (existing != null) return await OpenTicket.db.updateRow(session, ticket);
    }
    return await OpenTicket.db.insertRow(session, ticket);
  }

  Future<List<OpenTicketItem>> getTicketItems(Session session, UuidValue ticketId) async {
    return await OpenTicketItem.db.find(session, where: (t) => t.ticketId.equals(ticketId));
  }

  Future<OpenTicketItem> saveTicketItem(Session session, OpenTicketItem item) async {
    if (item.id != null) {
      final existing = await OpenTicketItem.db.findById(session, item.id!);
      if (existing != null) return await OpenTicketItem.db.updateRow(session, item);
    }
    return await OpenTicketItem.db.insertRow(session, item);
  }

  Future<List<KdsRouting>> getKdsRouting(Session session, UuidValue storeId) async {
    return await KdsRouting.db.find(session, where: (t) => t.storeId.equals(storeId));
  }

  Future<KdsRouting> saveKdsRouting(Session session, KdsRouting routing) async {
    if (routing.id != null) {
      final existing = await KdsRouting.db.findById(session, routing.id!);
      if (existing != null) return await KdsRouting.db.updateRow(session, routing);
    }
    return await KdsRouting.db.insertRow(session, routing);
  }
}
