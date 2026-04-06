import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD endpoints for shifts and cash movements.
class ShiftEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Shift>> listShifts(Session session, UuidValue storeId, {DateTime? from, DateTime? to, int limit = 50, int offset = 0}) async {
    return await Shift.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (from != null) w = w & (t.openedAt > from);
        if (to != null) w = w & (t.openedAt < to);
        return w;
      },
      limit: limit,
      offset: offset,
      orderBy: (t) => t.openedAt,
      orderDescending: true,
    );
  }

  Future<Shift?> getShift(Session session, int id) async {
    return await Shift.db.findById(session, id);
  }

  Future<Shift> saveShift(Session session, Shift shift) async {
    if (shift.id != null) {
      final existing = await Shift.db.findById(session, shift.id!);
      if (existing != null) return await Shift.db.updateRow(session, shift);
    }
    return await Shift.db.insertRow(session, shift);
  }

  Future<List<CashMovement>> getCashMovements(Session session, UuidValue shiftId) async {
    return await CashMovement.db.find(session, where: (t) => t.shiftId.equals(shiftId), orderBy: (t) => t.createdAt);
  }

  Future<CashMovement> saveCashMovement(Session session, CashMovement movement) async {
    if (movement.id != null) {
      final existing = await CashMovement.db.findById(session, movement.id!);
      if (existing != null) return await CashMovement.db.updateRow(session, movement);
    }
    return await CashMovement.db.insertRow(session, movement);
  }
}
