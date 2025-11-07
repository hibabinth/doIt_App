import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/notes_module/functions/note_function.dart';
import 'package:doit_app/notes_module/screens/create_note_screen.dart';
import 'package:doit_app/notes_module/screens/favorite_notes_screen.dart';
import 'package:doit_app/notes_module/utils/note_colors.dart';
import 'package:doit_app/notes_module/widgets/empty_state_widget.dart';
import 'package:doit_app/notes_module/widgets/note_card_widget.dart';
import 'package:doit_app/notes_module/widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class NotesHomePage extends StatefulWidget {
  const NotesHomePage({super.key});

  @override
  State<NotesHomePage> createState() => _NotesHomePageState();
}

class _NotesHomePageState extends State<NotesHomePage>
    with SingleTickerProviderStateMixin {
  late final Box<NoteModel> noteBox;
  late final TabController _tabController;

  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    noteBox = Hive.box<NoteModel>('noteBox');
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchQuery = '';
        _searchController.clear();
      }
    });
  }

  List<Map<String, dynamic>> _filterNotes(List<Map<String, dynamic>> notes) {
    if (_searchQuery.isEmpty) return notes;

    return notes.where((noteData) {
      final note = noteData['note'] as NoteModel;
      final title = note.title.toLowerCase();
      final content = note.content.toLowerCase();
      final query = _searchQuery.toLowerCase();

      return title.contains(query) || content.contains(query);
    }).toList();
  }

  Widget _buildNotesView() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: NoteDB.getNotesForCurrentUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final allNotes = snapshot.data ?? [];
        final filteredNotes = _filterNotes(allNotes);

        if (allNotes.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.note_outlined,
            title: "No Notes Yet",
            subtitle: "Tap the + button to create a note",
          );
        }

        if (filteredNotes.isEmpty && _searchQuery.isNotEmpty) {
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
              searchQuery: _searchQuery,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: NoteColors.lightPink),
          onPressed: () {},
        ),
        title: _isSearching
            ? null
            : const Text(
                'My Notes',
                style: TextStyle(
                  color: NoteColors.lightPink,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: NoteColors.lightPink,
            ),
            onPressed: _toggleSearch,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(_isSearching ? 120 : 60),
          child: Column(
            children: [
              if (_isSearching)
                SearchBarWidget(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  onClear: _toggleSearch,
                ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: NoteColors.primaryPink,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: NoteColors.lightPink,
                    labelStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    tabs: const [
                      Tab(icon: Icon(Icons.note, size: 18), text: "All Notes"),
                      Tab(
                        icon: Icon(Icons.favorite_outlined, size: 18),
                        text: "Favorites",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotesView(),
          FavoriteNotesScreen(searchQuery: _searchQuery),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateNoteScreen()),
          ).then((_) {
            if (mounted) setState(() {});
          });
        },
        backgroundColor: NoteColors.primaryPink,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: const Icon(Icons.add),
      ),
    );
  }
}
