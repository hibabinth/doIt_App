import 'package:flutter/material.dart';
import 'task_action_icon.dart';

class TaskActionRow extends StatelessWidget {
  final bool isFavorite;
  final bool isRepeating;
  final DateTime? scheduledDate;
  final DateTime? reminderTime;
  final VoidCallback onFavoriteTap;
  final VoidCallback onRepeatTap;
  final ValueChanged<DateTime> onDatePicked;
  final ValueChanged<DateTime> onTimePicked;

  const TaskActionRow({
    super.key,
    required this.isFavorite,
    required this.isRepeating,
    required this.scheduledDate,
    required this.reminderTime,
    required this.onFavoriteTap,
    required this.onRepeatTap,
    required this.onDatePicked,
    required this.onTimePicked,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        TaskActionIcon(
          icon: isFavorite ? Icons.favorite : Icons.favorite_border,
          label: 'Favorite',
          isActive: isFavorite,
          onTap: onFavoriteTap,
        ),
        TaskActionIcon(
          icon: Icons.repeat,
          label: 'Repeat',
          isActive: isRepeating,
          onTap: onRepeatTap,
        ),
        TaskActionIcon(
          icon: Icons.calendar_month,
          label: scheduledDate != null
              ? '${scheduledDate!.day}/${scheduledDate!.month}'
              : 'Schedule',
          isActive: scheduledDate != null,
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime(2100),
            );
            if (picked != null) onDatePicked(picked);
          },
        ),
        TaskActionIcon(
          icon: Icons.notifications_outlined,
          label: reminderTime != null
              ? '${reminderTime!.hour}:${reminderTime!.minute.toString().padLeft(2, '0')}'
              : 'Reminder',
          isActive: reminderTime != null,
          onTap: () async {
            final TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (picked != null) {
              final now = DateTime.now();
              onTimePicked(
                DateTime(
                  now.year,
                  now.month,
                  now.day,
                  picked.hour,
                  picked.minute,
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
