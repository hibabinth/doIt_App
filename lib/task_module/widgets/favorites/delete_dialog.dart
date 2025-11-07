//favorite_task_screen_widget

import 'package:flutter/material.dart';
import 'package:doit_app/task_module/function/task_function.dart';

Future<void> showDeleteDialog(
  BuildContext context,
  int index,
  String title,
  VoidCallback onDeleted,
) async {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: Color.fromARGB(255, 221, 83, 104),
            ),
            SizedBox(width: 8),
            Text('Delete Task'),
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
              await TaskDB.deleteTask(index);
              if (context.mounted) Navigator.of(context).pop();
              onDeleted();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 221, 83, 104),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
}
