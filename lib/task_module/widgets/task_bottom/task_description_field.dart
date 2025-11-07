import 'package:flutter/material.dart';

class TaskDescriptionField extends StatelessWidget {
  final TextEditingController controller;

  const TaskDescriptionField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: 3,
      controller: controller,
      decoration: InputDecoration(
        labelText: "Description (optional)",
        prefixIcon: const Icon(Icons.description, color: Color(0xFFFFA7A7)),
        labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFFA7A7)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 221, 83, 104),
            width: 2,
          ),
        ),
      ),
    );
  }
}
