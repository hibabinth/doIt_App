import 'package:doit_app/notes_module/screens/create_note_screen.dart';
import 'package:flutter/material.dart';

class NotesFloatingButton extends StatelessWidget {
  final VoidCallback onNoteCreated;

  const NotesFloatingButton({super.key, required this.onNoteCreated});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreateNoteScreen()),
        ).then((_) => onNoteCreated());
      },
      backgroundColor: const Color.fromARGB(255, 221, 83, 104),
      foregroundColor: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: const Icon(Icons.add),
    );
  }
}
