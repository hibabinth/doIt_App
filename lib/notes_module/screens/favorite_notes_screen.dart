import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/notes_module/functions/note_function.dart';
import 'package:doit_app/notes_module/widgets/empty_state_widget.dart';
import 'package:doit_app/notes_module/widgets/note_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoriteNotesScreen extends StatefulWidget {
  final String? searchQuery;

  const FavoriteNotesScreen({super.key, this.searchQuery});

  @override
  State<FavoriteNotesScreen> createState() => _FavoriteNotesScreenState();
}

class _FavoriteNotesScreenState extends State<FavoriteNotesScreen> {
  late final Box<NoteModel> noteBox;

  @override
  void initState() {
    super.initState();
    noteBox = Hive.box<NoteModel>('noteBox');
  }

  List<Map<String, dynamic>> _filterNotes(List<Map<String, dynamic>> notes) {
    if (widget.searchQuery == null || widget.searchQuery!.isEmpty) {
      return notes;
    }

    return notes.where((noteData) {
      final note = noteData['note'] as NoteModel;
      final title = note.title.toLowerCase();
      final content = note.content.toLowerCase();
      final query = widget.searchQuery!.toLowerCase();

      return title.contains(query) || content.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: NoteDB.getFavoriteNotesForCurrentUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final allNotes = snapshot.data ?? [];
        final filteredNotes = _filterNotes(allNotes);

        if (allNotes.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.favorite_border,
            title: "No Favorite Notes",
            subtitle: "Mark notes as favorite to see them here",
          );
        }

        if (filteredNotes.isEmpty &&
            widget.searchQuery != null &&
            widget.searchQuery!.isNotEmpty) {
          return const EmptyStateWidget(
            icon: Icons.search_off,
            title: "No Results Found",
            subtitle: "Try searching with different keywords",
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredNotes.length,
          itemBuilder: (context, noteIndex) {
            final index = filteredNotes[noteIndex]['index'] as int;
            final note = filteredNotes[noteIndex]['note'] as NoteModel;

            return NoteCardWidget(
              noteIndex: index,
              note: note,
              onUpdate: () {
                if (mounted) setState(() {});
              },
              searchQuery: widget.searchQuery,
            );
          },
        );
      },
    );
  }
}
