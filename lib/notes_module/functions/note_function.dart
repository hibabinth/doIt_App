import 'package:doit_app/db/db_function.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:hive/hive.dart';

class NoteDB {
  static final Box<NoteModel> _noteBox = Hive.box<NoteModel>('noteBox');

  // Add note with user validation
  static Future<void> addNote(NoteModel note) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    if (note.userId != currentUserId) {
      note.userId = currentUserId;
    }

    await _noteBox.add(note);
  }

  // Get ALL notes for current user
  static Future<List<Map<String, dynamic>>> getNotesForCurrentUser() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> notes = [];
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null && note.userId == currentUserId) {
        notes.add({'index': i, 'note': note});
      }
    }

    // Sort by updated date (most recent first)
    notes.sort((a, b) {
      final noteA = a['note'] as NoteModel;
      final noteB = b['note'] as NoteModel;
      final dateA = noteA.updatedAt ?? noteA.createdAt;
      final dateB = noteB.updatedAt ?? noteB.createdAt;
      return dateB.compareTo(dateA);
    });

    return notes;
  }

  // Get FAVORITE notes for current user
  static Future<List<Map<String, dynamic>>>
  getFavoriteNotesForCurrentUser() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> notes = [];
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null && note.userId == currentUserId && note.isFavorite) {
        notes.add({'index': i, 'note': note});
      }
    }

    // Sort by updated date (most recent first)
    notes.sort((a, b) {
      final noteA = a['note'] as NoteModel;
      final noteB = b['note'] as NoteModel;
      final dateA = noteA.updatedAt ?? noteA.createdAt;
      final dateB = noteB.updatedAt ?? noteB.createdAt;
      return dateB.compareTo(dateA);
    });

    return notes;
  }

  // Delete note with user validation
  static Future<void> deleteNote(int index) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null && note.userId != currentUserId) {
      throw Exception('Unauthorized: Cannot delete another user\'s note');
    }

    await _noteBox.deleteAt(index);
  }

  // Toggle favorite with user validation
  static Future<void> toggleFavorite(int index) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null) {
      if (note.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s note');
      }
      note.isFavorite = !note.isFavorite;
      note.updatedAt = DateTime.now();
      await note.save();
    }
  }

  // Update note with user validation
  static Future<void> updateNote(int index, NoteModel updatedNote) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final existingNote = _noteBox.getAt(index);
    if (existingNote != null && existingNote.userId != currentUserId) {
      throw Exception('Unauthorized: Cannot edit another user\'s note');
    }

    updatedNote.userId = currentUserId;
    updatedNote.updatedAt = DateTime.now();
    await _noteBox.putAt(index, updatedNote);
  }

  // Search notes
  static Future<List<Map<String, dynamic>>> searchNotes(String query) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    final lowerQuery = query.toLowerCase();
    List<Map<String, dynamic>> notes = [];

    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null && note.userId == currentUserId) {
        if (note.title.toLowerCase().contains(lowerQuery) ||
            note.content.toLowerCase().contains(lowerQuery)) {
          notes.add({'index': i, 'note': note});
        }
      }
    }

    // Sort by relevance (title match first, then content match)
    notes.sort((a, b) {
      final noteA = a['note'] as NoteModel;
      final noteB = b['note'] as NoteModel;

      final titleMatchA = noteA.title.toLowerCase().contains(lowerQuery);
      final titleMatchB = noteB.title.toLowerCase().contains(lowerQuery);

      if (titleMatchA && !titleMatchB) return -1;
      if (!titleMatchA && titleMatchB) return 1;

      return noteB.updatedAt?.compareTo(noteA.updatedAt ?? noteA.createdAt) ??
          0;
    });

    return notes;
  }

  // ========== NEW METHODS FOR ENHANCED FEATURES ==========

  // Add tag to note
  static Future<void> addTag(int index, String tag) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null) {
      if (note.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s note');
      }
      if (!note.tags.contains(tag)) {
        note.tags.add(tag);
        note.updatedAt = DateTime.now();
        await note.save();
      }
    }
  }

  // Remove tag from note
  static Future<void> removeTag(int index, String tag) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null) {
      if (note.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s note');
      }
      note.tags.remove(tag);
      note.updatedAt = DateTime.now();
      await note.save();
    }
  }

  // Get notes by tag
  static Future<List<Map<String, dynamic>>> getNotesByTag(String tag) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> notes = [];
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null &&
          note.userId == currentUserId &&
          note.tags.contains(tag)) {
        notes.add({'index': i, 'note': note});
      }
    }

    // Sort by updated date (most recent first)
    notes.sort((a, b) {
      final noteA = a['note'] as NoteModel;
      final noteB = b['note'] as NoteModel;
      final dateA = noteA.updatedAt ?? noteA.createdAt;
      final dateB = noteB.updatedAt ?? noteB.createdAt;
      return dateB.compareTo(dateA);
    });

    return notes;
  }

  // Get all unique tags for current user
  static Future<List<String>> getAllTags() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    final tags = <String>{};
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null && note.userId == currentUserId) {
        tags.addAll(note.tags);
      }
    }
    return tags.toList()..sort();
  }

  // Update note color
  static Future<void> updateNoteColor(int index, int colorIndex) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null) {
      if (note.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s note');
      }
      note.colorIndex = colorIndex;
      note.updatedAt = DateTime.now();
      await note.save();
    }
  }

  // Update note font size
  static Future<void> updateFontSize(int index, double fontSize) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null) {
      if (note.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s note');
      }
      note.fontSize = fontSize;
      note.updatedAt = DateTime.now();
      await note.save();
    }
  }

  // Toggle dark mode for note
  static Future<void> toggleDarkMode(int index) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final note = _noteBox.getAt(index);
    if (note != null) {
      if (note.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s note');
      }
      note.isDarkMode = !note.isDarkMode;
      note.updatedAt = DateTime.now();
      await note.save();
    }
  }

  // Get notes by color
  static Future<List<Map<String, dynamic>>> getNotesByColor(
    int colorIndex,
  ) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> notes = [];
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null &&
          note.userId == currentUserId &&
          note.colorIndex == colorIndex) {
        notes.add({'index': i, 'note': note});
      }
    }

    // Sort by updated date (most recent first)
    notes.sort((a, b) {
      final noteA = a['note'] as NoteModel;
      final noteB = b['note'] as NoteModel;
      final dateA = noteA.updatedAt ?? noteA.createdAt;
      final dateB = noteB.updatedAt ?? noteB.createdAt;
      return dateB.compareTo(dateA);
    });

    return notes;
  }

  // Sort notes by title
  static Future<List<Map<String, dynamic>>> getNotesSortedByTitle({
    bool ascending = true,
  }) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> notes = [];
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null && note.userId == currentUserId) {
        notes.add({'index': i, 'note': note});
      }
    }

    notes.sort((a, b) {
      final noteA = a['note'] as NoteModel;
      final noteB = b['note'] as NoteModel;
      return ascending
          ? noteA.title.toLowerCase().compareTo(noteB.title.toLowerCase())
          : noteB.title.toLowerCase().compareTo(noteA.title.toLowerCase());
    });

    return notes;
  }

  // Get note count for current user
  static Future<int> getNoteCount() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return 0;

    int count = 0;
    for (int i = 0; i < _noteBox.length; i++) {
      final note = _noteBox.getAt(i);
      if (note != null && note.userId == currentUserId) {
        count++;
      }
    }
    return count;
  }
}
