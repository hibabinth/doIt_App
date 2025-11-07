import 'package:doit_app/event_module/utils/event_function.dart';
import 'package:flutter/material.dart';
import 'event_constants.dart';

class EventDialogs {
  static Future showDeleteConfirmation(
    BuildContext context,
    int index,
    String title,
    VoidCallback onDeleted,
  ) async {
    if (!context.mounted) return;

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EventConstants.largeRadius),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: EventConstants.primaryColor,
              ),
              SizedBox(width: 8),
              Text('Delete Event'),
            ],
          ),
          content: Text('Are you sure you want to delete "$title"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                await EventDB.deleteEvent(index);
                if (!context.mounted) return;
                Navigator.of(context).pop();
                onDeleted();
                _showSnackBar(context, '$title deleted');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: EventConstants.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    EventConstants.smallRadius,
                  ),
                ),
              ),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: EventConstants.primaryColor,
      ),
    );
  }

  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  static void showSuccessSnackBar(BuildContext context, String message) {
    _showSnackBar(context, message);
  }
}
