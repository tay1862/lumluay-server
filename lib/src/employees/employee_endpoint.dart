import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD endpoints for employees and roles.
class EmployeeEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Employee>> listEmployees(Session session, UuidValue storeId, {bool? activeOnly}) async {
    return await Employee.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (activeOnly == true) w = w & t.active.equals(true);
        return w;
      },
      orderBy: (t) => t.name,
    );
  }

  Future<Employee?> getEmployee(Session session, int id) async {
    return await Employee.db.findById(session, id);
  }

  Future<Employee> saveEmployee(Session session, Employee employee) async {
    if (employee.id != null) {
      final existing = await Employee.db.findById(session, employee.id!);
      if (existing != null) return await Employee.db.updateRow(session, employee);
    }
    return await Employee.db.insertRow(session, employee);
  }

  Future<Employee?> deactivateEmployee(Session session, int id) async {
    final employee = await Employee.db.findById(session, id);
    if (employee == null) return null;
    final updated = employee.copyWith(active: false, updatedAt: DateTime.now().toUtc());
    return await Employee.db.updateRow(session, updated);
  }

  Future<List<EmployeeRole>> listRoles(Session session, UuidValue storeId) async {
    return await EmployeeRole.db.find(session, where: (t) => t.storeId.equals(storeId), orderBy: (t) => t.name);
  }

  Future<EmployeeRole> saveRole(Session session, EmployeeRole role) async {
    if (role.id != null) {
      final existing = await EmployeeRole.db.findById(session, role.id!);
      if (existing != null) return await EmployeeRole.db.updateRow(session, role);
    }
    return await EmployeeRole.db.insertRow(session, role);
  }

  Future<bool> deleteRole(Session session, int id) async {
    final rows = await EmployeeRole.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<List<TimeEntry>> getTimeEntries(Session session, UuidValue employeeId, {DateTime? from, DateTime? to}) async {
    return await TimeEntry.db.find(
      session,
      where: (t) {
        var w = t.employeeId.equals(employeeId);
        if (from != null) w = w & (t.clockIn > from);
        if (to != null) w = w & (t.clockIn < to);
        return w;
      },
      orderBy: (t) => t.clockIn,
      orderDescending: true,
    );
  }

  Future<TimeEntry> saveTimeEntry(Session session, TimeEntry entry) async {
    if (entry.id != null) {
      final existing = await TimeEntry.db.findById(session, entry.id!);
      if (existing != null) return await TimeEntry.db.updateRow(session, entry);
    }
    return await TimeEntry.db.insertRow(session, entry);
  }
}
