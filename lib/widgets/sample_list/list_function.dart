// import 'package:doit_app/db/db_function.dart';
// import 'package:doit_app/db/db_models.dart';
// import 'package:hive/hive.dart';

// class ListDB {
//   static final Box<ListModel> _listBox = Hive.box<ListModel>('listBox');

//   // Add list with user validation
//   static Future<void> addList(ListModel list) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     if (list.userId != currentUserId) {
//       list.userId = currentUserId;
//     }

//     await _listBox.add(list);
//   }

//   // Get ALL lists for current user
//   static Future<List<Map<String, dynamic>>> getListsForCurrentUser() async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return [];

//     List<Map<String, dynamic>> lists = [];
//     for (int i = 0; i < _listBox.length; i++) {
//       final list = _listBox.getAt(i);
//       if (list != null && list.userId == currentUserId) {
//         lists.add({'index': i, 'list': list});
//       }
//     }
//     return lists;
//   }

//   // Get FAVORITE lists for current user
//   static Future<List<Map<String, dynamic>>>
//   getFavoriteListsForCurrentUser() async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) return [];

//     List<Map<String, dynamic>> lists = [];
//     for (int i = 0; i < _listBox.length; i++) {
//       final list = _listBox.getAt(i);
//       if (list != null && list.userId == currentUserId && list.isFavorite) {
//         lists.add({'index': i, 'list': list});
//       }
//     }
//     return lists;
//   }

//   // Delete list with user validation
//   static Future<void> deleteList(int index) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final list = _listBox.getAt(index);
//     if (list != null && list.userId != currentUserId) {
//       throw Exception('Unauthorized: Cannot delete another user\'s list');
//     }

//     await _listBox.deleteAt(index);
//   }

//   // Toggle favorite with user validation
//   static Future<void> toggleFavorite(int index) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final list = _listBox.getAt(index);
//     if (list != null) {
//       if (list.userId != currentUserId) {
//         throw Exception('Unauthorized: Cannot modify another user\'s list');
//       }
//       list.isFavorite = !list.isFavorite;
//       await list.save();
//     }
//   }

//   // Update list with user validation
//   static Future<void> updateList(int index, ListModel updatedList) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final existingList = _listBox.getAt(index);
//     if (existingList != null && existingList.userId != currentUserId) {
//       throw Exception('Unauthorized: Cannot edit another user\'s list');
//     }

//     updatedList.userId = currentUserId;
//     await _listBox.putAt(index, updatedList);
//   }

//   // Toggle list item completion
//   static Future<void> toggleListItemComplete(
//     int listIndex,
//     int itemIndex,
//   ) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final list = _listBox.getAt(listIndex);
//     if (list != null) {
//       if (list.userId != currentUserId) {
//         throw Exception('Unauthorized: Cannot modify another user\'s list');
//       }
//       if (itemIndex >= 0 && itemIndex < list.items.length) {
//         list.items[itemIndex].isCompleted = !list.items[itemIndex].isCompleted;
//         await list.save();
//       }
//     }
//   }

//   // Delete list item
//   static Future<void> deleteListItem(int listIndex, int itemIndex) async {
//     final currentUserId = await DBFunction.getCurrentUserId();
//     if (currentUserId == null) {
//       throw Exception('No user logged in');
//     }

//     final list = _listBox.getAt(listIndex);
//     if (list != null) {
//       if (list.userId != currentUserId) {
//         throw Exception('Unauthorized: Cannot modify another user\'s list');
//       }
//       if (itemIndex >= 0 && itemIndex < list.items.length) {
//         list.items.removeAt(itemIndex);
//         await list.save();
//       }
//     }
//   }
// }
