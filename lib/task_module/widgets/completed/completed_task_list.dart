import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';
import 'completed_task_item.dart';

class CompletedTaskList extends StatelessWidget {
  final List<TaskModel> tasks;

  const CompletedTaskList({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return CompletedTaskItem(task: tasks[index]);
      },
    );
  }
}
