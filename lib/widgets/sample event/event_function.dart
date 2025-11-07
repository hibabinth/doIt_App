// import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:hive/hive.dart';

// class EventDB {
//   static final Box<EventModel> _eventBox = Hive.box<EventModel>('eventBox');

//   // Add event with user validation
//   static Future<void> addEvent(EventModel event) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     if (event.userId != currentUserId) {
//       event.userId = currentUserId;
//     }

//     await _eventBox.add(event);
//   }

//   // Get ALL events for current user
//   static Future<List<Map<String, dynamic>>> getEventsForCurrentUser() async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return [];

//     List<Map<String, dynamic>> events = [];
//     for (int i = 0; i < _eventBox.length; i++) {
//       final event = _eventBox.getAt(i);
//       if (event != null && event.userId == currentUserId) {
//         events.add({'index': i, 'event': event});
//       }
//     }

//     // Sort by event date and start time
//     events.sort((a, b) {
//       final eventA = a['event'] as EventModel;
//       final eventB = b['event'] as EventModel;
//       final dateCompare = eventA.eventDate.compareTo(eventB.eventDate);
//       if (dateCompare != 0) return dateCompare;
//       return eventA.eventStartTime.compareTo(eventB.eventStartTime);
//     });

//     return events;
//   }

//   // Get events for specific date
//   static Future<List<Map<String, dynamic>>> getEventsForDate(
//     DateTime date,
//   ) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return [];

//     List<Map<String, dynamic>> events = [];
//     for (int i = 0; i < _eventBox.length; i++) {
//       final event = _eventBox.getAt(i);
//       if (event != null &&
//           event.userId == currentUserId &&
//           event.eventDate.year == date.year &&
//           event.eventDate.month == date.month &&
//           event.eventDate.day == date.day) {
//         events.add({'index': i, 'event': event});
//       }
//     }

//     // Sort by start time
//     events.sort((a, b) {
//       final eventA = a['event'] as EventModel;
//       final eventB = b['event'] as EventModel;
//       return eventA.eventStartTime.compareTo(eventB.eventStartTime);
//     });

//     return events;
//   }

//   static Future<Map<DateTime, List<Map<String, dynamic>>>> getEventsForWeek(
//     DateTime startDate,
//   ) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return {};

//     Map<DateTime, List<Map<String, dynamic>>> groupedEvents = {};

//     final normalizedStart = DateTime(
//       startDate.year,
//       startDate.month,
//       startDate.day,
//     );

//     for (int i = 0; i < _eventBox.length; i++) {
//       final event = _eventBox.getAt(i);
//       if (event != null && event.userId == currentUserId) {
//         final eventDate = DateTime(
//           event.eventDate.year,
//           event.eventDate.month,
//           event.eventDate.day,
//         );

//         // Check if event is within the week
//         final daysDiff = eventDate.difference(normalizedStart).inDays;
//         if (daysDiff >= 0 && daysDiff < 7) {
//           if (groupedEvents[eventDate] == null) {
//             groupedEvents[eventDate] = [];
//           }
//           groupedEvents[eventDate]!.add({'index': i, 'event': event});
//         }
//       }
//     }

//     // Sort events within each day by start time
//     groupedEvents.forEach((key, value) {
//       value.sort((a, b) {
//         final eventA = a['event'] as EventModel;
//         final eventB = b['event'] as EventModel;
//         return eventA.eventStartTime.compareTo(eventB.eventStartTime);
//       });
//     });

//     return groupedEvents;
//   }

//   // Get events for a month
//   static Future<Map<DateTime, List<Map<String, dynamic>>>> getEventsForMonth(
//     int year,
//     int month,
//   ) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return {};

//     Map<DateTime, List<Map<String, dynamic>>> groupedEvents = {};

//     for (int i = 0; i < _eventBox.length; i++) {
//       final event = _eventBox.getAt(i);
//       if (event != null &&
//           event.userId == currentUserId &&
//           event.eventDate.year == year &&
//           event.eventDate.month == month) {
//         final normalizedDate = DateTime(
//           event.eventDate.year,
//           event.eventDate.month,
//           event.eventDate.day,
//         );

//         if (groupedEvents[normalizedDate] == null) {
//           groupedEvents[normalizedDate] = [];
//         }
//         groupedEvents[normalizedDate]!.add({'index': i, 'event': event});
//       }
//     }

//     // Sort events within each day by start time
//     groupedEvents.forEach((key, value) {
//       value.sort((a, b) {
//         final eventA = a['event'] as EventModel;
//         final eventB = b['event'] as EventModel;
//         return eventA.eventStartTime.compareTo(eventB.eventStartTime);
//       });
//     });

//     return groupedEvents;
//   }

//   // Get FAVORITE events for current user
//   static Future<List<Map<String, dynamic>>>
//   getFavoriteEventsForCurrentUser() async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return [];

//     List<Map<String, dynamic>> events = [];
//     for (int i = 0; i < _eventBox.length; i++) {
//       final event = _eventBox.getAt(i);
//       if (event != null && event.userId == currentUserId && event.isFavorite) {
//         events.add({'index': i, 'event': event});
//       }
//     }

//     // Sort by event date and start time
//     events.sort((a, b) {
//       final eventA = a['event'] as EventModel;
//       final eventB = b['event'] as EventModel;
//       final dateCompare = eventA.eventDate.compareTo(eventB.eventDate);
//       if (dateCompare != 0) return dateCompare;
//       return eventA.eventStartTime.compareTo(eventB.eventStartTime);
//     });

//     return events;
//   }

//   // Delete event with user validation
//   static Future<void> deleteEvent(int index) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final event = _eventBox.getAt(index);
//     if (event != null && event.userId != currentUserId) {
//       throw Exception('Unauthorized: Cannot delete another user\'s event');
//     }

//     await _eventBox.deleteAt(index);
//   }

//   // Toggle favorite with user validation
//   static Future<void> toggleFavorite(int index) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final event = _eventBox.getAt(index);
//     if (event != null) {
//       if (event.userId != currentUserId) {
//         throw Exception('Unauthorized: Cannot modify another user\'s event');
//       }
//       event.isFavorite = !event.isFavorite;
//       await event.save();
//     }
//   }

//   // Update event with user validation
//   static Future<void> updateEvent(int index, EventModel updatedEvent) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final existingEvent = _eventBox.getAt(index);
//     if (existingEvent != null && existingEvent.userId != currentUserId) {
//       throw Exception('Unauthorized: Cannot edit another user\'s event');
//     }

//     updatedEvent.userId = currentUserId;
//     await _eventBox.putAt(index, updatedEvent);
//   }

//   // Get upcoming events (from today onwards)
//   static Future<List<Map<String, dynamic>>> getUpcomingEvents() async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return [];

//     final now = DateTime.now();
//     final today = DateTime(now.year, now.month, now.day);

//     List<Map<String, dynamic>> events = [];
//     for (int i = 0; i < _eventBox.length; i++) {
//       final event = _eventBox.getAt(i);
//       if (event != null && event.userId == currentUserId) {
//         final eventDate = DateTime(
//           event.eventDate.year,
//           event.eventDate.month,
//           event.eventDate.day,
//         );
//         if (eventDate.isAfter(today) || eventDate.isAtSameMomentAs(today)) {
//           events.add({'index': i, 'event': event});
//         }
//       }
//     }

//     // Sort by event date and start time
//     events.sort((a, b) {
//       final eventA = a['event'] as EventModel;
//       final eventB = b['event'] as EventModel;
//       final dateCompare = eventA.eventDate.compareTo(eventB.eventDate);
//       if (dateCompare != 0) return dateCompare;
//       return eventA.eventStartTime.compareTo(eventB.eventStartTime);
//     });

//     return events;
//   }
// }
