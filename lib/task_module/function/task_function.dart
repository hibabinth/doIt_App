import 'package:doit_app/db/db_function.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:hive/hive.dart';

class TaskDB {
  static final Box<TaskModel> _taskBox = Hive.box<TaskModel>('taskBox');

  // Add task with user validation
  static Future<void> addTask(TaskModel task) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    if (task.userId != currentUserId) {
      task.userId = currentUserId;
    }

    await _taskBox.add(task);
  }

  static Future<List<Map<String, dynamic>>>
  getIncompleteTasksForCurrentUser() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> tasks = [];
    for (int i = 0; i < _taskBox.length; i++) {
      final task = _taskBox.getAt(i);
      if (task != null && task.userId == currentUserId && !task.isCompleted) {
        tasks.add({'index': i, 'task': task});
      }
    }
    return tasks;
  }

  static Future<List<Map<String, dynamic>>>
  getFavoriteTasksForCurrentUser() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> tasks = [];
    for (int i = 0; i < _taskBox.length; i++) {
      final task = _taskBox.getAt(i);
      if (task != null &&
          task.userId == currentUserId &&
          task.isFavorite &&
          !task.isCompleted) {
        tasks.add({'index': i, 'task': task});
      }
    }
    return tasks;
  }

  static Future<List<Map<String, dynamic>>>
  getCompletedTasksForCurrentUser() async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> tasks = [];
    for (int i = 0; i < _taskBox.length; i++) {
      final task = _taskBox.getAt(i);
      if (task != null && task.userId == currentUserId && task.isCompleted) {
        tasks.add({'index': i, 'task': task});
      }
    }
    return tasks;
  }

  static Future<List<Map<String, dynamic>>> getTasksForDate(
    DateTime date,
  ) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return [];

    List<Map<String, dynamic>> tasks = [];
    for (int i = 0; i < _taskBox.length; i++) {
      final task = _taskBox.getAt(i);
      if (task != null &&
          task.userId == currentUserId &&
          task.scheduledDate != null &&
          task.scheduledDate!.year == date.year &&
          task.scheduledDate!.month == date.month &&
          task.scheduledDate!.day == date.day) {
        tasks.add({'index': i, 'task': task});
      }
    }
    return tasks;
  }

  static Future<Map<DateTime, List<Map<String, dynamic>>>> getTasksForMonth(
    int year,
    int month,
  ) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) return {};

    Map<DateTime, List<Map<String, dynamic>>> groupedTasks = {};

    for (int i = 0; i < _taskBox.length; i++) {
      final task = _taskBox.getAt(i);
      if (task != null &&
          task.userId == currentUserId &&
          task.scheduledDate != null &&
          task.scheduledDate!.year == year &&
          task.scheduledDate!.month == month) {
        final normalizedDate = DateTime(
          task.scheduledDate!.year,
          task.scheduledDate!.month,
          task.scheduledDate!.day,
        );

        if (groupedTasks[normalizedDate] == null) {
          groupedTasks[normalizedDate] = [];
        }
        groupedTasks[normalizedDate]!.add({'index': i, 'task': task});
      }
    }
    return groupedTasks;
  }

  static Future<void> deleteTask(int index) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final task = _taskBox.getAt(index);
    if (task != null && task.userId != currentUserId) {
      throw Exception('Unauthorized: Cannot delete another user\'s task');
    }

    await _taskBox.deleteAt(index);
  }

  static Future<void> toggleFavorite(int index) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final task = _taskBox.getAt(index);
    if (task != null) {
      if (task.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s task');
      }
      task.isFavorite = !task.isFavorite;
      await task.save();
    }
  }

  static Future<void> toggleComplete(int index) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final task = _taskBox.getAt(index);
    if (task != null) {
      if (task.userId != currentUserId) {
        throw Exception('Unauthorized: Cannot modify another user\'s task');
      }
      task.isCompleted = !task.isCompleted;
      await task.save();
    }
  }

  static Future<void> updateTask(int index, TaskModel updatedTask) async {
    final currentUserId = await DBFunction.getCurrentUserId();
    if (currentUserId == null) {
      throw Exception('No user logged in');
    }

    final existingTask = _taskBox.getAt(index);
    if (existingTask != null && existingTask.userId != currentUserId) {
      throw Exception('Unauthorized: Cannot edit another user\'s task');
    }

    updatedTask.userId = currentUserId;
    await _taskBox.putAt(index, updatedTask);
  }
}
