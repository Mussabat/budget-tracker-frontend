import 'package:flutter/material.dart';
import 'package:frontend/core/theme/app_theme.dart';

class AmountInput extends StatelessWidget {
  final TextEditingController controller;

  const AmountInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: true,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Color.fromARGB(255, 213, 219, 233),
      ),
      decoration: const InputDecoration(
        labelText: 'Amount',
        prefixText: '£ ',
        prefixStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color.fromARGB(255, 214, 214, 232),
        ),
        hintText: '0.00',
      ),
    );
  }
}
