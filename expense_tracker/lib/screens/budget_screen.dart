import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';
import '../utils/theme.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(title: const Text('Budgets')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Monthly overall budget
          _BudgetTile(
            label: '💰 Monthly Budget',
            current: provider.thisMonthTotal,
            limit: provider.monthlyBudget,
            onEdit: () => _editBudget(
              context,
              'Monthly Budget',
              provider.monthlyBudget,
              (val) => provider.setMonthlyBudget(val),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: AppTheme.surface),
          const SizedBox(height: 12),
          Text('Category Budgets',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ...ExpenseCategory.values.map((cat) {
            final budget = provider.budgets[cat];
            final spent = provider.categorySpent(cat);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _BudgetTile(
                label: '${cat.emoji} ${cat.label}',
                current: spent,
                limit: budget?.limit,
                onEdit: () => _editBudget(
                  context,
                  cat.label,
                  budget?.limit,
                  (val) => provider.setCategoryBudget(cat, val),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  void _editBudget(BuildContext context, String label, double? current,
      void Function(double) onSave) {
    final ctrl = TextEditingController(
        text: current != null ? current.toStringAsFixed(0) : '');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            left: 24, right: 24, top: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Set Budget — $label',
                style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            TextField(
              controller: ctrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              autofocus: true,
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 24),
              decoration: const InputDecoration(
                prefixText: '₹ ',
                prefixStyle: TextStyle(color: AppTheme.accent, fontSize: 24),
                hintText: '0',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final val = double.tryParse(ctrl.text);
                if (val != null && val > 0) {
                  onSave(val);
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BudgetTile extends StatelessWidget {
  final String label;
  final double current;
  final double? limit;
  final VoidCallback onEdit;

  const _BudgetTile({
    required this.label,
    required this.current,
    required this.limit,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final hasLimit = limit != null && limit! > 0;
    final progress = hasLimit ? (current / limit!).clamp(0.0, 1.0) : 0.0;
    final over = hasLimit && current > limit!;

    Color barColor = AppTheme.accent;
    if (progress > 0.8) barColor = AppTheme.accentOrange;
    if (over) barColor = AppTheme.accentRed;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w500)),
              ),
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    hasLimit ? '₹${limit!.toStringAsFixed(0)}' : 'Set',
                    style: const TextStyle(color: AppTheme.accent, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
          if (hasLimit) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: AppTheme.surfaceLight,
                valueColor: AlwaysStoppedAnimation(barColor),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Spent: ₹${current.toStringAsFixed(0)}',
                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                Text(
                  over
                      ? 'Over by ₹${(current - limit!).toStringAsFixed(0)}'
                      : '₹${(limit! - current).toStringAsFixed(0)} left',
                  style: TextStyle(
                      color: over ? AppTheme.accentRed : AppTheme.textSecondary,
                      fontSize: 12),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
