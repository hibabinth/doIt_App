import 'package:flutter/material.dart';
import 'package:doit_app/db/db_function.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/task_module/function/task_function.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TaskSubmitButton extends StatelessWidget {
  final int? editIndex;
  final Box<TaskModel> taskBox;
  final TextEditingController titleController;
  final TextEditingController descController;
  final bool isFavorite;
  final DateTime? scheduledDate;

  const TaskSubmitButton({
    super.key,
    required this.editIndex,
    required this.taskBox,
    required this.titleController,
    required this.descController,
    required this.isFavorite,
    required this.scheduledDate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          if (titleController.text.trim().isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Please enter a task title")),
            );
            return;
          }

          final currentUserId = await DBFunction.getCurrentUserId();

          if (currentUserId == null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Please login first")));
            return;
          }

          try {
            if (editIndex != null) {
              final task = taskBox.getAt(editIndex!)!;
              if (task.userId != currentUserId) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("You cannot edit another user's task"),
                  ),
                );
                return;
              }
              task
                ..title = titleController.text.trim()
                ..description = descController.text.trim()
                ..isFavorite = isFavorite
                ..scheduledDate = scheduledDate;
              await task.save();
            } else {
              final newTask = TaskModel(
                title: titleController.text.trim(),
                description: descController.text.trim().isEmpty
                    ? null
                    : descController.text.trim(),
                isFavorite: isFavorite,
                userId: currentUserId,
                scheduledDate: scheduledDate,
              );
              await TaskDB.addTask(newTask);
            }

            titleController.clear();
            descController.clear();
            Navigator.pop(context);
          } catch (e) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 221, 83, 104),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(
          editIndex != null ? "Update Task" : "Create Task",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
