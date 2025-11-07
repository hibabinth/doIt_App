import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/task_module/function/task_function.dart';
import 'package:doit_app/task_module/widgets/favorites/favorite_task_card.dart';
import 'package:doit_app/task_module/widgets/favorites/empty_state_widget.dart';
import 'package:doit_app/task_module/widgets/favorites/delete_dialog.dart';

class FavoriteTaskList extends StatefulWidget {
  final String searchQuery;

  const FavoriteTaskList({super.key, this.searchQuery = ''});

  @override
  State<FavoriteTaskList> createState() => _FavoriteTaskListState();
}

class _FavoriteTaskListState extends State<FavoriteTaskList> {
  bool _matchesSearch(TaskModel task, String query) {
    if (query.isEmpty) return true;

    final titleMatch = task.title.toLowerCase().contains(query);
    final descMatch = task.description?.toLowerCase().contains(query) ?? false;

    return titleMatch || descMatch;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: TaskDB.getFavoriteTasksForCurrentUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.favorite_border,
            title: "No Favorite Tasks",
            subtitle: "Mark tasks as favorite to see them here",
          );
        }

        // Filter tasks based on search query
        final allFavoriteTasks = snapshot.data!;
        final filteredTasks = allFavoriteTasks.where((item) {
          final task = item['task'] as TaskModel;
          return _matchesSearch(task, widget.searchQuery);
        }).toList();

        if (filteredTasks.isEmpty && widget.searchQuery.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 64, color: Colors.grey[300]),
                const SizedBox(height: 16),
                Text(
                  'No favorite tasks found for "${widget.searchQuery}"',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredTasks.length,
          itemBuilder: (context, index) {
            final item = filteredTasks[index];
            final taskIndex = item['index'] as int;
            final task = item['task'] as TaskModel;

            return FavoriteTaskCard(
              index: taskIndex,
              task: task,
              onToggleComplete: () async {
                await TaskDB.toggleComplete(taskIndex);
                setState(() {});
              },
              onToggleFavorite: () async {
                await TaskDB.toggleFavorite(taskIndex);
                setState(() {});
              },
              onDelete: () {
                showDeleteDialog(context, taskIndex, task.title, () {
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${task.title} deleted'),
                      backgroundColor: const Color.fromARGB(255, 221, 83, 104),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                });
              },
            );
          },
        );
      },
    );
  }
}
