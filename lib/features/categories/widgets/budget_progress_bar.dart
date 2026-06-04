import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_theme.dart';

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
    final progress =
        budgetLimit > 0 ? (spent / budgetLimit).clamp(0.0, 1.0) : 0.0;
    final remaining = budgetLimit - spent;
    final isOver = remaining < 0;
    final barColor = isOver ? AppTheme.errorColor : color;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStat(context,
                label: 'Budget',
                value: '£${budgetLimit.toStringAsFixed(2)}',
                valueColor: AppTheme.muted),
            _buildStat(context,
                label: 'Spent',
                value: '£${spent.toStringAsFixed(2)}',
                valueColor: color,
                center: true),
            _buildStat(
              context,
              label: 'Remaining',
              value: isOver
                  ? '-£${remaining.abs().toStringAsFixed(2)}'
                  : '£${remaining.toStringAsFixed(2)}',
              valueColor:
                  isOver ? AppTheme.errorColor : AppTheme.success,
              align: CrossAxisAlignment.end,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF334155)
                      : AppTheme.border,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: progress),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return FractionallySizedBox(
                    widthFactor: value,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isOver
                              ? [
                                  AppTheme.errorColor,
                                  const Color(0xFFFCA5A5),
                                ]
                              : AppTheme.categoryGradient(
                                  _colorToName(color)),
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: barColor.withValues(alpha: 0.4),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _colorToName(Color c) {
    for (final entry in AppTheme.categoryColors.entries) {
      if (entry.value == c) return entry.key;
    }
    return '';
  }

  Widget _buildStat(
    BuildContext context, {
    required String label,
    required String value,
    required Color valueColor,
    bool center = false,
    CrossAxisAlignment align = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: center ? CrossAxisAlignment.center : align,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
