import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/task_module/widgets/all%20task/task_card.dart';

class TaskList extends StatelessWidget {
  final Box<TaskModel> taskBox;
  final String? currentUserId;
  final Future<void> Function(BuildContext, int, String) showDeleteDialog;
  final String searchQuery;

  const TaskList({
    super.key,
    required this.taskBox,
    required this.currentUserId,
    required this.showDeleteDialog,
    this.searchQuery = '',
  });

  bool _matchesSearch(TaskModel task, String query) {
    if (query.isEmpty) return true;

    final titleMatch = task.title.toLowerCase().contains(query);
    final descMatch = task.description?.toLowerCase().contains(query) ?? false;

    return titleMatch || descMatch;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: taskBox.listenable(),
      builder: (context, Box<TaskModel> box, _) {
        if (currentUserId == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final tasks = box.values.toList().asMap().entries.where((entry) {
          final task = entry.value;
          return task.userId == currentUserId &&
              !task.isCompleted &&
              _matchesSearch(task, searchQuery);
        }).toList();

        if (tasks.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  searchQuery.isNotEmpty ? Icons.search_off : Icons.task_alt,
                  size: 64,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 16),
                Text(
                  searchQuery.isNotEmpty
                      ? 'No tasks found for "$searchQuery"'
                      : 'No tasks yet',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final entry = tasks[index];
            final taskIndex = entry.key;
            final task = entry.value;
            return TaskCard(
              index: taskIndex,
              task: task,
              onDelete: () => showDeleteDialog(context, taskIndex, task.title),
            );
          },
        );
      },
    );
  }
}
