// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/task_module/function/task_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// class FavoriteTaskScreen extends StatefulWidget {
//   const FavoriteTaskScreen({super.key});

//   @override
//   State<FavoriteTaskScreen> createState() => _FavoriteTaskScreenState();
// }

// class _FavoriteTaskScreenState extends State<FavoriteTaskScreen> {
//   final Box<TaskModel> taskBox = Hive.box<TaskModel>('taskBox');

//   // ✅ Delete confirmation dialog
//   Future<void> _showDeleteConfirmation(
//     BuildContext context,
//     int index,
//     String title,
//   ) async {
//     return showDialog(
//       context: context,
//       builder: (BuildContext context) {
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
//               Text('Delete Task'),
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
//                 await TaskDB.deleteTask(index);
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
//     return Scaffold(
//       backgroundColor: Colors.grey[50],

//       // ✅ Only Body (Favorites list)
//       body: FutureBuilder<List<Map<String, dynamic>>>(
//         future: TaskDB.getFavoriteTasksForCurrentUser(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return _buildEmptyState();
//           }

//           final favoriteTasks = snapshot.data!;
//           return ListView.builder(
//             padding: const EdgeInsets.all(16),
//             itemCount: favoriteTasks.length,
//             itemBuilder: (context, listIndex) {
//               final index = favoriteTasks[listIndex]['index'] as int;
//               final task = favoriteTasks[listIndex]['task'] as TaskModel;

//               final description = task.description ?? '';

//               return Container(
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
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // ✅ Checkbox
//                       GestureDetector(
//                         onTap: () async {
//                           await TaskDB.toggleComplete(index);
//                           if (mounted) setState(() {});
//                         },
//                         child: Container(
//                           width: 24,
//                           height: 24,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             border: Border.all(
//                               color: const Color(0xFFFFA7A7),
//                               width: 2,
//                             ),
//                             color: Colors.transparent,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),

//                       // ✅ Task content
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               task.title.isNotEmpty
//                                   ? task.title
//                                   : 'Untitled Task',
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: Color.fromARGB(255, 221, 83, 104),
//                               ),
//                             ),
//                             if ((description).isNotEmpty) ...[
//                               const SizedBox(height: 4),
//                               Text(
//                                 description,
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ],
//                           ],
//                         ),
//                       ),

//                       // ✅ Action buttons
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           IconButton(
//                             icon: const Icon(
//                               Icons.favorite,
//                               color: Color.fromARGB(255, 221, 83, 104),
//                               size: 22,
//                             ),
//                             onPressed: () async {
//                               await TaskDB.toggleFavorite(index);
//                               if (mounted) setState(() {});
//                             },
//                           ),
//                           IconButton(
//                             icon: const Icon(
//                               Icons.delete_outline,
//                               color: Colors.red,
//                               size: 22,
//                             ),
//                             onPressed: () {
//                               _showDeleteConfirmation(
//                                 context,
//                                 index,
//                                 task.title,
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }

//   // ✅ Empty state widget
//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
//           const SizedBox(height: 16),
//           Text(
//             "No Favorite Tasks",
//             style: TextStyle(
//               fontSize: 18,
//               color: Colors.grey[600],
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             "Mark tasks as favorite to see them here",
//             style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//           ),
//         ],
//       ),
//     );
//   }
// }
