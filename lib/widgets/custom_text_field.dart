import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData prefixIcon;
  final String? Function(String?) validator;

  const new({super.key, required this.label, required this.hint, required this.controller, required this.prefixIcon, required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        label: Text(label),
        hint: Text(hint),
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder()
      ),
    );
  }
}