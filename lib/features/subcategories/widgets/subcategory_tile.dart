import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/features/subcategories/cubit/subcategory_cubit.dart';
import 'package:frontend/features/subcategories/widgets/edit_subcategory_dialog.dart';
import 'package:frontend/models/subcategory_model.dart';

class SubcategoryTile extends StatelessWidget {
  final SubcategoryModel subcategory;
  final double totalSpent;
  final int categoryId;

  const SubcategoryTile({
    super.key,
    required this.subcategory,
    required this.totalSpent,
    required this.categoryId,
  });

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Subcategory'),
        content: Text('Are you sure you want to delete "${subcategory.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<SubcategoryCubit>().deleteSubcategory(
                subcategory.id,
                categoryId,
              );
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          subcategory.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          'Spent: £${totalSpent.toStringAsFixed(2)}',
          style: const TextStyle(color: Colors.grey),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.receipt_long, color: Colors.blueGrey),
              onPressed: () async {
                await context.push(
                  '/transactions/${subcategory.id}/${subcategory.name}/$categoryId',
                );
                if (context.mounted) {
                  context.read<SubcategoryCubit>().getSubcategories(categoryId);
                }
              },
              tooltip: 'View Transactions',
            ),
            IconButton(
              icon: const Icon(Icons.add_circle_outline, color: Colors.teal),
              onPressed: () async {
                await context.push(
                  '/add-transaction/${subcategory.id}/$categoryId',
                );
                if (context.mounted) {
                  context.read<SubcategoryCubit>().getSubcategories(categoryId);
                }
              },
              tooltip: 'Add Transaction',
            ),
            IconButton(
              icon: const Icon(Icons.edit, size: 20),
              onPressed: () => showDialog(
                context: context,
                builder: (_) => EditSubcategoryDialog(subcategory: subcategory),
              ),
              tooltip: 'Edit',
            ),
            IconButton(
              icon: const Icon(Icons.delete, size: 20, color: Colors.red),
              onPressed: () => _confirmDelete(context),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }
}
