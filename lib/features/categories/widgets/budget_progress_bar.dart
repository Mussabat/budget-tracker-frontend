import 'package:flutter/material.dart';

class BudgetProgressBar extends StatelessWidget {
  final double spent;
  final double budgetLimit;
  final Color color;

  const BudgetProgressBar({
    super.key,
    required this.spent,
    required this.budgetLimit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final progress = budgetLimit > 0
        ? (spent / budgetLimit).clamp(0.0, 1.0)
        : 0.0;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStat('Budget', '£${budgetLimit.toStringAsFixed(2)}', Colors.grey),
            _buildStat('Spent', '£${spent.toStringAsFixed(2)}', color, center: true),
            _buildStat(
              'Remaining',
              '£${(budgetLimit - spent).toStringAsFixed(2)}',
              (budgetLimit - spent) < 0 ? Colors.red : Colors.green,
              align: CrossAxisAlignment.end,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(
              progress > 0.85 ? Colors.red : color,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStat(
    String label,
    String value,
    Color valueColor, {
    bool center = false,
    CrossAxisAlignment align = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: center ? CrossAxisAlignment.center : align,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}