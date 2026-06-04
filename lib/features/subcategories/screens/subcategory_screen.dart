import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/features/subcategories/cubit/subcategory_cubit.dart';
import 'package:frontend/features/subcategories/cubit/subcategory_state.dart';
import 'package:frontend/features/subcategories/widgets/add_subcategory_dialog.dart';
import 'package:frontend/features/subcategories/widgets/subcategory_tile.dart';

class SubcategoryScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const SubcategoryScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<SubcategoryScreen> createState() => _SubcategoryScreenState();
}

class _SubcategoryScreenState extends State<SubcategoryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SubcategoryCubit>().getSubcategories(widget.categoryId);
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AddSubcategoryDialog(categoryId: widget.categoryId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.categoryColor(widget.categoryName);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                AppTheme.categoryIcon(widget.categoryName),
                color: color,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            Text(widget.categoryName),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        tooltip: 'Add Subcategory',
        child: const Icon(Icons.add_rounded),
      ),
      body: BlocConsumer<SubcategoryCubit, SubcategoryState>(
        listener: (context, state) {
          if (state is SubcategoryError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is SubcategoryLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.primary),
            );
          }
          if (state is SubcategoryLoaded) {
            if (state.subcategories.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        AppTheme.categoryIcon(widget.categoryName),
                        size: 40,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No subcategories yet',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap + to add your first one',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              color: AppTheme.primary,
              onRefresh: () => context
                  .read<SubcategoryCubit>()
                  .getSubcategories(widget.categoryId),
              child: ListView.separated(
                padding:
                    const EdgeInsets.fromLTRB(30, 30, 30, 150),
                itemCount: state.subcategories.length,
                separatorBuilder: (context, i) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final subcategory = state.subcategories[index];
                  return SubcategoryTile(
                    subcategory: subcategory,
                    totalSpent: subcategory.totalSpent,
                    categoryId: widget.categoryId,
                    categoryColor: color,
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
