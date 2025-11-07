import 'package:flutter/material.dart';

class BottomNavbar extends StatelessWidget {
  final ValueNotifier<int> selectedIndexNotifier;
  const BottomNavbar({super.key, required this.selectedIndexNotifier});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
          child: ValueListenableBuilder(
            valueListenable: selectedIndexNotifier,
            builder: (context, currentIndex, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    index: 0,
                    currentIndex: currentIndex,
                  ),
                  _buildNavItem(
                    icon: Icons.task_alt_rounded,
                    label: 'Tasks',
                    index: 1,
                    currentIndex: currentIndex,
                  ),
                  _buildNavItem(
                    icon: Icons.note_rounded,
                    label: 'Notes',
                    index: 2,
                    currentIndex: currentIndex,
                  ),
                  _buildNavItem(
                    icon: Icons.list_alt_rounded,
                    label: 'Lists',
                    index: 3,
                    currentIndex: currentIndex,
                  ),
                  _buildNavItem(
                    icon: Icons.event_rounded,
                    label: 'Events',
                    index: 4,
                    currentIndex: currentIndex,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required int currentIndex,
  }) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        selectedIndexNotifier.value = index;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color.fromARGB(255, 221, 83, 104)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFFFFA7A7),
              size: 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
