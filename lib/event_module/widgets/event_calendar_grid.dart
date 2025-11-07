import 'package:flutter/material.dart';
import '../utils/event_constants.dart';

class EventCalendarGrid extends StatelessWidget {
  final DateTime currentMonth;
  final DateTime? selectedDay;
  final Map<DateTime, List<Map<String, dynamic>>> eventsMap; // ✅ FIXED
  final Function(DateTime) onDaySelected;

  const EventCalendarGrid({
    super.key,
    required this.currentMonth,
    required this.selectedDay,
    required this.eventsMap,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    final days = _getDaysInMonth();
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          _buildWeekdayHeaders(),
          const SizedBox(height: 8),
          _buildCalendarDays(days, todayDate),
        ],
      ),
    );
  }

  Widget _buildWeekdayHeaders() {
    return Row(
      children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
          .map(
            (day) => Expanded(
              child: Center(
                child: Text(
                  day,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCalendarDays(List<DateTime> days, DateTime todayDate) {
    // ✅ FIXED
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1,
      ),
      itemCount: days.length,
      itemBuilder: (context, index) {
        final day = days[index];
        final normalizedDay = DateTime(day.year, day.month, day.day);
        final isCurrentMonth = day.month == currentMonth.month;
        final isToday = normalizedDay.isAtSameMomentAs(todayDate);
        final isSelected =
            selectedDay != null &&
            normalizedDay.year == selectedDay!.year &&
            normalizedDay.month == selectedDay!.month &&
            normalizedDay.day == selectedDay!.day;
        final dayEvents = eventsMap[normalizedDay] ?? [];
        final hasEvents = dayEvents.isNotEmpty;

        return _buildCalendarDay(
          day,
          normalizedDay,
          isCurrentMonth,
          isToday,
          isSelected,
          hasEvents,
        );
      },
    );
  }

  Widget _buildCalendarDay(
    DateTime day,
    DateTime normalizedDay,
    bool isCurrentMonth,
    bool isToday,
    bool isSelected,
    bool hasEvents,
  ) {
    return GestureDetector(
      onTap: () => onDaySelected(normalizedDay),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isSelected
              ? EventConstants.primaryColor
              : isToday
              ? EventConstants.lightPinkColor.withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isToday && !isSelected
              ? Border.all(color: EventConstants.primaryColor, width: 2)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${day.day}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? Colors.white
                    : isCurrentMonth
                    ? Colors.black87
                    : Colors.grey[400],
              ),
            ),
            if (hasEvents)
              Container(
                margin: const EdgeInsets.only(top: 2),
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white
                      : EventConstants.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<DateTime> _getDaysInMonth() {
    // ✅ FIXED
    final firstDay = DateTime(currentMonth.year, currentMonth.month, 1);
    final lastDay = DateTime(currentMonth.year, currentMonth.month + 1, 0);
    final startingWeekday = firstDay.weekday % 7;

    List<DateTime> days = []; // ✅ FIXED

    // Add previous month days
    for (int i = 0; i < startingWeekday; i++) {
      days.add(firstDay.subtract(Duration(days: startingWeekday - i)));
    }

    // Add current month days
    for (int i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(currentMonth.year, currentMonth.month, i));
    }

    // Add next month days to complete the grid
    while (days.length % 7 != 0) {
      days.add(
        lastDay.add(
          Duration(days: days.length - lastDay.day - startingWeekday + 1),
        ),
      );
    }

    return days;
  }
}
