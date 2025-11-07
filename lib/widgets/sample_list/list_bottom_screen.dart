// import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/list_module/list_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';

// class ListBottomSheet {
//   static Future<void> showAddListSheet(
//     BuildContext context, {
//     required Box<ListModel> listBox,
//     int? editIndex,
//   }) async {
//     final titleController = TextEditingController();
//     final descriptionController = TextEditingController();

//     // Load existing data if editing
//     if (editIndex != null) {
//       final list = listBox.getAt(editIndex);
//       if (list != null) {
//         titleController.text = list.title;
//         descriptionController.text = list.description ?? '';
//       }
//     }

//     return showModalBottomSheet<void>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (BuildContext context) {
//         return Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//           ),
//           child: Container(
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(24),
//                 topRight: Radius.circular(24),
//               ),
//             ),
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Header
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       editIndex == null ? 'Create New List' : 'Edit List',
//                       style: const TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Color.fromARGB(255, 221, 83, 104),
//                       ),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.close, color: Colors.grey),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),

//                 // Title Field
//                 TextField(
//                   controller: titleController,
//                   style: const TextStyle(fontSize: 16),
//                   decoration: InputDecoration(
//                     labelText: 'List Title',
//                     labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                     hintText: 'Enter list title',
//                     filled: true,
//                     fillColor: Colors.grey[50],
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: const BorderSide(
//                         color: Color.fromARGB(255, 221, 83, 104),
//                         width: 2,
//                       ),
//                     ),
//                     prefixIcon: const Icon(
//                       Icons.list_alt,
//                       color: Color(0xFFFFA7A7),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Description Field
//                 TextField(
//                   controller: descriptionController,
//                   maxLines: 3,
//                   style: const TextStyle(fontSize: 14),
//                   decoration: InputDecoration(
//                     labelText: 'Description (Optional)',
//                     labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                     hintText: 'Enter list description',
//                     filled: true,
//                     fillColor: Colors.grey[50],
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: const BorderSide(
//                         color: Color.fromARGB(255, 221, 83, 104),
//                         width: 2,
//                       ),
//                     ),
//                     prefixIcon: const Icon(
//                       Icons.description_outlined,
//                       color: Color(0xFFFFA7A7),
//                     ),
//                     alignLabelWithHint: true,
//                   ),
//                 ),
//                 const SizedBox(height: 24),

//                 // Save Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: () async {
//                       final title = titleController.text.trim();
//                       if (title.isEmpty) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text('Please enter a list title'),
//                             backgroundColor: Colors.red,
//                           ),
//                         );
//                         return;
//                       }

//                       try {
//                         final currentUserId =
//                             await DBFunction.getCurrentUserId();
//                         if (currentUserId == null) {
//                           if (!context.mounted) return;
//                           Navigator.pop(context);
//                           return;
//                         }

//                         if (editIndex == null) {
//                           // Create new list
//                           final newList = ListModel(
//                             title: title,
//                             description: descriptionController.text.trim(),
//                             userId: currentUserId,
//                             items: [],
//                           );
//                           await ListDB.addList(newList);
//                         } else {
//                           // Update existing list
//                           final existingList = listBox.getAt(editIndex);
//                           if (existingList != null) {
//                             final updatedList = ListModel(
//                               title: title,
//                               description: descriptionController.text.trim(),
//                               userId: existingList.userId,
//                               items: existingList.items,
//                             );
//                             updatedList.isFavorite = existingList.isFavorite;
//                             updatedList.createdAt = existingList.createdAt;
//                             await ListDB.updateList(editIndex, updatedList);
//                           }
//                         }

//                         if (!context.mounted) return;
//                         Navigator.pop(context);
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text(
//                               editIndex == null
//                                   ? 'List created successfully'
//                                   : 'List updated successfully',
//                             ),
//                             backgroundColor: const Color.fromARGB(
//                               255,
//                               221,
//                               83,
//                               104,
//                             ),
//                           ),
//                         );
//                       } catch (e) {
//                         if (!context.mounted) return;
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('Error: ${e.toString()}'),
//                             backgroundColor: Colors.red,
//                           ),
//                         );
//                       }
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       elevation: 2,
//                     ),
//                     child: Text(
//                       editIndex == null ? 'Create List' : 'Update List',
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
