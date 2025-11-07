import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/event_constants.dart';

class EventTitleField extends StatelessWidget {
  final TextEditingController controller;

  const EventTitleField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: 'Event Title',
        labelStyle: const TextStyle(color: EventConstants.lightPinkColor),
        hintText: 'Enter event title',
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
          borderSide: const BorderSide(
            color: EventConstants.primaryColor,
            width: 2,
          ),
        ),
        prefixIcon: const Icon(
          Icons.event,
          color: EventConstants.lightPinkColor,
        ),
      ),
    );
  }
}

class EventDescriptionField extends StatelessWidget {
  final TextEditingController controller;

  const EventDescriptionField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: 3,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        labelText: 'Description (Optional)',
        labelStyle: const TextStyle(color: EventConstants.lightPinkColor),
        hintText: 'Enter event description',
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
          borderSide: const BorderSide(
            color: EventConstants.primaryColor,
            width: 2,
          ),
        ),
        prefixIcon: const Icon(
          Icons.description_outlined,
          color: EventConstants.lightPinkColor,
        ),
        alignLabelWithHint: true,
      ),
    );
  }
}

class EventLocationField extends StatelessWidget {
  final TextEditingController controller;

  const EventLocationField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        labelText: 'Location (Optional)',
        labelStyle: const TextStyle(color: EventConstants.lightPinkColor),
        hintText: 'Enter event location',
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
          borderSide: const BorderSide(
            color: EventConstants.primaryColor,
            width: 2,
          ),
        ),
        prefixIcon: const Icon(
          Icons.location_on_outlined,
          color: EventConstants.lightPinkColor,
        ),
      ),
    );
  }
}

class EventDatePicker extends StatelessWidget {
  final DateTime selectedDate;
  final VoidCallback onTap;

  const EventDatePicker({
    super.key,
    required this.selectedDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today,
              color: EventConstants.lightPinkColor,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              DateFormat('EEEE, MMMM dd, yyyy').format(selectedDate),
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}

class EventTimePicker extends StatelessWidget {
  final String label;
  final TimeOfDay time;
  final VoidCallback onTap;

  const EventTimePicker({
    super.key,
    required this.label,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.access_time,
              color: EventConstants.lightPinkColor,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    time.format(context),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EventTimePickersRow extends StatelessWidget {
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final VoidCallback onStartTimeTap;
  final VoidCallback onEndTimeTap;

  const EventTimePickersRow({
    super.key,
    required this.startTime,
    required this.endTime,
    required this.onStartTimeTap,
    required this.onEndTimeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: EventTimePicker(
            label: 'Start Time',
            time: startTime,
            onTap: onStartTimeTap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: EventTimePicker(
            label: 'End Time',
            time: endTime,
            onTap: onEndTimeTap,
          ),
        ),
      ],
    );
  }
}
