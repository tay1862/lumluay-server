import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// CRUD endpoints for expenses.
class ExpenseEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Expense>> listExpenses(Session session, UuidValue storeId, {DateTime? from, DateTime? to, int limit = 100, int offset = 0}) async {
    return await Expense.db.find(
      session,
      where: (t) {
        var w = t.storeId.equals(storeId);
        if (from != null) w = w & (t.date > from);
        if (to != null) w = w & (t.date < to);
        return w;
      },
      limit: limit,
      offset: offset,
      orderBy: (t) => t.date,
      orderDescending: true,
    );
  }

  Future<Expense> saveExpense(Session session, Expense expense) async {
    if (expense.id != null) {
      final existing = await Expense.db.findById(session, expense.id!);
      if (existing != null) return await Expense.db.updateRow(session, expense);
    }
    return await Expense.db.insertRow(session, expense);
  }

  Future<bool> deleteExpense(Session session, int id) async {
    final rows = await Expense.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }

  Future<List<ExpenseCategory>> listCategories(Session session, UuidValue storeId) async {
    return await ExpenseCategory.db.find(session, where: (t) => t.storeId.equals(storeId), orderBy: (t) => t.name);
  }

  Future<ExpenseCategory> saveCategory(Session session, ExpenseCategory category) async {
    if (category.id != null) {
      final existing = await ExpenseCategory.db.findById(session, category.id!);
      if (existing != null) return await ExpenseCategory.db.updateRow(session, category);
    }
    return await ExpenseCategory.db.insertRow(session, category);
  }

  Future<bool> deleteCategory(Session session, int id) async {
    final rows = await ExpenseCategory.db.deleteWhere(session, where: (t) => t.id.equals(id));
    return rows.isNotEmpty;
  }
}
