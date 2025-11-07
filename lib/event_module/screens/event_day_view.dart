import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/event_module/utils/event_function.dart';
import 'package:doit_app/event_module/utils/event_theme.dart';
import 'package:doit_app/event_module/widgets/event_card_widget.dart';
import 'package:doit_app/event_module/widgets/event_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class EventDayView extends StatefulWidget {
  final DateTime selectedDate;
  final Function(DateTime)? onDateChanged;

  const EventDayView({
    super.key,
    required this.selectedDate,
    this.onDateChanged,
  });

  @override
  State<EventDayView> createState() => _EventDayViewState(); // ✅ FIXED
}

class _EventDayViewState extends State<EventDayView> {
  // ✅ FIXED
  late final Box<EventModel> eventBox; // ✅ FIXED
  late DateTime currentDate;

  @override
  void initState() {
    super.initState();
    eventBox = Hive.box<EventModel>('eventBox'); // ✅ FIXED
    currentDate = widget.selectedDate;
  }

  @override
  void didUpdateWidget(EventDayView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDate != widget.selectedDate) {
      setState(() {
        currentDate = widget.selectedDate;
      });
    }
  }

  void _changeDate(int days) {
    setState(() {
      currentDate = currentDate.add(Duration(days: days));
    });
    widget.onDateChanged?.call(currentDate);
  }

  Future<void> _selectDate() async {
    // ✅ FIXED
    final picked = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) =>
          Theme(data: EventTheme.getDatePickerTheme(context), child: child!),
    );
    if (picked != null) {
      setState(() {
        currentDate = picked;
      });
      widget.onDateChanged?.call(currentDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildDateHeader(),
        Expanded(child: _buildEventsList()),
      ],
    );
  }

  Widget _buildDateHeader() {
    final isToday = _isToday(currentDate);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left, color: Color(0xFFFFA7A7)),
            onPressed: () => _changeDate(-1),
          ),
          Expanded(
            child: GestureDetector(
              onTap: _selectDate,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: EventTheme.getHeaderDecoration(),
                child: Column(
                  children: [
                    Text(
                      DateFormat('EEEE').format(currentDate),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('MMMM dd, yyyy').format(currentDate),
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 221, 83, 104),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isToday)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 221, 83, 104),
                          borderRadius: BorderRadius.circular(8),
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
            icon: const Icon(Icons.chevron_right, color: Color(0xFFFFA7A7)),
            onPressed: () => _changeDate(1),
          ),
        ],
      ),
    );
  }

  Widget _buildEventsList() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      // ✅ FIXED
      future: EventDB.getEventsForDate(currentDate),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final events = snapshot.data ?? [];
        if (events.isEmpty) {
          return const EventEmptyState(
            icon: Icons.event_busy,
            title: "No Events",
            subtitle: "Tap the + button to create an event",
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: events.length,
          itemBuilder: (context, eventIndex) {
            final index = events[eventIndex]['index'] as int;
            final event = events[eventIndex]['event'] as EventModel;

            return EventCardWidget(
              event: event,
              eventIndex: index,
              eventBox: eventBox,
              onUpdate: () => setState(() {}),
            );
          },
        );
      },
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
