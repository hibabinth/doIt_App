import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/notes_module/functions/note_function.dart';
import 'package:doit_app/notes_module/screens/create_note_screen.dart';
import 'package:doit_app/notes_module/screens/note_detail_screen.dart';
import 'package:doit_app/notes_module/utils/date_formatter.dart';
import 'package:doit_app/notes_module/utils/note_colors.dart';
import 'package:doit_app/notes_module/widgets/delete_confirmation_dialog.dart';
import 'package:flutter/material.dart';

class NoteCardWidget extends StatelessWidget {
  final int noteIndex;
  final NoteModel note;
  final VoidCallback onUpdate;
  final String? searchQuery;

  const NoteCardWidget({
    super.key,
    required this.noteIndex,
    required this.note,
    required this.onUpdate,
    this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    final title = note.title.trim().isNotEmpty ? note.title : 'Untitled Note';
    final content = note.content.trim();
    final dateToShow = note.updatedAt ?? note.createdAt;
    final dateString = DateFormatter.formatNoteDate(dateToShow);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NoteDetailScreen(noteIndex: noteIndex),
          ),
        ).then((_) => onUpdate());
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: NoteColors.lightPink.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: note.isFavorite
                ? NoteColors.primaryPink
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: NoteColors.primaryPink,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          note.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: note.isFavorite
                              ? NoteColors.primaryPink
                              : NoteColors.lightPink,
                          size: 22,
                        ),
                        onPressed: () async {
                          await NoteDB.toggleFavorite(noteIndex);
                          onUpdate();
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: NoteColors.lightPink,
                          size: 22,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CreateNoteScreen(editIndex: noteIndex),
                            ),
                          ).then((_) => onUpdate());
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: 22,
                        ),
                        onPressed: () {
                          DeleteConfirmationDialog.show(
                            context: context,
                            noteIndex: noteIndex,
                            noteTitle: title,
                            onDeleted: onUpdate,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
              if (content.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  content,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.access_time, size: 14, color: Colors.grey[400]),
                  const SizedBox(width: 4),
                  Text(
                    dateString,
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
