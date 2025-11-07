// import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/event_module/event_function.dart';
// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
// import 'package:intl/intl.dart';

// class EventBottomSheet {
//   static Future<void> showAddEventSheet(
//     BuildContext context, {
//     required Box<EventModel> eventBox,
//     int? editIndex,
//     DateTime? initialDate,
//   }) async {
//     final titleController = TextEditingController();
//     final descriptionController = TextEditingController();
//     final locationController = TextEditingController();

//     DateTime selectedDate = initialDate ?? DateTime.now();
//     TimeOfDay startTime = TimeOfDay.now();
//     TimeOfDay endTime = TimeOfDay(
//       hour: TimeOfDay.now().hour + 1,
//       minute: TimeOfDay.now().minute,
//     );

//     // Load existing data if editing
//     if (editIndex != null) {
//       final event = eventBox.getAt(editIndex);
//       if (event != null) {
//         titleController.text = event.title;
//         descriptionController.text = event.description ?? '';
//         locationController.text = event.location ?? '';
//         selectedDate = event.eventDate;
//         startTime = TimeOfDay.fromDateTime(event.eventStartTime);
//         endTime = TimeOfDay.fromDateTime(event.eventEndTime);
//       }
//     }

//     return showModalBottomSheet<void>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (BuildContext context) {
//         return StatefulBuilder(
//           builder: (BuildContext context, StateSetter setModalState) {
//             Future<void> selectDate() async {
//               final picked = await showDatePicker(
//                 context: context,
//                 initialDate: selectedDate,
//                 firstDate: DateTime(2020),
//                 lastDate: DateTime(2030),
//                 builder: (context, child) {
//                   return Theme(
//                     data: Theme.of(context).copyWith(
//                       colorScheme: const ColorScheme.light(
//                         primary: Color.fromARGB(255, 221, 83, 104),
//                         onPrimary: Colors.white,
//                         surface: Colors.white,
//                         onSurface: Colors.black,
//                       ),
//                     ),
//                     child: child!,
//                   );
//                 },
//               );
//               if (picked != null) {
//                 setModalState(() {
//                   selectedDate = picked;
//                 });
//               }
//             }

//             Future<void> selectStartTime() async {
//               final picked = await showTimePicker(
//                 context: context,
//                 initialTime: startTime,
//                 builder: (context, child) {
//                   return Theme(
//                     data: Theme.of(context).copyWith(
//                       colorScheme: const ColorScheme.light(
//                         primary: Color.fromARGB(255, 221, 83, 104),
//                         onPrimary: Colors.white,
//                         surface: Colors.white,
//                         onSurface: Colors.black,
//                       ),
//                     ),
//                     child: child!,
//                   );
//                 },
//               );
//               if (picked != null) {
//                 setModalState(() {
//                   startTime = picked;
//                   // Auto-adjust end time if needed
//                   final startMinutes = startTime.hour * 60 + startTime.minute;
//                   final endMinutes = endTime.hour * 60 + endTime.minute;
//                   if (endMinutes <= startMinutes) {
//                     endTime = TimeOfDay(
//                       hour: (startTime.hour + 1) % 24,
//                       minute: startTime.minute,
//                     );
//                   }
//                 });
//               }
//             }

//             Future<void> selectEndTime() async {
//               final picked = await showTimePicker(
//                 context: context,
//                 initialTime: endTime,
//                 builder: (context, child) {
//                   return Theme(
//                     data: Theme.of(context).copyWith(
//                       colorScheme: const ColorScheme.light(
//                         primary: Color.fromARGB(255, 221, 83, 104),
//                         onPrimary: Colors.white,
//                         surface: Colors.white,
//                         onSurface: Colors.black,
//                       ),
//                     ),
//                     child: child!,
//                   );
//                 },
//               );
//               if (picked != null) {
//                 setModalState(() {
//                   endTime = picked;
//                 });
//               }
//             }

//             return Padding(
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).viewInsets.bottom,
//               ),
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(24),
//                     topRight: Radius.circular(24),
//                   ),
//                 ),
//                 padding: const EdgeInsets.all(24),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Header
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             editIndex == null
//                                 ? 'Create New Event'
//                                 : 'Edit Event',
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: Color.fromARGB(255, 221, 83, 104),
//                             ),
//                           ),
//                           IconButton(
//                             icon: const Icon(Icons.close, color: Colors.grey),
//                             onPressed: () => Navigator.pop(context),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20),

//                       // Title Field
//                       TextField(
//                         controller: titleController,
//                         style: const TextStyle(fontSize: 16),
//                         decoration: InputDecoration(
//                           labelText: 'Event Title',
//                           labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                           hintText: 'Enter event title',
//                           filled: true,
//                           fillColor: Colors.grey[50],
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 221, 83, 104),
//                               width: 2,
//                             ),
//                           ),
//                           prefixIcon: const Icon(
//                             Icons.event,
//                             color: Color(0xFFFFA7A7),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 16),

//                       // Date Picker
//                       GestureDetector(
//                         onTap: selectDate,
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 16,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.grey[50],
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(
//                                 Icons.calendar_today,
//                                 color: Color(0xFFFFA7A7),
//                                 size: 20,
//                               ),
//                               const SizedBox(width: 12),
//                               Text(
//                                 DateFormat(
//                                   'EEEE, MMMM dd, yyyy',
//                                 ).format(selectedDate),
//                                 style: const TextStyle(
//                                   fontSize: 15,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 16),

//                       // Time Pickers Row
//                       Row(
//                         children: [
//                           Expanded(
//                             child: GestureDetector(
//                               onTap: selectStartTime,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 16,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey[50],
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     const Icon(
//                                       Icons.access_time,
//                                       color: Color(0xFFFFA7A7),
//                                       size: 20,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             'Start Time',
//                                             style: TextStyle(
//                                               fontSize: 11,
//                                               color: Colors.grey[600],
//                                             ),
//                                           ),
//                                           const SizedBox(height: 2),
//                                           Text(
//                                             startTime.format(context),
//                                             style: const TextStyle(
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: GestureDetector(
//                               onTap: selectEndTime,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 16,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey[50],
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     const Icon(
//                                       Icons.access_time,
//                                       color: Color(0xFFFFA7A7),
//                                       size: 20,
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             'End Time',
//                                             style: TextStyle(
//                                               fontSize: 11,
//                                               color: Colors.grey[600],
//                                             ),
//                                           ),
//                                           const SizedBox(height: 2),
//                                           Text(
//                                             endTime.format(context),
//                                             style: const TextStyle(
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.w600,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 16),

//                       // Location Field
//                       TextField(
//                         controller: locationController,
//                         style: const TextStyle(fontSize: 15),
//                         decoration: InputDecoration(
//                           labelText: 'Location (Optional)',
//                           labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                           hintText: 'Enter event location',
//                           filled: true,
//                           fillColor: Colors.grey[50],
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 221, 83, 104),
//                               width: 2,
//                             ),
//                           ),
//                           prefixIcon: const Icon(
//                             Icons.location_on_outlined,
//                             color: Color(0xFFFFA7A7),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 16),

//                       // Description Field
//                       TextField(
//                         controller: descriptionController,
//                         maxLines: 3,
//                         style: const TextStyle(fontSize: 14),
//                         decoration: InputDecoration(
//                           labelText: 'Description (Optional)',
//                           labelStyle: const TextStyle(color: Color(0xFFFFA7A7)),
//                           hintText: 'Enter event description',
//                           filled: true,
//                           fillColor: Colors.grey[50],
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide.none,
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                               color: Color.fromARGB(255, 221, 83, 104),
//                               width: 2,
//                             ),
//                           ),
//                           prefixIcon: const Icon(
//                             Icons.description_outlined,
//                             color: Color(0xFFFFA7A7),
//                           ),
//                           alignLabelWithHint: true,
//                         ),
//                       ),
//                       const SizedBox(height: 24),

//                       // Save Button
//                       SizedBox(
//                         width: double.infinity,
//                         height: 50,
//                         child: ElevatedButton(
//                           onPressed: () async {
//                             final title = titleController.text.trim();
//                             if (title.isEmpty) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text('Please enter an event title'),
//                                   backgroundColor: Colors.red,
//                                 ),
//                               );
//                               return;
//                             }

//                             // Validate times
//                             final startMinutes =
//                                 startTime.hour * 60 + startTime.minute;
//                             final endMinutes =
//                                 endTime.hour * 60 + endTime.minute;
//                             if (endMinutes <= startMinutes) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text(
//                                     'End time must be after start time',
//                                   ),
//                                   backgroundColor: Colors.red,
//                                 ),
//                               );
//                               return;
//                             }

//                             try {
//                               final currentUserId =
//                                   await DBFunction.getCurrentUserId();
//                               if (currentUserId == null) {
//                                 if (!context.mounted) return;
//                                 Navigator.pop(context);
//                                 return;
//                               }

//                               final eventStartDateTime = DateTime(
//                                 selectedDate.year,
//                                 selectedDate.month,
//                                 selectedDate.day,
//                                 startTime.hour,
//                                 startTime.minute,
//                               );

//                               final eventEndDateTime = DateTime(
//                                 selectedDate.year,
//                                 selectedDate.month,
//                                 selectedDate.day,
//                                 endTime.hour,
//                                 endTime.minute,
//                               );

//                               if (editIndex == null) {
//                                 // Create new event
//                                 final newEvent = EventModel(
//                                   title: title,
//                                   description: descriptionController.text
//                                       .trim(),
//                                   eventDate: selectedDate,
//                                   eventStartTime: eventStartDateTime,
//                                   eventEndTime: eventEndDateTime,
//                                   location: locationController.text.trim(),
//                                   userId: currentUserId,
//                                 );
//                                 await EventDB.addEvent(newEvent);
//                               } else {
//                                 // Update existing event
//                                 final existingEvent = eventBox.getAt(editIndex);
//                                 if (existingEvent != null) {
//                                   final updatedEvent = EventModel(
//                                     title: title,
//                                     description: descriptionController.text
//                                         .trim(),
//                                     eventDate: selectedDate,
//                                     eventStartTime: eventStartDateTime,
//                                     eventEndTime: eventEndDateTime,
//                                     location: locationController.text.trim(),
//                                     userId: existingEvent.userId,
//                                   );
//                                   updatedEvent.isFavorite =
//                                       existingEvent.isFavorite;
//                                   updatedEvent.createdAt =
//                                       existingEvent.createdAt;
//                                   await EventDB.updateEvent(
//                                     editIndex,
//                                     updatedEvent,
//                                   );
//                                 }
//                               }

//                               if (!context.mounted) return;
//                               Navigator.pop(context);
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                   content: Text(
//                                     editIndex == null
//                                         ? 'Event created successfully'
//                                         : 'Event updated successfully',
//                                   ),
//                                   backgroundColor: const Color.fromARGB(
//                                     255,
//                                     221,
//                                     83,
//                                     104,
//                                   ),
//                                 ),
//                               );
//                             } catch (e) {
//                               if (!context.mounted) return;
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                   content: Text('Error: ${e.toString()}'),
//                                   backgroundColor: Colors.red,
//                                 ),
//                               );
//                             }
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color.fromARGB(
//                               255,
//                               221,
//                               83,
//                               104,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             elevation: 2,
//                           ),
//                           child: Text(
//                             editIndex == null ? 'Create Event' : 'Update Event',
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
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
