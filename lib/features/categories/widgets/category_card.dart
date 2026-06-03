import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/models/category_model.dart';
import 'package:frontend/features/categories/widgets/budget_progress_bar.dart';
import 'package:frontend/features/categories/widgets/update_budget_dialog.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final double spent;

  const CategoryCard({super.key, required this.category, required this.spent});

  IconData _getIcon() {
    switch (category.name.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'bills':
        return Icons.receipt_long;
      case 'travel':
        return Icons.directions_car;
      case 'toiletries':
        return Icons.soap;
      default:
        return Icons.category;
    }
  }

  Color _getColor() {
    switch (category.name.toLowerCase()) {
      case 'food':
        return Colors.orange;
      case 'bills':
        return Colors.blue;
      case 'travel':
        return Colors.green;
      case 'toiletries':
        return Colors.purple;
      default:
        return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    final icon = _getIcon();

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () =>
            context.push('/subcategories/${category.id}/${category.name}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, size: 20),
                    onPressed: () => showDialog(
                      context: context,
                      builder: (_) => UpdateBudgetDialog(category: category),
                    ),
                    tooltip: 'Set Budget',
                  ),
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
    );
  }
}
