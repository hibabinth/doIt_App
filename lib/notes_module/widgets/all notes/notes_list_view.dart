import 'package:doit_app/notes_module/functions/note_function.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/notes_module/screens/note_detail_screen.dart';
// import 'package:doit_app/notes_module/create_notes_screen.dart';

class NotesListView extends StatefulWidget {
  const NotesListView({super.key});

  @override
  State<NotesListView> createState() => _NotesListViewState();
}

class _NotesListViewState extends State<NotesListView> {
  Future<void> _showDeleteConfirmation(
    BuildContext context,
    int index,
    String title,
  ) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Note'),
        content: Text('Are you sure you want to delete "$title"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              await NoteDB.deleteNote(index);
              if (mounted) setState(() {});
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 221, 83, 104),
            ),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: NoteDB.getNotesForCurrentUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final notes = snapshot.data ?? [];
        if (notes.isEmpty) {
          return const Center(child: Text("No Notes Yet"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: notes.length,
          itemBuilder: (context, i) {
            final index = notes[i]['index'] as int;
            final note = notes[i]['note'] as NoteModel;

            return ListTile(
              title: Text(note.title),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(note.createdAt)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NoteDetailScreen(noteIndex: index),
                  ),
                ).then((_) => setState(() {}));
              },
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () =>
                    _showDeleteConfirmation(context, index, note.title),
              ),
            );
          },
        );
      },
    );
  }
}
