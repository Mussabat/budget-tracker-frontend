import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/models/category_model.dart';
import 'package:frontend/features/categories/widgets/budget_progress_bar.dart';
import 'package:frontend/features/categories/widgets/update_budget_dialog.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final double spent;

  const CategoryCard({super.key, required this.category, required this.spent});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.categoryColor(category.name);
    final gradient = AppTheme.categoryGradient(category.name);
    final icon = AppTheme.categoryIcon(category.name);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = category.budgetLimit > 0
        ? (spent / category.budgetLimit).clamp(0.0, 1.0)
        : 0.0;
    final isOver = spent > category.budgetLimit && category.budgetLimit > 0;
    final pct = '${(progress * 100).toStringAsFixed(0)}%';

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () =>
            context.push('/subcategories/${category.id}/${category.name}'),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark ? const Color(0xFF334155) : AppTheme.border,
            ),
            boxShadow: AppTheme.cardShadow,
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Left gradient accent strip
                Container(
                  width: 6,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: gradient,
                    ),
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(18),
                    ),
                  ),
                ),
                // Card content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 16, 10, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(9),
                              decoration: BoxDecoration(
                                color: color.withValues(
                                    alpha: isDark ? 0.15 : 0.1),
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(icon, color: color, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    category.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  if (category.budgetLimit > 0)
                                    Text(
                                      '£${category.budgetLimit.toStringAsFixed(0)} budget',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
                                    ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: isOver
                                    ? AppTheme.errorColor
                                        .withValues(alpha: 0.1)
                                    : color.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                pct,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: isOver
                                      ? AppTheme.errorColor
                                      : color,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            IconButton(
                              icon: Icon(Icons.tune_rounded,
                                  size: 18, color: AppTheme.muted),
                              onPressed: () => showDialog(
                                context: context,
                                builder: (_) =>
                                    UpdateBudgetDialog(category: category),
                              ),
                              tooltip: 'Set Budget',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                  minWidth: 32, minHeight: 32),
                            ),
                            Icon(Icons.chevron_right_rounded,
                                color: AppTheme.muted, size: 20),
                          ],
                        ),
                        const SizedBox(height: 16),
                        BudgetProgressBar(
                          spent: spent,
                          budgetLimit: category.budgetLimit,
                          color: color,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
