// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/event_module/event_bottom_sheet.dart';
// import 'package:doit_app/event_module/event_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:intl/intl.dart';

// class EventDayView extends StatefulWidget {
//   final DateTime selectedDate;
//   final Function(DateTime)? onDateChanged;

//   const EventDayView({
//     super.key,
//     required this.selectedDate,
//     this.onDateChanged,
//   });

//   @override
//   State<EventDayView> createState() => _EventDayViewState();
// }

// class _EventDayViewState extends State<EventDayView> {
//   late final Box<EventModel> eventBox;
//   late DateTime currentDate;

//   @override
//   void initState() {
//     super.initState();
//     eventBox = Hive.box<EventModel>('eventBox');
//     currentDate = widget.selectedDate;
//   }

//   @override
//   void didUpdateWidget(EventDayView oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.selectedDate != widget.selectedDate) {
//       setState(() {
//         currentDate = widget.selectedDate;
//       });
//     }
//   }

//   void _changeDate(int days) {
//     setState(() {
//       currentDate = currentDate.add(Duration(days: days));
//     });
//     widget.onDateChanged?.call(currentDate);
//   }

//   Future<void> _selectDate() async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: currentDate,
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2030),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Color.fromARGB(255, 221, 83, 104),
//               onPrimary: Colors.white,
//               surface: Colors.white,
//               onSurface: Colors.black,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null) {
//       setState(() {
//         currentDate = picked;
//       });
//       widget.onDateChanged?.call(currentDate);
//     }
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
//               Text('Delete Event'),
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
//                 await EventDB.deleteEvent(index);
//                 if (!mounted) return;
//                 Navigator.of(context).pop();
//                 setState(() {});
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text('$title deleted'),
//                     backgroundColor: const Color.fromARGB(255, 221, 83, 104),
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
//     final isToday =
//         currentDate.year == DateTime.now().year &&
//         currentDate.month == DateTime.now().month &&
//         currentDate.day == DateTime.now().day;

//     return Column(
//       children: [
//         // Date Navigation Header
//         Container(
//           color: Colors.white,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.chevron_left, color: Color(0xFFFFA7A7)),
//                 onPressed: () => _changeDate(-1),
//               ),
//               Expanded(
//                 child: GestureDetector(
//                   onTap: _selectDate,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[50],
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Column(
//                       children: [
//                         Text(
//                           DateFormat('EEEE').format(currentDate),
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: Colors.grey[600],
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           DateFormat('MMMM dd, yyyy').format(currentDate),
//                           style: const TextStyle(
//                             fontSize: 16,
//                             color: Color.fromARGB(255, 221, 83, 104),
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         if (isToday)
//                           Container(
//                             margin: const EdgeInsets.only(top: 4),
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 2,
//                             ),
//                             decoration: BoxDecoration(
//                               color: const Color.fromARGB(255, 221, 83, 104),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Text(
//                               'Today',
//                               style: TextStyle(
//                                 fontSize: 10,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.chevron_right, color: Color(0xFFFFA7A7)),
//                 onPressed: () => _changeDate(1),
//               ),
//             ],
//           ),
//         ),

//         // Events List
//         Expanded(
//           child: FutureBuilder<List<Map<String, dynamic>>>(
//             future: EventDB.getEventsForDate(currentDate),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               final events = snapshot.data ?? [];
//               if (events.isEmpty) {
//                 return Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.event_busy, size: 80, color: Colors.grey[300]),
//                       const SizedBox(height: 16),
//                       Text(
//                         "No Events",
//                         style: TextStyle(
//                           fontSize: 18,
//                           color: Colors.grey[600],
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         "Tap the + button to create an event",
//                         style: TextStyle(fontSize: 14, color: Colors.grey[400]),
//                       ),
//                     ],
//                   ),
//                 );
//               }

//               return ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: events.length,
//                 itemBuilder: (context, eventIndex) {
//                   final index = events[eventIndex]['index'] as int;
//                   final event = events[eventIndex]['event'] as EventModel;

//                   final title = event.title.trim().isNotEmpty
//                       ? event.title
//                       : 'Untitled Event';
//                   final startTime = DateFormat(
//                     'h:mm a',
//                   ).format(event.eventStartTime);
//                   final endTime = DateFormat(
//                     'h:mm a',
//                   ).format(event.eventEndTime);

//                   return Container(
//                     margin: const EdgeInsets.only(bottom: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: const Color(0xFFFFA7A7).withOpacity(0.15),
//                           blurRadius: 8,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                       border: Border.all(
//                         color: event.isFavorite
//                             ? const Color.fromARGB(255, 221, 83, 104)
//                             : Colors.transparent,
//                         width: 2,
//                       ),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 width: 4,
//                                 height: 50,
//                                 decoration: BoxDecoration(
//                                   color: const Color.fromARGB(
//                                     255,
//                                     221,
//                                     83,
//                                     104,
//                                   ),
//                                   borderRadius: BorderRadius.circular(2),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       title,
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                         color: Color.fromARGB(
//                                           255,
//                                           221,
//                                           83,
//                                           104,
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       children: [
//                                         const Icon(
//                                           Icons.access_time,
//                                           size: 14,
//                                           color: Colors.grey,
//                                         ),
//                                         const SizedBox(width: 4),
//                                         Text(
//                                           '$startTime - $endTime',
//                                           style: TextStyle(
//                                             fontSize: 13,
//                                             color: Colors.grey[600],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   IconButton(
//                                     icon: Icon(
//                                       event.isFavorite
//                                           ? Icons.favorite
//                                           : Icons.favorite_border,
//                                       color: event.isFavorite
//                                           ? const Color.fromARGB(
//                                               255,
//                                               221,
//                                               83,
//                                               104,
//                                             )
//                                           : const Color(0xFFFFA7A7),
//                                       size: 22,
//                                     ),
//                                     onPressed: () async {
//                                       await EventDB.toggleFavorite(index);
//                                       if (mounted) setState(() {});
//                                     },
//                                   ),
//                                   IconButton(
//                                     icon: const Icon(
//                                       Icons.edit_outlined,
//                                       color: Color(0xFFFFA7A7),
//                                       size: 22,
//                                     ),
//                                     onPressed: () {
//                                       EventBottomSheet.showAddEventSheet(
//                                         context,
//                                         eventBox: eventBox,
//                                         editIndex: index,
//                                       ).then((_) {
//                                         if (mounted) setState(() {});
//                                       });
//                                     },
//                                   ),
//                                   IconButton(
//                                     icon: const Icon(
//                                       Icons.delete_outline,
//                                       color: Colors.red,
//                                       size: 22,
//                                     ),
//                                     onPressed: () => _showDeleteConfirmation(
//                                       context,
//                                       index,
//                                       title,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                           if (event.description != null &&
//                               event.description!.isNotEmpty) ...[
//                             const SizedBox(height: 8),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 16),
//                               child: Text(
//                                 event.description!,
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ),
//                           ],
//                           if (event.location != null &&
//                               event.location!.isNotEmpty) ...[
//                             const SizedBox(height: 8),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 16),
//                               child: Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.location_on_outlined,
//                                     size: 14,
//                                     color: Colors.grey,
//                                   ),
//                                   const SizedBox(width: 4),
//                                   Expanded(
//                                     child: Text(
//                                       event.location!,
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.grey[600],
//                                       ),
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
