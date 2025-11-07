import 'package:flutter/material.dart';

class MonthHeader extends StatelessWidget {
  final DateTime focusedDate;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  const MonthHeader({
    super.key,
    required this.focusedDate,
    required this.onPreviousMonth,
    required this.onNextMonth,
  });

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left, color: Color(0xFFFFA7A7)),
            onPressed: onPreviousMonth,
          ),
          Text(
            '${_getMonthName(focusedDate.month)} ${focusedDate.year}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 221, 83, 104),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right, color: Color(0xFFFFA7A7)),
            onPressed: onNextMonth,
          ),
        ],
      ),
    );
  }
}
