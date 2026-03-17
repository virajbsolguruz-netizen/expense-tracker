import 'dart:convert';
import 'expense.dart';

class Budget {
  final ExpenseCategory category;
  final double limit;

  Budget({required this.category, required this.limit});

  Map<String, dynamic> toMap() => {
    'category': category.index,
    'limit': limit,
  };

  factory Budget.fromMap(Map<String, dynamic> map) => Budget(
    category: ExpenseCategory.values[map['category']],
    limit: map['limit'].toDouble(),
  );

  String toJson() => jsonEncode(toMap());
  factory Budget.fromJson(String source) => Budget.fromMap(jsonDecode(source));
}
