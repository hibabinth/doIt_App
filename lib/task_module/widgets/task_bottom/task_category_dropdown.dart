import 'package:flutter/material.dart';

class TaskCategoryDropdown extends StatelessWidget {
  final String? selectedCategory;
  final List<String> categories;
  final ValueChanged<String?> onChanged;

  const TaskCategoryDropdown({
    super.key,
    required this.selectedCategory,
    required this.categories,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFFA7A7)),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: const Row(
            children: [
              Icon(Icons.category, color: Color(0xFFFFA7A7)),
              SizedBox(width: 12),
              Text(
                'Select Category',
                style: TextStyle(color: Color(0xFFFFA7A7)),
              ),
            ],
          ),
          value: selectedCategory,
          icon: const Icon(Icons.arrow_drop_down, color: Color(0xFFFFA7A7)),
          items: categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(
                category,
                style: const TextStyle(
                  color: Color.fromARGB(255, 221, 83, 104),
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
