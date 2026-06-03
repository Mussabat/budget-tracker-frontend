import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AddSubcategoryDialog(
                categoryId: widget.categoryId,
              ),
            ),
            tooltip: 'Add Subcategory',
          ),
        ],
      ),
      body: BlocConsumer<SubcategoryCubit, SubcategoryState>(
        listener: (context, state) {
          if (state is SubcategoryError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SubcategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is SubcategoryLoaded) {
            if (state.subcategories.isEmpty) {
              return const Center(
                child: Text('No subcategories yet. Add one!'),
              );
            }
            return RefreshIndicator(
              onRefresh: () => context
                  .read<SubcategoryCubit>()
                  .getSubcategories(widget.categoryId),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.subcategories.length,
                itemBuilder: (context, index) {
                  final subcategory = state.subcategories[index];
                  return SubcategoryTile(
                    subcategory: subcategory,
                    totalSpent: subcategory.totalSpent,
                    categoryId: widget.categoryId,
                  );
                },
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}