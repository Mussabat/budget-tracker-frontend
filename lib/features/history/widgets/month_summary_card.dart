import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_theme.dart';

class MonthSummaryCard extends StatelessWidget {
  final Map<String, dynamic> summary;

  const MonthSummaryCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final isOverBudget = summary['is_over_budget'] as bool;
    final categoryName = summary['category'] as String;
    final color = AppTheme.categoryColor(categoryName);
    final gradient = AppTheme.categoryGradient(categoryName);
    final budgetLimit = summary['budget_limit'] as double;
    final totalSpent = summary['total_spent'] as double;
    final remaining = summary['remaining'] as double;
    final progress =
        budgetLimit > 0 ? (totalSpent / budgetLimit).clamp(0.0, 1.0) : 0.0;
    final barColor = isOverBudget ? AppTheme.errorColor : color;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : AppTheme.border,
        ),
        boxShadow: AppTheme.cardShadow,
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left gradient accent
            Container(
              width: 6,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: isOverBudget
                      ? [AppTheme.errorColor, const Color(0xFFFCA5A5)]
                      : gradient,
                ),
                borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(16)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: color.withValues(
                                alpha: isDark ? 0.15 : 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            AppTheme.categoryIcon(categoryName),
                            color: color,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            categoryName,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isOverBudget
                                ? AppTheme.errorColor.withValues(alpha: 0.1)
                                : AppTheme.success.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            isOverBudget ? 'Over Budget' : 'Within Budget',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isOverBudget
                                  ? AppTheme.errorColor
                                  : AppTheme.success,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStat(context, 'Budget',
                            '£${budgetLimit.toStringAsFixed(2)}',
                            AppTheme.muted),
                        _buildStat(context, 'Spent',
                            '£${totalSpent.toStringAsFixed(2)}', color,
                            center: true),
                        _buildStat(
                          context,
                          'Remaining',
                          isOverBudget
                              ? '-£${remaining.abs().toStringAsFixed(2)}'
                              : '£${remaining.toStringAsFixed(2)}',
                          isOverBudget
                              ? AppTheme.errorColor
                              : AppTheme.success,
                          align: CrossAxisAlignment.end,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Stack(
                        children: [
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF334155)
                                  : AppTheme.border,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: progress),
                            duration:
                                const Duration(milliseconds: 900),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, _) {
                              return FractionallySizedBox(
                                widthFactor: value,
                                child: Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: isOverBudget
                                          ? [
                                              AppTheme.errorColor,
                                              const Color(0xFFFCA5A5),
                                            ]
                                          : gradient,
                                    ),
                                    borderRadius:
                                        BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: barColor
                                            .withValues(alpha: 0.35),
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
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(
    BuildContext context,
    String label,
    String value,
    Color valueColor, {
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
