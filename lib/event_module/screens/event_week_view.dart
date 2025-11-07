import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/event_module/utils/event_function.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../widgets/event_card_widget.dart';
import '../widgets/event_date_header.dart';
import '../utils/event_constants.dart';

class EventWeekView extends StatefulWidget {
  final DateTime selectedDate;
  final Function(DateTime)? onDateChanged;

  const EventWeekView({
    super.key,
    required this.selectedDate,
    this.onDateChanged,
  });

  @override
  State<EventWeekView> createState() => _EventWeekViewState(); // ✅ FIXED
}

class _EventWeekViewState extends State<EventWeekView> {
  // ✅ FIXED
  late final Box<EventModel> eventBox; // ✅ FIXED
  late DateTime currentWeekStart;

  @override
  void initState() {
    super.initState();
    eventBox = Hive.box<EventModel>('eventBox'); // ✅ FIXED
    currentWeekStart = _getWeekStart(widget.selectedDate);
  }

  @override
  void didUpdateWidget(EventWeekView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      setState(() {
        currentWeekStart = _getWeekStart(widget.selectedDate);
      });
    }
  }

  DateTime _getWeekStart(DateTime date) {
    return date.subtract(Duration(days: date.weekday % 7));
  }

  void _changeWeek(int weeks) {
    setState(() {
      currentWeekStart = currentWeekStart.add(Duration(days: weeks * 7));
    });
    widget.onDateChanged?.call(currentWeekStart);
  }

  @override
  Widget build(BuildContext context) {
    currentWeekStart.add(const Duration(days: 6));

    return Column(
      children: [
        EventDateHeader(
          currentDate: currentWeekStart,
          onPrevious: () => _changeWeek(-1),
          onNext: () => _changeWeek(1),
          dateFormat: "'Week:' MMM dd - MMM dd, yyyy",
          showToday: false,
        ),
        Expanded(child: _buildWeekDays()),
      ],
    );
  }

  Widget _buildWeekDays() {
    return FutureBuilder<Map<DateTime, List<Map<String, dynamic>>>>(
      // ✅ FIXED
      future: EventDB.getEventsForWeek(currentWeekStart),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final eventsMap = snapshot.data ?? {};
        final today = DateTime.now();
        final todayDate = DateTime(today.year, today.month, today.day);

        return ListView.builder(
          padding: const EdgeInsets.all(EventConstants.defaultPadding),
          itemCount: 7,
          itemBuilder: (context, dayIndex) {
            final date = currentWeekStart.add(Duration(days: dayIndex));
            final normalizedDate = DateTime(date.year, date.month, date.day);
            final dayEvents = eventsMap[normalizedDate] ?? [];
            final isToday = normalizedDate.isAtSameMomentAs(todayDate);

            return _buildDayCard(date, dayEvents, isToday);
          },
        );
      },
    );
  }

  Widget _buildDayCard(
    DateTime date,
    List<Map<String, dynamic>> dayEvents, // ✅ FIXED
    bool isToday,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(EventConstants.largeRadius),
        boxShadow: [
          BoxShadow(
            color: EventConstants.lightPinkColor.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
        border: isToday
            ? Border.all(color: EventConstants.primaryColor, width: 2)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDayHeader(date, dayEvents.length, isToday),
          if (dayEvents.isEmpty)
            _buildEmptyDay()
          else
            _buildDayEvents(dayEvents),
        ],
      ),
    );
  }

  Widget _buildDayHeader(DateTime date, int eventCount, bool isToday) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isToday ? EventConstants.primaryColor : Colors.grey[50],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          Text(
            DateFormat('EEE').format(date),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isToday ? Colors.white : Colors.grey[700],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            DateFormat('MMM dd').format(date),
            style: TextStyle(
              fontSize: 14,
              color: isToday ? Colors.white : Colors.grey[600],
            ),
          ),
          if (isToday) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Today',
                style: TextStyle(
                  fontSize: 10,
                  color: EventConstants.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isToday
                  ? Colors.white.withOpacity(0.3)
                  : EventConstants.lightPinkColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$eventCount ${eventCount == 1 ? 'event' : 'events'}',
              style: TextStyle(
                fontSize: 12,
                color: isToday ? Colors.white : EventConstants.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyDay() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Text(
          'No events',
          style: TextStyle(fontSize: 13, color: Colors.grey[400]),
        ),
      ),
    );
  }

  Widget _buildDayEvents(List<Map<String, dynamic>> dayEvents) {
    // ✅ FIXED
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      itemCount: dayEvents.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, eventIndex) {
        final index = dayEvents[eventIndex]['index'] as int;
        final event = dayEvents[eventIndex]['event'] as EventModel;

        return EventCardWidget(
          event: event,
          eventIndex: index,
          eventBox: eventBox,
          onUpdate: () => setState(() {}),
          isCompact: true,
        );
      },
    );
  }
}
