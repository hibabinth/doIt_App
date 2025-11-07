import 'package:doit_app/notes_module/functions/note_function.dart';
import 'package:doit_app/notes_module/utils/note_colors.dart';
import 'package:flutter/material.dart';

class DeleteConfirmationDialog {
  static Future<void> show({
    required BuildContext context,
    required int noteIndex,
    required String noteTitle,
    required VoidCallback onDeleted,
  }) async {
    return showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: NoteColors.primaryPink),
              SizedBox(width: 8),
              Text('Delete Note'),
            ],
          ),
          content: Text('Are you sure you want to delete "$noteTitle"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                await NoteDB.deleteNote(noteIndex);
                if (!context.mounted) return;
                Navigator.of(context).pop();
                onDeleted();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$noteTitle deleted'),
                    backgroundColor: NoteColors.primaryPink,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: NoteColors.primaryPink,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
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
}
