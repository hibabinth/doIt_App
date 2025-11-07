// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class CompletedTaskScreen extends StatefulWidget {
//   const CompletedTaskScreen({super.key, required String searchQuery});

//   @override
//   State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
// }

// class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
//   String? currentUserId;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadCurrentUserId();
//   }

//   Future<void> _loadCurrentUserId() async {
//     final prefs = await SharedPreferences.getInstance();
//     final userId = prefs.getString('currentUserId');
//     print('✅ Loaded currentUserId: $userId');

//     setState(() {
//       currentUserId = userId;
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     if (currentUserId == null) {
//       return const Scaffold(
//         body: Center(
//           child: Text(
//             'No logged-in user found.\nPlease log in again.',
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 16, color: Colors.grey),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: SafeArea(
//         child: ValueListenableBuilder(
//           valueListenable: Hive.box<TaskModel>('taskBox').listenable(),
//           builder: (context, Box<TaskModel> box, _) {
//             final completedTasks =
//                 box.values
//                     .where(
//                       (task) =>
//                           task.userId == currentUserId &&
//                           task.isCompleted == true,
//                     )
//                     .toList()
//                   ..sort((a, b) => b.createdAt!.compareTo(a.createdAt!));

//             if (completedTasks.isEmpty) {
//               return const Center(
//                 child: Text(
//                   'No completed tasks yet!',
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               );
//             }

//             return ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: completedTasks.length,
//               itemBuilder: (context, index) {
//                 final task = completedTasks[index];

//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 14),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.15),
//                         spreadRadius: 2,
//                         blurRadius: 6,
//                         offset: const Offset(2, 3),
//                       ),
//                     ],
//                   ),
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.symmetric(
//                       vertical: 12,
//                       horizontal: 16,
//                     ),

//                     // ✅ Simple tick icon (no background)
//                     leading: const Icon(
//                       Icons.check,
//                       color: Color.fromARGB(255, 221, 83, 104),
//                       size: 28,
//                     ),

//                     title: Text(
//                       task.title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16,
//                         color: Color.fromARGB(255, 221, 83, 104),
//                         decoration: TextDecoration.lineThrough,
//                       ),
//                     ),

//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         if ((task.description ?? '').isNotEmpty) ...[
//                           const SizedBox(height: 6),
//                           Text(
//                             task.description ?? '',
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: 13,
//                               color: Colors.grey[700],
//                               decoration: TextDecoration.lineThrough,
//                             ),
//                           ),
//                         ],
//                         const SizedBox(height: 8),
//                         Text(
//                           'Completed on: ${task.createdAt?.toLocal().toString().split('.')[0] ?? 'Unknown'}',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[500],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
