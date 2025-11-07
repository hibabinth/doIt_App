// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/event_module/event_bottom_sheet.dart';
// import 'package:doit_app/event_module/event_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:intl/intl.dart';

// class EventWeekView extends StatefulWidget {
//   final DateTime selectedDate;
//   final Function(DateTime)? onDateChanged;

//   const EventWeekView({
//     super.key,
//     required this.selectedDate,
//     this.onDateChanged,
//   });

//   @override
//   State<EventWeekView> createState() => _EventWeekViewState();
// }

// class _EventWeekViewState extends State<EventWeekView> {
//   late final Box<EventModel> eventBox;
//   late DateTime currentWeekStart;

//   @override
//   void initState() {
//     super.initState();
//     eventBox = Hive.box<EventModel>('eventBox');
//     currentWeekStart = _getWeekStart(widget.selectedDate);
//   }

//   @override
//   void didUpdateWidget(EventWeekView oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.selectedDate != widget.selectedDate) {
//       setState(() {
//         currentWeekStart = _getWeekStart(widget.selectedDate);
//       });
//     }
//   }

//   DateTime _getWeekStart(DateTime date) {
//     return date.subtract(Duration(days: date.weekday % 7));
//   }

//   void _changeWeek(int weeks) {
//     setState(() {
//       currentWeekStart = currentWeekStart.add(Duration(days: weeks * 7));
//     });
//     widget.onDateChanged?.call(currentWeekStart);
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
//     final weekEnd = currentWeekStart.add(const Duration(days: 6));

//     return Column(
//       children: [
//         // Week Navigation Header
//         Container(
//           color: Colors.white,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.chevron_left, color: Color(0xFFFFA7A7)),
//                 onPressed: () => _changeWeek(-1),
//               ),
//               Expanded(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 8),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[50],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     '${DateFormat('MMM dd').format(currentWeekStart)} - ${DateFormat('MMM dd, yyyy').format(weekEnd)}',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       color: Color.fromARGB(255, 221, 83, 104),
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.chevron_right, color: Color(0xFFFFA7A7)),
//                 onPressed: () => _changeWeek(1),
//               ),
//             ],
//           ),
//         ),

//         // Week Days with Events
//         Expanded(
//           child: FutureBuilder<Map<DateTime, List<Map<String, dynamic>>>>(
//             future: EventDB.getEventsForWeek(currentWeekStart),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               final eventsMap = snapshot.data ?? {};
//               final today = DateTime.now();
//               final todayDate = DateTime(today.year, today.month, today.day);

//               return ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: 7,
//                 itemBuilder: (context, dayIndex) {
//                   final date = currentWeekStart.add(Duration(days: dayIndex));
//                   final normalizedDate = DateTime(
//                     date.year,
//                     date.month,
//                     date.day,
//                   );
//                   final dayEvents = eventsMap[normalizedDate] ?? [];
//                   final isToday = normalizedDate.isAtSameMomentAs(todayDate);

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
//                       border: isToday
//                           ? Border.all(
//                               color: const Color.fromARGB(255, 221, 83, 104),
//                               width: 2,
//                             )
//                           : null,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Day Header
//                         Container(
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             color: isToday
//                                 ? const Color.fromARGB(255, 221, 83, 104)
//                                 : Colors.grey[50],
//                             borderRadius: const BorderRadius.only(
//                               topLeft: Radius.circular(16),
//                               topRight: Radius.circular(16),
//                             ),
//                           ),
//                           child: Row(
//                             children: [
//                               Text(
//                                 DateFormat('EEE').format(date),
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.bold,
//                                   color: isToday
//                                       ? Colors.white
//                                       : Colors.grey[700],
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Text(
//                                 DateFormat('MMM dd').format(date),
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: isToday
//                                       ? Colors.white
//                                       : Colors.grey[600],
//                                 ),
//                               ),
//                               if (isToday) ...[
//                                 const SizedBox(width: 8),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 8,
//                                     vertical: 2,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: const Text(
//                                     'Today',
//                                     style: TextStyle(
//                                       fontSize: 10,
//                                       color: Color.fromARGB(255, 221, 83, 104),
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                               const Spacer(),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: isToday
//                                       ? Colors.white.withOpacity(0.3)
//                                       : const Color(
//                                           0xFFFFA7A7,
//                                         ).withOpacity(0.2),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(
//                                   '${dayEvents.length} ${dayEvents.length == 1 ? 'event' : 'events'}',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: isToday
//                                         ? Colors.white
//                                         : const Color.fromARGB(
//                                             255,
//                                             221,
//                                             83,
//                                             104,
//                                           ),
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Events for this day
//                         if (dayEvents.isEmpty)
//                           Padding(
//                             padding: const EdgeInsets.all(16),
//                             child: Center(
//                               child: Text(
//                                 'No events',
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: Colors.grey[400],
//                                 ),
//                               ),
//                             ),
//                           )
//                         else
//                           ListView.separated(
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             padding: const EdgeInsets.all(12),
//                             itemCount: dayEvents.length,
//                             separatorBuilder: (context, index) =>
//                                 const SizedBox(height: 8),
//                             itemBuilder: (context, eventIndex) {
//                               final index =
//                                   dayEvents[eventIndex]['index'] as int;
//                               final event =
//                                   dayEvents[eventIndex]['event'] as EventModel;
//                               final title = event.title.trim().isNotEmpty
//                                   ? event.title
//                                   : 'Untitled Event';
//                               final startTime = DateFormat(
//                                 'h:mm a',
//                               ).format(event.eventStartTime);
//                               final endTime = DateFormat(
//                                 'h:mm a',
//                               ).format(event.eventEndTime);

//                               return Container(
//                                 padding: const EdgeInsets.all(12),
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey[50],
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: event.isFavorite
//                                       ? Border.all(
//                                           color: const Color.fromARGB(
//                                             255,
//                                             221,
//                                             83,
//                                             104,
//                                           ),
//                                           width: 1.5,
//                                         )
//                                       : null,
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Container(
//                                       width: 3,
//                                       height: 40,
//                                       decoration: BoxDecoration(
//                                         color: const Color.fromARGB(
//                                           255,
//                                           221,
//                                           83,
//                                           104,
//                                         ),
//                                         borderRadius: BorderRadius.circular(2),
//                                       ),
//                                     ),
//                                     const SizedBox(width: 12),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             title,
//                                             style: const TextStyle(
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                               color: Color.fromARGB(
//                                                 255,
//                                                 221,
//                                                 83,
//                                                 104,
//                                               ),
//                                             ),
//                                             maxLines: 1,
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                           const SizedBox(height: 4),
//                                           Row(
//                                             children: [
//                                               const Icon(
//                                                 Icons.access_time,
//                                                 size: 12,
//                                                 color: Colors.grey,
//                                               ),
//                                               const SizedBox(width: 4),
//                                               Text(
//                                                 '$startTime - $endTime',
//                                                 style: TextStyle(
//                                                   fontSize: 12,
//                                                   color: Colors.grey[600],
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         IconButton(
//                                           icon: Icon(
//                                             event.isFavorite
//                                                 ? Icons.favorite
//                                                 : Icons.favorite_border,
//                                             color: event.isFavorite
//                                                 ? const Color.fromARGB(
//                                                     255,
//                                                     221,
//                                                     83,
//                                                     104,
//                                                   )
//                                                 : const Color(0xFFFFA7A7),
//                                             size: 18,
//                                           ),
//                                           onPressed: () async {
//                                             await EventDB.toggleFavorite(index);
//                                             if (mounted) setState(() {});
//                                           },
//                                           padding: EdgeInsets.zero,
//                                           constraints: const BoxConstraints(),
//                                         ),
//                                         const SizedBox(width: 4),
//                                         IconButton(
//                                           icon: const Icon(
//                                             Icons.edit_outlined,
//                                             color: Color(0xFFFFA7A7),
//                                             size: 18,
//                                           ),
//                                           onPressed: () {
//                                             EventBottomSheet.showAddEventSheet(
//                                               context,
//                                               eventBox: eventBox,
//                                               editIndex: index,
//                                             ).then((_) {
//                                               if (mounted) setState(() {});
//                                             });
//                                           },
//                                           padding: EdgeInsets.zero,
//                                           constraints: const BoxConstraints(),
//                                         ),
//                                         const SizedBox(width: 4),
//                                         IconButton(
//                                           icon: const Icon(
//                                             Icons.delete_outline,
//                                             color: Colors.red,
//                                             size: 18,
//                                           ),
//                                           onPressed: () =>
//                                               _showDeleteConfirmation(
//                                                 context,
//                                                 index,
//                                                 title,
//                                               ),
//                                           padding: EdgeInsets.zero,
//                                           constraints: const BoxConstraints(),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           ),
//                       ],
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
