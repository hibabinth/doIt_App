import 'package:flutter/material.dart';

class CalendarGrid extends StatelessWidget {
  final DateTime focusedDate;
  final DateTime selectedDate;
  final List<Map<String, dynamic>> Function(DateTime) getTasksForDay;
  final Function(DateTime) onDateSelected;

  const CalendarGrid({
    super.key,
    required this.focusedDate,
    required this.selectedDate,
    required this.getTasksForDay,
    required this.onDateSelected,
  });

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(focusedDate.year, focusedDate.month, 1);
    final lastDayOfMonth = DateTime(focusedDate.year, focusedDate.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday % 7;
    final totalCells = firstWeekday + lastDayOfMonth.day;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          childAspectRatio: 1,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemCount: totalCells,
        itemBuilder: (context, index) {
          if (index < firstWeekday) return const SizedBox();
          final day = index - firstWeekday + 1;
          final date = DateTime(focusedDate.year, focusedDate.month, day);
          final isSelected = _isSameDay(date, selectedDate);
          final isToday = _isSameDay(date, DateTime.now());
          final hasTasks = getTasksForDay(date).isNotEmpty;

          return GestureDetector(
            onTap: () => onDateSelected(date),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFFFA7A7)
                    : isToday
                    ? const Color(0xFFFFA7A7).withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isToday
                      ? const Color(0xFFFFA7A7)
                      : Colors.grey.shade300,
                  width: isToday ? 2 : 1,
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      '$day',
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: isToday || isSelected
                            ? FontWeight.bold
                            : null,
                      ),
                    ),
                  ),
                  if (hasTasks)
                    Positioned(
                      bottom: 4,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : const Color.fromARGB(255, 221, 83, 104),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
