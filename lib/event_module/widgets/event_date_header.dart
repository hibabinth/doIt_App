import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/event_constants.dart';
import '../utils/event_theme.dart';

class EventDateHeader extends StatelessWidget {
  final DateTime currentDate;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback? onTap;
  final String dateFormat;
  final bool showToday;

  const EventDateHeader({
    super.key,
    required this.currentDate,
    required this.onPrevious,
    required this.onNext,
    this.onTap,
    required this.dateFormat,
    this.showToday = false,
  });

  @override
  Widget build(BuildContext context) {
    final isToday = _isToday(currentDate);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: EventConstants.defaultPadding,
        vertical: 12,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.chevron_left,
              color: EventConstants.lightPinkColor,
            ),
            onPressed: onPrevious,
          ),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: EventTheme.getHeaderDecoration(),
                child: Column(
                  children: [
                    Text(
                      DateFormat(dateFormat).format(currentDate),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: EventConstants.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (showToday && isToday)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: EventConstants.primaryColor,
                          borderRadius: BorderRadius.circular(
                            EventConstants.smallRadius,
                          ),
                        ),
                        child: const Text(
                          'Today',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.chevron_right,
              color: EventConstants.lightPinkColor,
            ),
            onPressed: onNext,
          ),
        ],
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
