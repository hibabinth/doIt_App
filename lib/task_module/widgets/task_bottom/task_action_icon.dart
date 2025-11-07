import 'package:flutter/material.dart';

class TaskActionIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const TaskActionIcon({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isActive
                  ? const Color.fromARGB(255, 221, 83, 104)
                  : const Color(0xFFFFA7A7).withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isActive
                    ? const Color.fromARGB(255, 221, 83, 104)
                    : const Color(0xFFFFA7A7).withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : const Color(0xFFFFA7A7),
              size: 28,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isActive
                  ? const Color.fromARGB(255, 221, 83, 104)
                  : Colors.grey[600],
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
