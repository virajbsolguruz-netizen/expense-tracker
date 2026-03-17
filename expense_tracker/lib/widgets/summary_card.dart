import 'package:flutter/material.dart';
import '../providers/expense_provider.dart';
import '../utils/theme.dart';

class SummaryCard extends StatelessWidget {
  final ExpenseProvider provider;
  const SummaryCard({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final spent = provider.thisMonthTotal;
    final budget = provider.monthlyBudget;
    final remaining = provider.remainingBudget;
    final progress = (spent / budget).clamp(0.0, 1.0);
    final over = remaining < 0;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: over
              ? [const Color(0xFF7F1D1D), const Color(0xFF991B1B)]
              : [const Color(0xFF064E3B), const Color(0xFF065F46)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Spent',
                      style: TextStyle(color: Color(0xFF6EE7B7), fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(
                    '₹${spent.toStringAsFixed(0)}',
                    style: const TextStyle(
                        color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Budget',
                      style: TextStyle(color: Color(0xFF6EE7B7), fontSize: 13)),
                  const SizedBox(height: 4),
                  Text('₹${budget.toStringAsFixed(0)}',
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 20, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation(
                  over ? AppTheme.accentRed : AppTheme.accent),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                over
                    ? '⚠️ Over budget by ₹${remaining.abs().toStringAsFixed(0)}'
                    : '✅ ₹${remaining.toStringAsFixed(0)} remaining',
                style: TextStyle(
                    color: over ? AppTheme.accentRed : const Color(0xFF6EE7B7),
                    fontSize: 13,
                    fontWeight: FontWeight.w500),
              ),
              Text('${(progress * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}
