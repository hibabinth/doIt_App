//task_home_page_widgets

import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/task_module/widgets/task_bottom/task_bottom_sheet.dart';
import 'package:doit_app/task_module/function/task_function.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TaskCard extends StatelessWidget {
  final int index;
  final TaskModel task;
  final Function() onDelete;

  const TaskCard({
    super.key,
    required this.index,
    required this.task,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final title = task.title.trim().isNotEmpty ? task.title : 'Untitled Task';
    final description = task.description?.trim() ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFA7A7).withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: task.isFavorite
              ? const Color.fromARGB(255, 221, 83, 104)
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () async => await TaskDB.toggleComplete(index),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFFA7A7), width: 2),
                  color: task.isCompleted
                      ? const Color(0xFFFFA7A7)
                      : Colors.transparent,
                ),
                child: task.isCompleted
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: task.isCompleted
                          ? Colors.grey
                          : const Color.fromARGB(255, 221, 83, 104),
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  if (description.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      ),
                    ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    task.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: task.isFavorite
                        ? const Color.fromARGB(255, 221, 83, 104)
                        : const Color(0xFFFFA7A7),
                  ),
                  onPressed: () async => await TaskDB.toggleFavorite(index),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: Color(0xFFFFA7A7),
                  ),
                  onPressed: () {
                    TaskBottomSheet.showAddTaskSheet(
                      context,
                      taskBox: Hive.box<TaskModel>('taskBox'),
                      editIndex: index,
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
