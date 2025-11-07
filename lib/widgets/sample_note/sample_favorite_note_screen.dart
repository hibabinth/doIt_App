// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/notes_module/screens/create_note_screen.dart';
// import 'package:doit_app/notes_module/screens/note_detail_screen.dart';
// import 'package:doit_app/notes_module/functions/note_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:intl/intl.dart';

// class FavoriteNotesScreen extends StatefulWidget {
//   const FavoriteNotesScreen({super.key});

//   @override
//   State<FavoriteNotesScreen> createState() => _FavoriteNotesScreenState();
// }

// class _FavoriteNotesScreenState extends State<FavoriteNotesScreen> {
//   late final Box<NoteModel> noteBox;

//   @override
//   void initState() {
//     super.initState();
//     noteBox = Hive.box<NoteModel>('noteBox');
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

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Map<String, dynamic>>>(
//       future: NoteDB.getFavoriteNotesForCurrentUser(),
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
//                 Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
//                 const SizedBox(height: 16),
//                 Text(
//                   "No Favorite Notes",
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.grey[600],
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Mark notes as favorite to see them here",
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
//                     color: const Color.fromARGB(255, 221, 83, 104),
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
//                                 icon: const Icon(
//                                   Icons.favorite,
//                                   color: Color.fromARGB(255, 221, 83, 104),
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
// }
