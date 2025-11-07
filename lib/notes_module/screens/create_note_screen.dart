import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:doit_app/db/db_function.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/notes_module/functions/note_function.dart';

import '../widgets/create note/create_note_app_bar.dart';
import '../widgets/create note/note_content_field.dart';
import '../widgets/create note/note_title_field.dart';
// import 'package:doit_app/notes_module/widgets/create_note_app_bar.dart';
// import 'package:doit_app/notes_module/widgets/note_title_field.dart';
// import 'package:doit_app/notes_module/widgets/note_content_field.dart';

class CreateNoteScreen extends StatefulWidget {
  final int? editIndex;

  const CreateNoteScreen({super.key, this.editIndex});

  @override
  State<CreateNoteScreen> createState() => _CreateNoteScreenState();
}

class _CreateNoteScreenState extends State<CreateNoteScreen> {
  late final Box<NoteModel> noteBox;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    noteBox = Hive.box<NoteModel>('noteBox');
    _loadNoteData();
  }

  void _loadNoteData() {
    if (widget.editIndex != null) {
      final note = noteBox.getAt(widget.editIndex!);
      if (note != null) {
        _titleController.text = note.title;
        _contentController.text = note.content;
        isFavorite = note.isFavorite;
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty && content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add a title or content'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      final currentUserId = await DBFunction.getCurrentUserId();
      if (currentUserId == null) {
        if (!mounted) return;
        Navigator.pop(context);
        return;
      }

      if (widget.editIndex == null) {
        final newNote = NoteModel(
          title: title.isNotEmpty ? title : 'Untitled Note',
          content: content,
          userId: currentUserId,
          createdAt: DateTime.now(),
        )..isFavorite = isFavorite;

        await NoteDB.addNote(newNote);
      } else {
        final existingNote = noteBox.getAt(widget.editIndex!);
        if (existingNote != null) {
          final updatedNote = NoteModel(
            title: title.isNotEmpty ? title : 'Untitled Note',
            content: content,
            userId: existingNote.userId,
            createdAt: existingNote.createdAt,
            updatedAt: DateTime.now(),
          )..isFavorite = isFavorite;

          await NoteDB.updateNote(widget.editIndex!, updatedNote);
        }
      }

      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.editIndex == null
                ? 'Note created successfully'
                : 'Note updated successfully',
          ),
          backgroundColor: const Color.fromARGB(255, 221, 83, 104),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: CreateNoteAppBar(
        isFavorite: isFavorite,
        onFavoriteToggle: () => setState(() => isFavorite = !isFavorite),
        onSave: _saveNote,
        isEdit: widget.editIndex != null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            NoteTitleField(controller: _titleController),
            const SizedBox(height: 8),
            Divider(color: Colors.grey[300]),
            const SizedBox(height: 8),
            NoteContentField(controller: _contentController),
          ],
        ),
      ),
    );
  }
}
