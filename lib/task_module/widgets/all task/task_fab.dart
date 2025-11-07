//task_home_page_widgets

import 'package:flutter/material.dart';
import 'package:doit_app/task_module/widgets/task_bottom/task_bottom_sheet.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TaskFAB extends StatelessWidget {
  final Box<TaskModel> taskBox;

  const TaskFAB({super.key, required this.taskBox});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        TaskBottomSheet.showAddTaskSheet(context, taskBox: taskBox);
      },
      backgroundColor: const Color.fromARGB(255, 221, 83, 104),
      foregroundColor: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: const Icon(Icons.add),
    );
  }
}
