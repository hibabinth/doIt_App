// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/list_module/list_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// class ListDetailScreen extends StatefulWidget {
//   final int listIndex;

//   const ListDetailScreen({super.key, required this.listIndex});

//   @override
//   State<ListDetailScreen> createState() => _ListDetailScreenState();
// }

// class _ListDetailScreenState extends State<ListDetailScreen> {
//   late final Box<ListModel> listBox;
//   final TextEditingController _itemController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     listBox = Hive.box<ListModel>('listBox');
//   }

//   @override
//   void dispose() {
//     _itemController.dispose();
//     super.dispose();
//   }

//   Future<void> _addListItem() async {
//     final content = _itemController.text.trim();
//     if (content.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter item content'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     try {
//       final list = listBox.getAt(widget.listIndex);
//       if (list != null) {
//         final newItem = ListItemModel(content: content);
//         list.items.add(newItem);
//         await list.save();
//         _itemController.clear();
//         setState(() {});
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Error: ${e.toString()}'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   Future<void> _showDeleteItemConfirmation(
//     int itemIndex,
//     String content,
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
//               Text('Delete Item'),
//             ],
//           ),
//           content: Text('Are you sure you want to delete "$content"?'),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 await ListDB.deleteListItem(widget.listIndex, itemIndex);
//                 if (!mounted) return;
//                 Navigator.of(context).pop();
//                 setState(() {});
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('Item deleted'),
//                     backgroundColor: Color.fromARGB(255, 221, 83, 104),
//                     duration: Duration(seconds: 2),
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
//     final list = listBox.getAt(widget.listIndex);

//     if (list == null) {
//       return Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Color(0xFFFFA7A7)),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         body: const Center(child: Text('List not found')),
//       );
//     }

//     final completedCount = list.items.where((item) => item.isCompleted).length;
//     final totalCount = list.items.length;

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
//           list.title,
//           style: const TextStyle(
//             color: Color.fromARGB(255, 221, 83, 104),
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // Progress indicator
//           Container(
//             color: Colors.white,
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 if (list.description != null && list.description!.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: Text(
//                       list.description!,
//                       style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.checklist_rounded,
//                       size: 20,
//                       color: Colors.grey[400],
//                     ),
//                     const SizedBox(width: 8),
//                     Text(
//                       '$completedCount / $totalCount items completed',
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey[600],
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const Spacer(),
//                     Text(
//                       totalCount > 0
//                           ? '${((completedCount / totalCount) * 100).toStringAsFixed(0)}%'
//                           : '0%',
//                       style: const TextStyle(
//                         fontSize: 14,
//                         color: Color.fromARGB(255, 221, 83, 104),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(4),
//                   child: LinearProgressIndicator(
//                     value: totalCount > 0 ? completedCount / totalCount : 0,
//                     backgroundColor: Colors.grey[200],
//                     color: const Color.fromARGB(255, 221, 83, 104),
//                     minHeight: 8,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // List items
//           Expanded(
//             child: list.items.isEmpty
//                 ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.checklist,
//                           size: 80,
//                           color: Colors.grey[300],
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           "No Items Yet",
//                           style: TextStyle(
//                             fontSize: 18,
//                             color: Colors.grey[600],
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           "Add your first item below",
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey[400],
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 : ListView.builder(
//                     padding: const EdgeInsets.all(16),
//                     itemCount: list.items.length,
//                     itemBuilder: (context, index) {
//                       final item = list.items[index];
//                       return Container(
//                         margin: const EdgeInsets.only(bottom: 8),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             BoxShadow(
//                               color: const Color(0xFFFFA7A7).withOpacity(0.1),
//                               blurRadius: 4,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: ListTile(
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 4,
//                           ),
//                           leading: GestureDetector(
//                             onTap: () async {
//                               await ListDB.toggleListItemComplete(
//                                 widget.listIndex,
//                                 index,
//                               );
//                               setState(() {});
//                             },
//                             child: Container(
//                               width: 24,
//                               height: 24,
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 border: Border.all(
//                                   color: const Color(0xFFFFA7A7),
//                                   width: 2,
//                                 ),
//                                 color: item.isCompleted
//                                     ? const Color(0xFFFFA7A7)
//                                     : Colors.transparent,
//                               ),
//                               child: item.isCompleted
//                                   ? const Icon(
//                                       Icons.check,
//                                       size: 14,
//                                       color: Colors.white,
//                                     )
//                                   : null,
//                             ),
//                           ),
//                           title: Text(
//                             item.content,
//                             style: TextStyle(
//                               fontSize: 15,
//                               color: item.isCompleted
//                                   ? Colors.grey
//                                   : Colors.black87,
//                               decoration: item.isCompleted
//                                   ? TextDecoration.lineThrough
//                                   : TextDecoration.none,
//                             ),
//                           ),
//                           trailing: IconButton(
//                             icon: const Icon(
//                               Icons.delete_outline,
//                               color: Colors.red,
//                               size: 20,
//                             ),
//                             onPressed: () {
//                               _showDeleteItemConfirmation(index, item.content);
//                             },
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),

//           // Add item input
//           Container(
//             color: Colors.white,
//             padding: EdgeInsets.only(
//               left: 16,
//               right: 16,
//               top: 12,
//               bottom: MediaQuery.of(context).viewInsets.bottom + 12,
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _itemController,
//                     decoration: InputDecoration(
//                       hintText: 'Add new item...',
//                       filled: true,
//                       fillColor: Colors.grey[50],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Color.fromARGB(255, 221, 83, 104),
//                           width: 2,
//                         ),
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                     ),
//                     onSubmitted: (_) => _addListItem(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 FloatingActionButton(
//                   onPressed: _addListItem,
//                   backgroundColor: const Color.fromARGB(255, 221, 83, 104),
//                   mini: true,
//                   elevation: 2,
//                   child: const Icon(Icons.add, color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
