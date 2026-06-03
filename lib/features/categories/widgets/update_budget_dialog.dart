import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/categories/cubit/category_cubit.dart';
import 'package:frontend/models/category_model.dart';

class UpdateBudgetDialog extends StatefulWidget {
  final CategoryModel category;

  const UpdateBudgetDialog({
    super.key,
    required this.category,
  });

  @override
  State<UpdateBudgetDialog> createState() => _UpdateBudgetDialogState();
}

class _UpdateBudgetDialogState extends State<UpdateBudgetDialog> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.category.budgetLimit > 0
          ? widget.category.budgetLimit.toString()
          : '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Set Budget for ${widget.category.name}'),
      content: TextField(
        controller: _controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'Budget Limit (£)',
          border: OutlineInputBorder(),
          prefixText: '£ ',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final value = double.tryParse(_controller.text);
            if (value != null) {
              context
                  .read<CategoryCubit>()
                  .updateBudget(widget.category.id, value);
              Navigator.pop(context);
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}