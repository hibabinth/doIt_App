// import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/task_module/function/task_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// class TaskBottomSheet {
//   static final titleController = TextEditingController();
//   static final descController = TextEditingController();
//   static bool isFavorite = false;
//   static bool isRepeating = false;
//   static String? selectedCategory;
//   static DateTime? scheduledDate;
//   static DateTime? reminderTime;

//   static final List<String> categories = [
//     'Personal',
//     'Work',
//     'Shopping',
//     'Health',
//     'Finance',
//     'Education',
//     'Other',
//   ];

//   static Future<void> showAddTaskSheet(
//     BuildContext context, {
//     int? editIndex,
//     required Box<TaskModel> taskBox,
//   }) async {
//     if (editIndex != null) {
//       final task = taskBox.getAt(editIndex)!;
//       titleController.text = task.title;
//       descController.text = task.description ?? ''; // ✅ null-safe
//       isFavorite = task.isFavorite;
//       scheduledDate = task.scheduledDate;
//     } else {
//       titleController.clear();
//       descController.clear();
//       isFavorite = false;
//       isRepeating = false;
//       selectedCategory = null;
//       scheduledDate = null;
//       reminderTime = null;
//     }

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) => StatefulBuilder(
//         builder: (BuildContext context, StateSetter setModalState) {
//           return Padding(
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(context).viewInsets.bottom,
//               left: 20,
//               right: 20,
//               top: 20,
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Handle bar
//                   Center(
//                     child: Container(
//                       height: 5,
//                       width: 50,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[300],
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       margin: const EdgeInsets.only(bottom: 20),
//                     ),
//                   ),

//                   Text(
//                     editIndex != null ? 'Edit Task' : 'Create New Task',
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Color.fromARGB(255, 221, 83, 104),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   TextFormField(
//                     controller: titleController,
//                     decoration: InputDecoration(
//                       labelText: "Enter Task",
//                       prefixIcon: const Icon(
//                         Icons.task_alt,
//                         color: Color(0xFFFFA7A7),
//                       ),
//                       labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(color: Color(0xFFFFA7A7)),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Color.fromARGB(255, 221, 83, 104),
//                           width: 2,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 12),

//                   TextFormField(
//                     maxLines: 3,
//                     controller: descController,
//                     decoration: InputDecoration(
//                       labelText: "Description (optional)",
//                       prefixIcon: const Icon(
//                         Icons.description,
//                         color: Color(0xFFFFA7A7),
//                       ),
//                       labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(color: Color(0xFFFFA7A7)),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Color.fromARGB(255, 221, 83, 104),
//                           width: 2,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 16),

//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(color: const Color(0xFFFFA7A7)),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     child: DropdownButtonHideUnderline(
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: const Row(
//                           children: [
//                             Icon(Icons.category, color: Color(0xFFFFA7A7)),
//                             SizedBox(width: 12),
//                             Text(
//                               'Select Category',
//                               style: TextStyle(color: Color(0xFFFFA7A7)),
//                             ),
//                           ],
//                         ),
//                         value: selectedCategory,
//                         icon: const Icon(
//                           Icons.arrow_drop_down,
//                           color: Color(0xFFFFA7A7),
//                         ),
//                         items: categories.map((String category) {
//                           return DropdownMenuItem<String>(
//                             value: category,
//                             child: Text(
//                               category,
//                               style: const TextStyle(
//                                 color: Color.fromARGB(255, 221, 83, 104),
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                         onChanged: (String? newValue) {
//                           setModalState(() {
//                             selectedCategory = newValue;
//                           });
//                         },
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Icons row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _buildActionIcon(
//                         icon: isFavorite
//                             ? Icons.favorite
//                             : Icons.favorite_border,
//                         label: 'Favorite',
//                         isActive: isFavorite,
//                         onTap: () {
//                           setModalState(() => isFavorite = !isFavorite);
//                         },
//                       ),
//                       _buildActionIcon(
//                         icon: Icons.repeat,
//                         label: 'Repeat',
//                         isActive: isRepeating,
//                         onTap: () {
//                           setModalState(() => isRepeating = !isRepeating);
//                         },
//                       ),
//                       _buildActionIcon(
//                         icon: Icons.calendar_month,
//                         label: scheduledDate != null
//                             ? '${scheduledDate!.day}/${scheduledDate!.month}'
//                             : 'Schedule',
//                         isActive: scheduledDate != null,
//                         onTap: () async {
//                           final DateTime? picked = await showDatePicker(
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime.now(),
//                             lastDate: DateTime(2100),
//                           );
//                           if (picked != null) {
//                             setModalState(() => scheduledDate = picked);
//                           }
//                         },
//                       ),
//                       _buildActionIcon(
//                         icon: Icons.notifications_outlined,
//                         label: reminderTime != null
//                             ? '${reminderTime!.hour}:${reminderTime!.minute.toString().padLeft(2, '0')}'
//                             : 'Reminder',
//                         isActive: reminderTime != null,
//                         onTap: () async {
//                           final TimeOfDay? picked = await showTimePicker(
//                             context: context,
//                             initialTime: TimeOfDay.now(),
//                           );
//                           if (picked != null) {
//                             setModalState(() {
//                               reminderTime = DateTime(
//                                 DateTime.now().year,
//                                 DateTime.now().month,
//                                 DateTime.now().day,
//                                 picked.hour,
//                                 picked.minute,
//                               );
//                             });
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 24),

//                   // Submit button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: () async {
//                         if (titleController.text.trim().isEmpty) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text("Please enter a task title"),
//                             ),
//                           );
//                           return;
//                         }

//                         final currentUserId =
//                             await DBFunction.getCurrentUserId();

//                         if (currentUserId == null) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text("Please login first")),
//                           );
//                           return;
//                         }

//                         try {
//                           if (editIndex != null) {
//                             final task = taskBox.getAt(editIndex)!;

//                             // Ensure correct ownership
//                             if (task.userId != currentUserId) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text(
//                                     "You cannot edit another user's task",
//                                   ),
//                                 ),
//                               );
//                               return;
//                             }

//                             task
//                               ..title = titleController.text.trim()
//                               ..description = descController.text.trim()
//                               ..isFavorite = isFavorite
//                               ..scheduledDate = scheduledDate;
//                             await task.save();
//                           } else {
//                             final newTask = TaskModel(
//                               title: titleController.text.trim(),
//                               description: descController.text.trim().isEmpty
//                                   ? null
//                                   : descController.text.trim(),
//                               isFavorite: isFavorite,
//                               userId: currentUserId,
//                               scheduledDate: scheduledDate,
//                             );
//                             await TaskDB.addTask(newTask);
//                           }

//                           titleController.clear();
//                           descController.clear();
//                           Navigator.pop(context);
//                         } catch (e) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(content: Text("Error: ${e.toString()}")),
//                           );
//                         }
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color.fromARGB(
//                           255,
//                           221,
//                           83,
//                           104,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                       ),
//                       child: Text(
//                         editIndex != null ? "Update Task" : "Create Task",
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   static Widget _buildActionIcon({
//     required IconData icon,
//     required String label,
//     required bool isActive,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             width: 56,
//             height: 56,
//             decoration: BoxDecoration(
//               color: isActive
//                   ? const Color.fromARGB(255, 221, 83, 104)
//                   : const Color(0xFFFFA7A7).withOpacity(0.2),
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(
//                 color: isActive
//                     ? const Color.fromARGB(255, 221, 83, 104)
//                     : const Color(0xFFFFA7A7).withOpacity(0.3),
//                 width: 1.5,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color: isActive ? Colors.white : const Color(0xFFFFA7A7),
//               size: 28,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11,
//               color: isActive
//                   ? const Color.fromARGB(255, 221, 83, 104)
//                   : Colors.grey[600],
//               fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
