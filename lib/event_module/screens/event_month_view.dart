import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/event_module/utils/event_constants.dart';
import 'package:doit_app/event_module/utils/event_function.dart';
import 'package:doit_app/event_module/widgets/event_calendar_grid.dart';
import 'package:doit_app/event_module/widgets/event_card_widget.dart';
import 'package:doit_app/event_module/widgets/event_date_header.dart';
import 'package:doit_app/event_module/widgets/event_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class EventMonthView extends StatefulWidget {
  final DateTime selectedDate;
  final Function(DateTime)? onDateChanged;

  const EventMonthView({
    super.key,
    required this.selectedDate,
    this.onDateChanged,
  });

  @override
  State<EventMonthView> createState() => _EventMonthViewState(); // ✅ FIXED
}

class _EventMonthViewState extends State<EventMonthView> {
  late final Box<EventModel> eventBox;
  late DateTime currentMonth;
  DateTime? selectedDay;

  @override
  void initState() {
    super.initState();
    eventBox = Hive.box<EventModel>('eventBox'); // ✅ FIXED
    currentMonth = DateTime(
      widget.selectedDate.year,
      widget.selectedDate.month,
    );
    selectedDay = widget.selectedDate;
  }

  @override
  void didUpdateWidget(EventMonthView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      setState(() {
        currentMonth = DateTime(
          widget.selectedDate.year,
          widget.selectedDate.month,
        );
        selectedDay = widget.selectedDate;
      });
    }
  }

  void _changeMonth(int months) {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + months);
      selectedDay = null;
    });
    widget.onDateChanged?.call(currentMonth);
  }

  void _onDaySelected(DateTime day) {
    setState(() {
      selectedDay = day;
    });
    widget.onDateChanged?.call(day);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EventDateHeader(
          currentDate: currentMonth,
          onPrevious: () => _changeMonth(-1),
          onNext: () => _changeMonth(1),
          dateFormat: 'MMMM yyyy',
          showToday: false,
        ),
        Expanded(child: _buildCalendarAndEvents()),
      ],
    );
  }

  Widget _buildCalendarAndEvents() {
    return FutureBuilder<Map<DateTime, List<Map<String, dynamic>>>>(
      future: EventDB.getEventsForMonth(currentMonth.year, currentMonth.month),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final eventsMap = snapshot.data ?? {};

        return Column(
          children: [
            EventCalendarGrid(
              currentMonth: currentMonth,
              selectedDay: selectedDay,
              eventsMap: eventsMap,
              onDaySelected: _onDaySelected,
            ),
            Expanded(child: _buildSelectedDayEvents(eventsMap)),
          ],
        );
      },
    );
  }

  Widget _buildSelectedDayEvents(
    Map<DateTime, List<Map<String, dynamic>>> eventsMap,
  ) {
    if (selectedDay == null) {
      return const EventEmptyState(
        icon: Icons.calendar_today,
        title: 'Select a day to view events',
      );
    }

    final normalizedSelected = DateTime(
      selectedDay!.year,
      selectedDay!.month,
      selectedDay!.day,
    );
    final selectedEvents = eventsMap[normalizedSelected] ?? [];

    if (selectedEvents.isEmpty) {
      return EventEmptyState(
        icon: Icons.event_busy,
        title: 'No events on ${DateFormat('MMM dd').format(selectedDay!)}',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(EventConstants.defaultPadding),
      itemCount: selectedEvents.length,
      itemBuilder: (context, eventIndex) {
        final index = selectedEvents[eventIndex]['index'] as int;
        final event = selectedEvents[eventIndex]['event'] as EventModel;

        return EventCardWidget(
          event: event,
          eventIndex: index,
          eventBox: eventBox,
          onUpdate: () => setState(() {}),
        );
      },
    );
  }
}
