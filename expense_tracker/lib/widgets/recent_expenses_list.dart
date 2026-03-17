import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import '../providers/expense_provider.dart';
import '../utils/theme.dart';
import '../screens/add_expense_screen.dart';

class RecentExpensesList extends StatelessWidget {
  final ExpenseProvider provider;
  const RecentExpensesList({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final expenses = provider.thisMonthExpenses.take(5).toList();
    if (expenses.isEmpty) {
      return SliverToBoxAdapter(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: const Text('No expenses yet this month! 🎉',
              style: TextStyle(color: AppTheme.textSecondary)),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (ctx, i) {
          final e = expenses[i];
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Slidable(
              endActionPane: ActionPane(
                motion: const DrawerMotion(),
                children: [
                  SlidableAction(
                    onPressed: (_) => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => AddExpenseScreen(existing: e)),
                    ),
                    backgroundColor: AppTheme.accentOrange,
                    foregroundColor: Colors.white,
                    icon: Icons.edit,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  SlidableAction(
                    onPressed: (_) => provider.deleteExpense(e.id),
                    backgroundColor: AppTheme.accentRed,
                    foregroundColor: Colors.white,
                    icon: Icons.delete,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Color(e.category.colorValue).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(e.category.emoji,
                          style: const TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.title,
                              style: const TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500)),
                          Text(
                            DateFormat('dd MMM').format(e.date),
                            style: const TextStyle(
                                color: AppTheme.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '-₹${e.amount.toStringAsFixed(0)}',
                      style: const TextStyle(
                          color: AppTheme.accentRed,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        childCount: expenses.length,
      ),
    );
  }
}
