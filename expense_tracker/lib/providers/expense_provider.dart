import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/expense.dart';
import '../models/budget.dart';

class ExpenseProvider extends ChangeNotifier {
  List<Expense> _expenses = [];
  Map<ExpenseCategory, Budget> _budgets = {};
  double _monthlyBudget = 50000;
  final _uuid = const Uuid();

  List<Expense> get expenses => List.unmodifiable(_expenses);
  Map<ExpenseCategory, Budget> get budgets => Map.unmodifiable(_budgets);
  double get monthlyBudget => _monthlyBudget;

  ExpenseProvider() {
    _load();
  }

  // ── Filtered helpers ──────────────────────────────────────────────────────

  List<Expense> get thisMonthExpenses {
    final now = DateTime.now();
    return _expenses
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  double get thisMonthTotal =>
      thisMonthExpenses.fold(0, (sum, e) => sum + e.amount);

  double get remainingBudget => _monthlyBudget - thisMonthTotal;

  Map<ExpenseCategory, double> get categoryTotals {
    final map = <ExpenseCategory, double>{};
    for (final e in thisMonthExpenses) {
      map[e.category] = (map[e.category] ?? 0) + e.amount;
    }
    return map;
  }

  List<Expense> expensesForMonth(int year, int month) => _expenses
      .where((e) => e.date.year == year && e.date.month == month)
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));

  List<MapEntry<String, double>> get last6MonthsData {
    final now = DateTime.now();
    return List.generate(6, (i) {
      final month = DateTime(now.year, now.month - 5 + i);
      final total = expensesForMonth(month.year, month.month)
          .fold(0.0, (sum, e) => sum + e.amount);
      final label = _monthLabel(month.month);
      return MapEntry(label, total);
    });
  }

  String _monthLabel(int month) {
    const labels = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return labels[month - 1];
  }

  // ── CRUD ──────────────────────────────────────────────────────────────────

  void addExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
    String? note,
  }) {
    _expenses.add(Expense(
      id: _uuid.v4(),
      title: title,
      amount: amount,
      category: category,
      date: date,
      note: note,
    ));
    _save();
    notifyListeners();
  }

  void updateExpense(Expense updated) {
    final idx = _expenses.indexWhere((e) => e.id == updated.id);
    if (idx != -1) {
      _expenses[idx] = updated;
      _save();
      notifyListeners();
    }
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    _save();
    notifyListeners();
  }

  void setMonthlyBudget(double amount) {
    _monthlyBudget = amount;
    _save();
    notifyListeners();
  }

  void setCategoryBudget(ExpenseCategory category, double limit) {
    _budgets[category] = Budget(category: category, limit: limit);
    _save();
    notifyListeners();
  }

  double categorySpent(ExpenseCategory category) =>
      thisMonthExpenses
          .where((e) => e.category == category)
          .fold(0.0, (sum, e) => sum + e.amount);

  // ── Persistence ───────────────────────────────────────────────────────────

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('expenses', jsonEncode(_expenses.map((e) => e.toMap()).toList()));
    prefs.setDouble('monthly_budget', _monthlyBudget);
    prefs.setString('budgets', jsonEncode(
      _budgets.values.map((b) => b.toMap()).toList(),
    ));
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final expStr = prefs.getString('expenses');
    if (expStr != null) {
      final list = jsonDecode(expStr) as List;
      _expenses = list.map((m) => Expense.fromMap(m)).toList();
    }
    _monthlyBudget = prefs.getDouble('monthly_budget') ?? 50000;
    final budStr = prefs.getString('budgets');
    if (budStr != null) {
      final list = jsonDecode(budStr) as List;
      for (final m in list) {
        final b = Budget.fromMap(m);
        _budgets[b.category] = b;
      }
    }
    notifyListeners();
  }
}
