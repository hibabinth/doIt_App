//task_home_page_widgets

import 'package:flutter/material.dart';

class TaskTabBar extends StatelessWidget {
  final TabController tabController;

  const TaskTabBar({super.key, required this.tabController});

  Widget _buildTabButton(int index, IconData icon, String label) {
    final isSelected = tabController.index == index;

    return GestureDetector(
      onTap: () => tabController.animateTo(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 221, 83, 104)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color.fromARGB(255, 221, 83, 104)
                : const Color(0xFFFFA7A7).withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : const Color(0xFFFFA7A7),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFFFFA7A7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildTabButton(0, Icons.list, "All Tasks"),
          const SizedBox(width: 8),
          _buildTabButton(1, Icons.favorite, "Favorites"),
          const SizedBox(width: 8),
          _buildTabButton(2, Icons.task, "Completed"),
          const SizedBox(width: 8),
          _buildTabButton(3, Icons.calendar_month, "Calendar"),
        ],
      ),
    );
  }
}
