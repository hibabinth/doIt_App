// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/list_module/list_bottom_sheet.dart';
// import 'package:doit_app/list_module/list_detail_screen.dart';
// import 'package:doit_app/list_module/list_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// class FavoriteListScreen extends StatefulWidget {
//   const FavoriteListScreen({super.key});

//   @override
//   State<FavoriteListScreen> createState() => _FavoriteListScreenState();
// }

// class _FavoriteListScreenState extends State<FavoriteListScreen> {
//   late final Box<ListModel> listBox;

//   @override
//   void initState() {
//     super.initState();
//     listBox = Hive.box<ListModel>('listBox');
//   }

//   /// ✅ Delete confirmation dialog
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
//               Text('Delete List'),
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
//                 await ListDB.deleteList(index);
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
//       future: ListDB.getFavoriteListsForCurrentUser(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         final lists = snapshot.data ?? [];
//         if (lists.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
//                 const SizedBox(height: 16),
//                 Text(
//                   "No Favorite Lists",
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.grey[600],
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Mark lists as favorite to see them here",
//                   style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//                 ),
//               ],
//             ),
//           );
//         }

//         return ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: lists.length,
//           itemBuilder: (context, listIndex) {
//             final index = lists[listIndex]['index'] as int;
//             final list = lists[listIndex]['list'] as ListModel;

//             final title = list.title.trim().isNotEmpty
//                 ? list.title
//                 : 'Untitled List';
//             final description = list.description?.trim() ?? '';
//             final completedCount = list.items
//                 .where((item) => item.isCompleted)
//                 .length;
//             final totalCount = list.items.length;

//             return GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => ListDetailScreen(listIndex: index),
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
//                                   await ListDB.toggleFavorite(index);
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
//                                   ListBottomSheet.showAddListSheet(
//                                     context,
//                                     listBox: listBox,
//                                     editIndex: index,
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
//                       if (description.isNotEmpty) ...[
//                         const SizedBox(height: 4),
//                         Text(
//                           description,
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontSize: 13,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                       ],
//                       const SizedBox(height: 12),
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.checklist_rounded,
//                             size: 16,
//                             color: Colors.grey[400],
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             '$completedCount / $totalCount items completed',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                           const Spacer(),
//                           Container(
//                             width: 60,
//                             height: 6,
//                             decoration: BoxDecoration(
//                               color: Colors.grey[200],
//                               borderRadius: BorderRadius.circular(3),
//                             ),
//                             child: FractionallySizedBox(
//                               alignment: Alignment.centerLeft,
//                               widthFactor: totalCount > 0
//                                   ? completedCount / totalCount
//                                   : 0,
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   color: const Color.fromARGB(
//                                     255,
//                                     221,
//                                     83,
//                                     104,
//                                   ),
//                                   borderRadius: BorderRadius.circular(3),
//                                 ),
//                               ),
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
