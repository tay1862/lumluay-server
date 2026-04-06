import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Audit log endpoints.
class AuditEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<AuditLog>> listAuditLogs(Session session, UuidValue storeId, {DateTime? from, DateTime? to, String? action, String? entityType, int limit = 100, int offset = 0}) async {
    return await AuditLog.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (from != null) w = w & (t.createdAt > from);
        if (to != null) w = w & (t.createdAt < to);
        if (action != null) w = w & t.action.equals(action);
        if (entityType != null) w = w & t.entityType.equals(entityType);
        return w;
      },
      limit: limit,
      offset: offset,
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
  }

  Future<AuditLog> saveAuditLog(Session session, AuditLog log) async {
    return await AuditLog.db.insertRow(session, log);
  }

  Future<int> bulkSaveAuditLogs(Session session, List<AuditLog> logs) async {
    int count = 0;
    for (final log in logs) {
      await AuditLog.db.insertRow(session, log);
      count++;
    }
    return count;
  }
}
