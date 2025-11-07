import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/notes_module/screens/create_note_screen.dart';
import 'package:doit_app/notes_module/screens/note_detail_screen.dart';
import 'package:doit_app/notes_module/functions/note_function.dart';

class FavoriteNoteCard extends StatelessWidget {
  final NoteModel note;
  final int index;
  final VoidCallback onDelete;
  final VoidCallback onChanged;

  const FavoriteNoteCard({
    super.key,
    required this.note,
    required this.index,
    required this.onDelete,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final title = note.title.trim().isNotEmpty ? note.title : 'Untitled Note';
    final content = note.content.trim();
    final dateToShow = note.updatedAt ?? note.createdAt;
    final dateString = DateFormat('MMM dd, yyyy • h:mm a').format(dateToShow);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NoteDetailScreen(noteIndex: index),
          ),
        ).then((_) => onChanged());
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFA7A7).withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: const Color.fromARGB(255, 221, 83, 104),
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title + action icons
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 221, 83, 104),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.favorite,
                          color: Color.fromARGB(255, 221, 83, 104),
                          size: 22,
                        ),
                        onPressed: () async {
                          await NoteDB.toggleFavorite(index);
                          onChanged();
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: Color(0xFFFFA7A7),
                          size: 22,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CreateNoteScreen(editIndex: index),
                            ),
                          ).then((_) => onChanged());
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: 22,
                        ),
                        onPressed: onDelete,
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
