// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/notes_module/favorite_notes_screen.dart';
// import 'package:doit_app/notes_module/note_detail_screen.dart';
// import 'package:doit_app/notes_module/create_notes_screen.dart';
// import 'package:doit_app/notes_module/functions/note_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:intl/intl.dart';

// class NotesHomePage extends StatefulWidget {
//   const NotesHomePage({super.key});

//   @override
//   State<NotesHomePage> createState() => _NotesHomePageState();
// }

// class _NotesHomePageState extends State<NotesHomePage>
//     with SingleTickerProviderStateMixin {
//   late final Box<NoteModel> noteBox;
//   late final TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     noteBox = Hive.box<NoteModel>('noteBox');
//     _tabController = TabController(length: 2, vsync: this);
//     _tabController.addListener(() {
//       if (mounted) setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   Future<void> _showDeleteConfirmation(
//     BuildContext context,
//     int index,
//     String title,
//   ) async {
//     if (!mounted) return;
//     await showDialog<void>(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Row(
//             children: [
//               Icon(
//                 Icons.warning_amber_rounded,
//                 color: Color.fromARGB(255, 221, 83, 104),
//               ),
//               SizedBox(width: 8),
//               Text('Delete Note'),
//             ],
//           ),
//           content: Text('Are you sure you want to delete "$title"?'),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 await NoteDB.deleteNote(index);
//                 if (!mounted) return;
//                 Navigator.of(context).pop();
//                 setState(() {});
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text('$title deleted'),
//                     backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//                     duration: const Duration(seconds: 2),
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: const Text(
//                 'Delete',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   Widget _buildNotesView() {
//     return FutureBuilder<List<Map<String, dynamic>>>(
//       future: NoteDB.getNotesForCurrentUser(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         final notes = snapshot.data ?? [];
//         if (notes.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.note_outlined, size: 80, color: Colors.grey[300]),
//                 const SizedBox(height: 16),
//                 Text(
//                   "No Notes Yet",
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.grey[600],
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Tap the + button to create a note",
//                   style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//                 ),
//               ],
//             ),
//           );
//         }

//         return ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: notes.length,
//           itemBuilder: (context, noteIndex) {
//             final index = notes[noteIndex]['index'] as int;
//             final note = notes[noteIndex]['note'] as NoteModel;

//             final title = note.title.trim().isNotEmpty
//                 ? note.title
//                 : 'Untitled Note';
//             final content = note.content.trim();
//             final dateToShow = note.updatedAt ?? note.createdAt;
//             final dateString = DateFormat(
//               'MMM dd, yyyy • h:mm a',
//             ).format(dateToShow);

//             return GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => NoteDetailScreen(noteIndex: index),
//                   ),
//                 ).then((_) {
//                   if (mounted) setState(() {});
//                 });
//               },
//               child: Container(
//                 margin: const EdgeInsets.only(bottom: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: const Color(0xFFFFA7A7).withOpacity(0.15),
//                       blurRadius: 8,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                   border: Border.all(
//                     color: note.isFavorite
//                         ? const Color.fromARGB(255, 221, 83, 104)
//                         : Colors.transparent,
//                     width: 2,
//                   ),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               title,
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color.fromARGB(255, 221, 83, 104),
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               IconButton(
//                                 icon: Icon(
//                                   note.isFavorite
//                                       ? Icons.favorite
//                                       : Icons.favorite_border,
//                                   color: note.isFavorite
//                                       ? const Color.fromARGB(255, 221, 83, 104)
//                                       : const Color(0xFFFFA7A7),
//                                   size: 22,
//                                 ),
//                                 onPressed: () async {
//                                   await NoteDB.toggleFavorite(index);
//                                   if (mounted) setState(() {});
//                                 },
//                               ),
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.edit_outlined,
//                                   color: Color(0xFFFFA7A7),
//                                   size: 22,
//                                 ),
//                                 onPressed: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           CreateNoteScreen(editIndex: index),
//                                     ),
//                                   ).then((_) {
//                                     if (mounted) setState(() {});
//                                   });
//                                 },
//                               ),
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.delete_outline,
//                                   color: Colors.red,
//                                   size: 22,
//                                 ),
//                                 onPressed: () {
//                                   _showDeleteConfirmation(
//                                     context,
//                                     index,
//                                     title,
//                                   );
//                                 },
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       if (content.isNotEmpty) ...[
//                         const SizedBox(height: 8),
//                         Text(
//                           content,
//                           maxLines: 3,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontSize: 13,
//                             color: Colors.grey[600],
//                             height: 1.4,
//                           ),
//                         ),
//                       ],
//                       const SizedBox(height: 12),
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.access_time,
//                             size: 14,
//                             color: Colors.grey[400],
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             dateString,
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.menu, color: Color(0xFFFFA7A7)),
//           onPressed: () {},
//         ),
//         title: const Text(
//           'My Notes',
//           style: TextStyle(
//             color: Color(0xFFFFA7A7),
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.search, color: Color(0xFFFFA7A7)),
//             onPressed: () {},
//           ),
//         ],
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(60),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//             child: Container(
//               height: 44,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: TabBar(
//                 controller: _tabController,
//                 indicator: BoxDecoration(
//                   color: const Color.fromARGB(255, 221, 83, 104),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.white, width: 1),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 4,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 labelColor: Colors.white,
//                 unselectedLabelColor: const Color(0xFFFFA7A7),
//                 labelStyle: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.w500,
//                 ),
//                 indicatorSize: TabBarIndicatorSize.tab,
//                 dividerColor: Colors.transparent,
//                 tabs: const [
//                   Tab(icon: Icon(Icons.note, size: 18), text: "All Notes"),
//                   Tab(
//                     icon: Icon(Icons.favorite_outlined, size: 18),
//                     text: "Favorites",
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [_buildNotesView(), const FavoriteNotesScreen()],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const CreateNoteScreen()),
//           ).then((_) {
//             if (mounted) setState(() {});
//           });
//         },
//         backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//         foregroundColor: Colors.white,
//         elevation: 6,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
