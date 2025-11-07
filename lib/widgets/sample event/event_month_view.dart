// // import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/event_module/event_bottom_sheet.dart';
// import 'package:doit_app/event_module/event_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:intl/intl.dart';

// class EventMonthView extends StatefulWidget {
//   final DateTime selectedDate;
//   final Function(DateTime)? onDateChanged;

//   const EventMonthView({
//     super.key,
//     required this.selectedDate,
//     this.onDateChanged,
//   });

//   @override
//   State<EventMonthView> createState() => _EventMonthViewState();
// }

// class _EventMonthViewState extends State<EventMonthView> {
//   late final Box<EventModel> eventBox;
//   late DateTime currentMonth;
//   DateTime? selectedDay;

//   @override
//   void initState() {
//     super.initState();
//     eventBox = Hive.box<EventModel>('eventBox');
//     currentMonth = DateTime(
//       widget.selectedDate.year,
//       widget.selectedDate.month,
//     );
//     selectedDay = widget.selectedDate;
//   }

//   @override
//   void didUpdateWidget(EventMonthView oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.selectedDate != widget.selectedDate) {
//       setState(() {
//         currentMonth = DateTime(
//           widget.selectedDate.year,
//           widget.selectedDate.month,
//         );
//         selectedDay = widget.selectedDate;
//       });
//     }
//   }

//   void _changeMonth(int months) {
//     setState(() {
//       currentMonth = DateTime(currentMonth.year, currentMonth.month + months);
//       selectedDay = null;
//     });
//     widget.onDateChanged?.call(currentMonth);
//   }

//   List<DateTime> _getDaysInMonth() {
//     final firstDay = DateTime(currentMonth.year, currentMonth.month, 1);
//     final lastDay = DateTime(currentMonth.year, currentMonth.month + 1, 0);
//     final startingWeekday = firstDay.weekday % 7;

//     List<DateTime> days = [];

//     for (int i = 0; i < startingWeekday; i++) {
//       days.add(firstDay.subtract(Duration(days: startingWeekday - i)));
//     }

//     for (int i = 1; i <= lastDay.day; i++) {
//       days.add(DateTime(currentMonth.year, currentMonth.month, i));
//     }

//     while (days.length % 7 != 0) {
//       days.add(
//         lastDay.add(
//           Duration(days: days.length - lastDay.day - startingWeekday + 1),
//         ),
//       );
//     }

//     return days;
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
//     final days = _getDaysInMonth();
//     final today = DateTime.now();
//     final todayDate = DateTime(today.year, today.month, today.day);

//     return Column(
//       children: [
//         // Month Navigation Header
//         Container(
//           color: Colors.white,
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             children: [
//               IconButton(
//                 icon: const Icon(Icons.chevron_left, color: Color(0xFFFFA7A7)),
//                 onPressed: () => _changeMonth(-1),
//               ),
//               Expanded(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 8),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[50],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     DateFormat('MMMM yyyy').format(currentMonth),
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
//                 onPressed: () => _changeMonth(1),
//               ),
//             ],
//           ),
//         ),

//         // Calendar Grid and Events
//         Expanded(
//           child: FutureBuilder<Map<DateTime, List<Map<String, dynamic>>>>(
//             future: EventDB.getEventsForMonth(
//               currentMonth.year,
//               currentMonth.month,
//             ),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               final eventsMap = snapshot.data ?? {};

//               return Column(
//                 children: [
//                   // Calendar Grid
//                   Container(
//                     color: Colors.white,
//                     padding: const EdgeInsets.all(12),
//                     child: Column(
//                       children: [
//                         // Weekday Headers
//                         Row(
//                           children:
//                               ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
//                                   .map(
//                                     (day) => Expanded(
//                                       child: Center(
//                                         child: Text(
//                                           day,
//                                           style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.bold,
//                                             color: Colors.grey[600],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   )
//                                   .toList(),
//                         ),
//                         const SizedBox(height: 8),

//                         // Calendar Days
//                         GridView.builder(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           gridDelegate:
//                               const SliverGridDelegateWithFixedCrossAxisCount(
//                                 crossAxisCount: 7,
//                                 childAspectRatio: 1,
//                               ),
//                           itemCount: days.length,
//                           itemBuilder: (context, index) {
//                             final day = days[index];
//                             final normalizedDay = DateTime(
//                               day.year,
//                               day.month,
//                               day.day,
//                             );
//                             final isCurrentMonth =
//                                 day.month == currentMonth.month;
//                             final isToday = normalizedDay.isAtSameMomentAs(
//                               todayDate,
//                             );
//                             final isSelected =
//                                 selectedDay != null &&
//                                 normalizedDay.year == selectedDay!.year &&
//                                 normalizedDay.month == selectedDay!.month &&
//                                 normalizedDay.day == selectedDay!.day;
//                             final dayEvents = eventsMap[normalizedDay] ?? [];
//                             final hasEvents = dayEvents.isNotEmpty;

//                             return GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedDay = normalizedDay;
//                                 });
//                                 widget.onDateChanged?.call(normalizedDay);
//                               },
//                               child: Container(
//                                 margin: const EdgeInsets.all(2),
//                                 decoration: BoxDecoration(
//                                   color: isSelected
//                                       ? const Color.fromARGB(255, 221, 83, 104)
//                                       : isToday
//                                       ? const Color(0xFFFFA7A7).withOpacity(0.2)
//                                       : Colors.transparent,
//                                   borderRadius: BorderRadius.circular(8),
//                                   border: isToday && !isSelected
//                                       ? Border.all(
//                                           color: const Color.fromARGB(
//                                             255,
//                                             221,
//                                             83,
//                                             104,
//                                           ),
//                                           width: 2,
//                                         )
//                                       : null,
//                                 ),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       '${day.day}',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         fontWeight: FontWeight.w600,
//                                         color: isSelected
//                                             ? Colors.white
//                                             : isCurrentMonth
//                                             ? Colors.black87
//                                             : Colors.grey[400],
//                                       ),
//                                     ),
//                                     if (hasEvents)
//                                       Container(
//                                         margin: const EdgeInsets.only(top: 2),
//                                         width: 6,
//                                         height: 6,
//                                         decoration: BoxDecoration(
//                                           color: isSelected
//                                               ? Colors.white
//                                               : const Color.fromARGB(
//                                                   255,
//                                                   221,
//                                                   83,
//                                                   104,
//                                                 ),
//                                           shape: BoxShape.circle,
//                                         ),
//                                       ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Events List for Selected Day
//                   Expanded(
//                     child: selectedDay == null
//                         ? Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   Icons.calendar_today,
//                                   size: 60,
//                                   color: Colors.grey[300],
//                                 ),
//                                 const SizedBox(height: 16),
//                                 Text(
//                                   'Select a day to view events',
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.grey[500],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )
//                         : Builder(
//                             builder: (context) {
//                               final normalizedSelected = DateTime(
//                                 selectedDay!.year,
//                                 selectedDay!.month,
//                                 selectedDay!.day,
//                               );
//                               final selectedEvents =
//                                   eventsMap[normalizedSelected] ?? [];

//                               if (selectedEvents.isEmpty) {
//                                 return Center(
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.event_busy,
//                                         size: 60,
//                                         color: Colors.grey[300],
//                                       ),
//                                       const SizedBox(height: 16),
//                                       Text(
//                                         'No events on ${DateFormat('MMM dd').format(selectedDay!)}',
//                                         style: TextStyle(
//                                           fontSize: 16,
//                                           color: Colors.grey[500],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               }

//                               return ListView.builder(
//                                 padding: const EdgeInsets.all(16),
//                                 itemCount: selectedEvents.length,
//                                 itemBuilder: (context, eventIndex) {
//                                   final index =
//                                       selectedEvents[eventIndex]['index']
//                                           as int;
//                                   final event =
//                                       selectedEvents[eventIndex]['event']
//                                           as EventModel;
//                                   final title = event.title.trim().isNotEmpty
//                                       ? event.title
//                                       : 'Untitled Event';
//                                   final startTime = DateFormat(
//                                     'h:mm a',
//                                   ).format(event.eventStartTime);
//                                   final endTime = DateFormat(
//                                     'h:mm a',
//                                   ).format(event.eventEndTime);

//                                   return Container(
//                                     margin: const EdgeInsets.only(bottom: 12),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(16),
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: const Color(
//                                             0xFFFFA7A7,
//                                           ).withOpacity(0.15),
//                                           blurRadius: 8,
//                                           offset: const Offset(0, 3),
//                                         ),
//                                       ],
//                                       border: event.isFavorite
//                                           ? Border.all(
//                                               color: const Color.fromARGB(
//                                                 255,
//                                                 221,
//                                                 83,
//                                                 104,
//                                               ),
//                                               width: 2,
//                                             )
//                                           : null,
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.all(16),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Container(
//                                                 width: 4,
//                                                 height: 50,
//                                                 decoration: BoxDecoration(
//                                                   color: const Color.fromARGB(
//                                                     255,
//                                                     221,
//                                                     83,
//                                                     104,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(2),
//                                                 ),
//                                               ),
//                                               const SizedBox(width: 12),
//                                               Expanded(
//                                                 child: Column(
//                                                   crossAxisAlignment:
//                                                       CrossAxisAlignment.start,
//                                                   children: [
//                                                     Text(
//                                                       title,
//                                                       style: const TextStyle(
//                                                         fontSize: 16,
//                                                         fontWeight:
//                                                             FontWeight.bold,
//                                                         color: Color.fromARGB(
//                                                           255,
//                                                           221,
//                                                           83,
//                                                           104,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     const SizedBox(height: 4),
//                                                     Row(
//                                                       children: [
//                                                         const Icon(
//                                                           Icons.access_time,
//                                                           size: 14,
//                                                           color: Colors.grey,
//                                                         ),
//                                                         const SizedBox(
//                                                           width: 4,
//                                                         ),
//                                                         Text(
//                                                           '$startTime - $endTime',
//                                                           style: TextStyle(
//                                                             fontSize: 13,
//                                                             color: Colors
//                                                                 .grey[600],
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                               Row(
//                                                 mainAxisSize: MainAxisSize.min,
//                                                 children: [
//                                                   IconButton(
//                                                     icon: Icon(
//                                                       event.isFavorite
//                                                           ? Icons.favorite
//                                                           : Icons
//                                                                 .favorite_border,
//                                                       color: event.isFavorite
//                                                           ? const Color.fromARGB(
//                                                               255,
//                                                               221,
//                                                               83,
//                                                               104,
//                                                             )
//                                                           : const Color(
//                                                               0xFFFFA7A7,
//                                                             ),
//                                                       size: 22,
//                                                     ),
//                                                     onPressed: () async {
//                                                       await EventDB.toggleFavorite(
//                                                         index,
//                                                       );
//                                                       if (mounted)
//                                                         setState(() {});
//                                                     },
//                                                   ),
//                                                   IconButton(
//                                                     icon: const Icon(
//                                                       Icons.edit_outlined,
//                                                       color: Color(0xFFFFA7A7),
//                                                       size: 22,
//                                                     ),
//                                                     onPressed: () {
//                                                       EventBottomSheet.showAddEventSheet(
//                                                         context,
//                                                         eventBox: eventBox,
//                                                         editIndex: index,
//                                                       ).then((_) {
//                                                         if (mounted)
//                                                           setState(() {});
//                                                       });
//                                                     },
//                                                   ),
//                                                   IconButton(
//                                                     icon: const Icon(
//                                                       Icons.delete_outline,
//                                                       color: Colors.red,
//                                                       size: 22,
//                                                     ),
//                                                     onPressed: () =>
//                                                         _showDeleteConfirmation(
//                                                           context,
//                                                           index,
//                                                           title,
//                                                         ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                           if (event.description != null &&
//                                               event
//                                                   .description!
//                                                   .isNotEmpty) ...[
//                                             const SizedBox(height: 8),
//                                             Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 16,
//                                               ),
//                                               child: Text(
//                                                 event.description!,
//                                                 maxLines: 2,
//                                                 overflow: TextOverflow.ellipsis,
//                                                 style: TextStyle(
//                                                   fontSize: 13,
//                                                   color: Colors.grey[600],
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                           if (event.location != null &&
//                                               event.location!.isNotEmpty) ...[
//                                             const SizedBox(height: 8),
//                                             Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 16,
//                                               ),
//                                               child: Row(
//                                                 children: [
//                                                   const Icon(
//                                                     Icons.location_on_outlined,
//                                                     size: 14,
//                                                     color: Colors.grey,
//                                                   ),
//                                                   const SizedBox(width: 4),
//                                                   Expanded(
//                                                     child: Text(
//                                                       event.location!,
//                                                       style: TextStyle(
//                                                         fontSize: 13,
//                                                         color: Colors.grey[600],
//                                                       ),
//                                                       maxLines: 1,
//                                                       overflow:
//                                                           TextOverflow.ellipsis,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ],
//                                         ],
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                           ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
