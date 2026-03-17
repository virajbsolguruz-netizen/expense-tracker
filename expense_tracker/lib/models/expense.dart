import 'dart:convert';

enum ExpenseCategory {
  food,
  transport,
  shopping,
  entertainment,
  health,
  bills,
  education,
  other,
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get label {
    switch (this) {
      case ExpenseCategory.food: return 'Food & Dining';
      case ExpenseCategory.transport: return 'Transport';
      case ExpenseCategory.shopping: return 'Shopping';
      case ExpenseCategory.entertainment: return 'Entertainment';
      case ExpenseCategory.health: return 'Health';
      case ExpenseCategory.bills: return 'Bills & Utilities';
      case ExpenseCategory.education: return 'Education';
      case ExpenseCategory.other: return 'Other';
    }
  }

  String get emoji {
    switch (this) {
      case ExpenseCategory.food: return '🍔';
      case ExpenseCategory.transport: return '🚗';
      case ExpenseCategory.shopping: return '🛍️';
      case ExpenseCategory.entertainment: return '🎬';
      case ExpenseCategory.health: return '💊';
      case ExpenseCategory.bills: return '⚡';
      case ExpenseCategory.education: return '📚';
      case ExpenseCategory.other: return '📦';
    }
  }

  int get colorValue {
    switch (this) {
      case ExpenseCategory.food: return 0xFFFF6B6B;
      case ExpenseCategory.transport: return 0xFF4ECDC4;
      case ExpenseCategory.shopping: return 0xFFFFE66D;
      case ExpenseCategory.entertainment: return 0xFFA29BFE;
      case ExpenseCategory.health: return 0xFF55EFC4;
      case ExpenseCategory.bills: return 0xFF74B9FF;
      case ExpenseCategory.education: return 0xFFFD79A8;
      case ExpenseCategory.other: return 0xFFB2BEC3;
    }
  }
}

class Expense {
  final String id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
  final String? note;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.note,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'amount': amount,
    'category': category.index,
    'date': date.toIso8601String(),
    'note': note,
  };

  factory Expense.fromMap(Map<String, dynamic> map) => Expense(
    id: map['id'],
    title: map['title'],
    amount: map['amount'].toDouble(),
    category: ExpenseCategory.values[map['category']],
    date: DateTime.parse(map['date']),
    note: map['note'],
  );

  String toJson() => jsonEncode(toMap());
  factory Expense.fromJson(String source) => Expense.fromMap(jsonDecode(source));

  Expense copyWith({
    String? title,
    double? amount,
    ExpenseCategory? category,
    DateTime? date,
    String? note,
  }) => Expense(
    id: id,
    title: title ?? this.title,
    amount: amount ?? this.amount,
    category: category ?? this.category,
    date: date ?? this.date,
    note: note ?? this.note,
  );
}
