// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/task_module/calender_task.dart';
// import 'package:doit_app/task_module/completed_task_screen.dart';
// import 'package:doit_app/task_module/favorite_task_screen.dart';
// import 'package:doit_app/task_module/task_bottom_sheet.dart';
// import 'package:doit_app/task_module/task_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class TaskHomePage extends StatefulWidget {
//   const TaskHomePage({super.key});

//   @override
//   State<TaskHomePage> createState() => _TaskHomePageState();
// }

// class _TaskHomePageState extends State<TaskHomePage>
//     with SingleTickerProviderStateMixin {
//   late final Box<TaskModel> taskBox;
//   late final TabController _tabController;
//   String? currentUserId;

//   @override
//   void initState() {
//     super.initState();
//     taskBox = Hive.box<TaskModel>('taskBox');
//     _tabController = TabController(length: 4, vsync: this);
//     _tabController.addListener(() {
//       if (mounted) setState(() {});
//     });
//     _loadCurrentUserId();
//   }

//   Future<void> _loadCurrentUserId() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       currentUserId =
//           prefs.getString('currentUserId') ?? prefs.getString('loggedInUserId');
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

//   /// ✅ Custom tab button widget
//   Widget _buildTabButton(int index, IconData icon, String label) {
//     final isSelected = _tabController.index == index;

//     return GestureDetector(
//       onTap: () {
//         _tabController.animateTo(index);
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? const Color.fromARGB(255, 221, 83, 104)
//               : Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: isSelected
//                 ? const Color.fromARGB(255, 221, 83, 104)
//                 : const Color(0xFFFFA7A7).withOpacity(0.3),
//             width: 1.5,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               icon,
//               size: 18,
//               color: isSelected ? Colors.white : const Color(0xFFFFA7A7),
//             ),
//             const SizedBox(width: 6),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//                 color: isSelected ? Colors.white : const Color(0xFFFFA7A7),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ✅ Real-time task list using ValueListenableBuilder with responsive layout
//   Widget _buildTaskList() {
//     return ValueListenableBuilder(
//       valueListenable: taskBox.listenable(),
//       builder: (context, Box<TaskModel> box, _) {
//         if (currentUserId == null) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         final allTasks = box.values.toList();
//         final tasks = allTasks
//             .asMap()
//             .entries
//             .where((entry) {
//               final task = entry.value;
//               return task.userId == currentUserId && !task.isCompleted;
//             })
//             .map((entry) => {'index': entry.key, 'task': entry.value})
//             .toList();

//         if (tasks.isEmpty) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.task_outlined, size: 80, color: Colors.grey[300]),
//                 const SizedBox(height: 16),
//                 Text(
//                   "No Tasks Yet",
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.grey[600],
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Tap the + button to create a task",
//                   style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//                 ),
//               ],
//             ),
//           );
//         }

//         return LayoutBuilder(
//           builder: (context, constraints) {
//             // Responsive grid layout for larger screens
//             if (constraints.maxWidth > 900) {
//               return GridView.builder(
//                 padding: const EdgeInsets.all(16),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                   childAspectRatio: 2.5,
//                 ),
//                 itemCount: tasks.length,
//                 itemBuilder: (context, listIndex) {
//                   return _buildTaskCard(tasks, listIndex);
//                 },
//               );
//             } else if (constraints.maxWidth > 600) {
//               return GridView.builder(
//                 padding: const EdgeInsets.all(16),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 12,
//                   mainAxisSpacing: 12,
//                   childAspectRatio: 2.2,
//                 ),
//                 itemCount: tasks.length,
//                 itemBuilder: (context, listIndex) {
//                   return _buildTaskCard(tasks, listIndex);
//                 },
//               );
//             } else {
//               // Mobile view - list layout
//               return ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: tasks.length,
//                 itemBuilder: (context, listIndex) {
//                   return _buildTaskCard(tasks, listIndex, isList: true);
//                 },
//               );
//             }
//           },
//         );
//       },
//     );
//   }

//   /// ✅ Reusable task card widget
//   Widget _buildTaskCard(
//     List<Map<String, dynamic>> tasks,
//     int listIndex, {
//     bool isList = false,
//   }) {
//     final index = tasks[listIndex]['index'] as int;
//     final task = tasks[listIndex]['task'] as TaskModel;

//     final title = task.title.trim().isNotEmpty ? task.title : 'Untitled Task';
//     final description = task.description?.trim() ?? '';

//     return Container(
//       margin: isList ? const EdgeInsets.only(bottom: 12) : EdgeInsets.zero,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFFFFA7A7).withOpacity(0.15),
//             blurRadius: 8,
//             offset: const Offset(0, 3),
//           ),
//         ],
//         border: Border.all(
//           color: task.isFavorite
//               ? const Color.fromARGB(255, 221, 83, 104)
//               : Colors.transparent,
//           width: 2,
//         ),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             GestureDetector(
//               onTap: () async => await TaskDB.toggleComplete(index),
//               child: Container(
//                 width: 24,
//                 height: 24,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: const Color(0xFFFFA7A7), width: 2),
//                   color: task.isCompleted
//                       ? const Color(0xFFFFA7A7)
//                       : Colors.transparent,
//                 ),
//                 child: task.isCompleted
//                     ? const Icon(Icons.check, size: 14, color: Colors.white)
//                     : null,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: task.isCompleted
//                           ? Colors.grey
//                           : const Color.fromARGB(255, 221, 83, 104),
//                       decoration: task.isCompleted
//                           ? TextDecoration.lineThrough
//                           : TextDecoration.none,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   if (description.isNotEmpty) ...[
//                     const SizedBox(height: 4),
//                     Text(
//                       description,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 IconButton(
//                   icon: Icon(
//                     task.isFavorite ? Icons.favorite : Icons.favorite_border,
//                     color: task.isFavorite
//                         ? const Color.fromARGB(255, 221, 83, 104)
//                         : const Color(0xFFFFA7A7),
//                     size: 22,
//                   ),
//                   onPressed: () async {
//                     await TaskDB.toggleFavorite(index);
//                   },
//                   padding: const EdgeInsets.all(4),
//                   constraints: const BoxConstraints(),
//                 ),
//                 IconButton(
//                   icon: const Icon(
//                     Icons.edit_outlined,
//                     color: Color(0xFFFFA7A7),
//                     size: 22,
//                   ),
//                   onPressed: () {
//                     TaskBottomSheet.showAddTaskSheet(
//                       context,
//                       taskBox: taskBox,
//                       editIndex: index,
//                     );
//                   },
//                   padding: const EdgeInsets.all(4),
//                   constraints: const BoxConstraints(),
//                 ),
//                 IconButton(
//                   icon: const Icon(
//                     Icons.delete_outline,
//                     color: Colors.red,
//                     size: 22,
//                   ),
//                   onPressed: () {
//                     _showDeleteConfirmation(context, index, title);
//                   },
//                   padding: const EdgeInsets.all(4),
//                   constraints: const BoxConstraints(),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         automaticallyImplyLeading: false,
//         toolbarHeight: 60,
//         title: const Text(
//           'My Task',
//           style: TextStyle(
//             color: Color(0xFFFFA7A7),
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(60),
//           child: Container(
//             height: 60,
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               children: [
//                 _buildTabButton(0, Icons.list, "All Tasks"),
//                 const SizedBox(width: 8),
//                 _buildTabButton(1, Icons.favorite, "Favorites"),
//                 const SizedBox(width: 8),
//                 _buildTabButton(2, Icons.task, "Completed"),
//                 const SizedBox(width: 8),
//                 _buildTabButton(3, Icons.calendar_month, "Calendar"),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           final isDesktop = constraints.maxWidth > 900;
//           return Center(
//             child: Container(
//               constraints: BoxConstraints(
//                 maxWidth: isDesktop ? 1400 : double.infinity,
//               ),
//               child: TabBarView(
//                 controller: _tabController,
//                 children: [
//                   _buildTaskList(),
//                   const FavoriteTaskScreen(),
//                   const CompletedTaskScreen(searchQuery: ''),
//                   const CalenderTaskScreen(),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           TaskBottomSheet.showAddTaskSheet(context, taskBox: taskBox);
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
