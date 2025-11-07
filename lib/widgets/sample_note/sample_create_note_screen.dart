// import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/notes_module/functions/note_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// class CreateNoteScreen extends StatefulWidget {
//   final int? editIndex;

//   const CreateNoteScreen({super.key, this.editIndex});

//   @override
//   State<CreateNoteScreen> createState() => _CreateNoteScreenState();
// }

// class _CreateNoteScreenState extends State<CreateNoteScreen> {
//   late final Box<NoteModel> noteBox;
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _contentController = TextEditingController();
//   bool isFavorite = false;

//   @override
//   void initState() {
//     super.initState();
//     noteBox = Hive.box<NoteModel>('noteBox');
//     _loadNoteData();
//   }

//   void _loadNoteData() {
//     if (widget.editIndex != null) {
//       final note = noteBox.getAt(widget.editIndex!);
//       if (note != null) {
//         _titleController.text = note.title;
//         _contentController.text = note.content;
//         isFavorite = note.isFavorite;
//         setState(() {});
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _contentController.dispose();
//     super.dispose();
//   }

//   Future<void> _saveNote() async {
//     final title = _titleController.text.trim();
//     final content = _contentController.text.trim();

//     if (title.isEmpty && content.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please add a title or content'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     try {
//       final currentUserId = await DBFunction.getCurrentUserId();
//       if (currentUserId == null) {
//         if (!mounted) return;
//         Navigator.pop(context);
//         return;
//       }

//       if (widget.editIndex == null) {
//         // Create new note
//         final newNote = NoteModel(
//           title: title.isNotEmpty ? title : 'Untitled Note',
//           content: content,
//           userId: currentUserId,
//           createdAt: DateTime.now(),
//         );
//         newNote.isFavorite = isFavorite;
//         await NoteDB.addNote(newNote);
//       } else {
//         // Update existing note
//         final existingNote = noteBox.getAt(widget.editIndex!);
//         if (existingNote != null) {
//           final updatedNote = NoteModel(
//             title: title.isNotEmpty ? title : 'Untitled Note',
//             content: content,
//             userId: existingNote.userId,
//             createdAt: existingNote.createdAt,
//             updatedAt: DateTime.now(),
//           );
//           updatedNote.isFavorite = isFavorite;
//           await NoteDB.updateNote(widget.editIndex!, updatedNote);
//         }
//       }

//       if (!mounted) return;
//       Navigator.pop(context);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             widget.editIndex == null
//                 ? 'Note created successfully'
//                 : 'Note updated successfully',
//           ),
//           backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//         ),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Color(0xFFFFA7A7)),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           widget.editIndex == null ? 'Create Note' : 'Edit Note',
//           style: const TextStyle(
//             color: Color.fromARGB(255, 221, 83, 104),
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: Icon(
//               isFavorite ? Icons.favorite : Icons.favorite_border,
//               color: isFavorite
//                   ? const Color.fromARGB(255, 221, 83, 104)
//                   : const Color(0xFFFFA7A7),
//             ),
//             onPressed: () {
//               setState(() {
//                 isFavorite = !isFavorite;
//               });
//             },
//           ),
//           IconButton(
//             icon: const Icon(
//               Icons.check,
//               color: Color.fromARGB(255, 221, 83, 104),
//             ),
//             onPressed: _saveNote,
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               // Title Field
//               TextField(
//                 controller: _titleController,
//                 style: const TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Color.fromARGB(255, 221, 83, 104),
//                 ),
//                 decoration: InputDecoration(
//                   hintText: 'Title',
//                   hintStyle: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.grey[400],
//                   ),
//                   border: InputBorder.none,
//                 ),
//                 maxLines: null,
//               ),
//               const SizedBox(height: 8),
//               Divider(color: Colors.grey[300], thickness: 1),
//               const SizedBox(height: 8),

//               // Content Field
//               TextField(
//                 controller: _contentController,
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.grey[800],
//                   height: 1.5,
//                 ),
//                 decoration: InputDecoration(
//                   hintText: 'Start typing...',
//                   hintStyle: TextStyle(fontSize: 16, color: Colors.grey[400]),
//                   border: InputBorder.none,
//                 ),
//                 maxLines: null,
//                 minLines: 15,
//                 keyboardType: TextInputType.multiline,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
