import 'package:doit_app/task_module/widgets/task_bottom/task_action_row.dart';
import 'package:doit_app/task_module/widgets/task_bottom/task_category_dropdown.dart';
import 'package:doit_app/task_module/widgets/task_bottom/task_description_field.dart';
import 'package:doit_app/task_module/widgets/task_bottom/task_submit_button.dart';
import 'package:doit_app/task_module/widgets/task_bottom/task_title_field.dart';
import 'package:flutter/material.dart';
// import 'package:doit_app/db/db_function.dart';
import 'package:doit_app/db/db_models.dart';
// import 'package:doit_app/task_module/function/task_function.dart';
import 'package:hive_flutter/hive_flutter.dart';

// import 'widgets/task_title_field.dart';
// import 'widgets/task_description_field.dart';
// import 'widgets/task_category_dropdown.dart';
// import 'widgets/task_action_row.dart';
// import 'widgets/task_submit_button.dart';

class TaskBottomSheet {
  static final titleController = TextEditingController();
  static final descController = TextEditingController();
  static bool isFavorite = false;
  static bool isRepeating = false;
  static String? selectedCategory;
  static DateTime? scheduledDate;
  static DateTime? reminderTime;

  static final List<String> categories = [
    'Personal',
    'Work',
    'Shopping',
    'Health',
    'Finance',
    'Education',
    'Other',
  ];

  static Future<void> showAddTaskSheet(
    BuildContext context, {
    int? editIndex,
    required Box<TaskModel> taskBox,
  }) async {
    if (editIndex != null) {
      final task = taskBox.getAt(editIndex)!;
      titleController.text = task.title;
      descController.text = task.description ?? '';
      isFavorite = task.isFavorite;
      scheduledDate = task.scheduledDate;
    } else {
      titleController.clear();
      descController.clear();
      isFavorite = false;
      isRepeating = false;
      selectedCategory = null;
      scheduledDate = null;
      reminderTime = null;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 20,
              right: 20,
              top: 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      height: 5,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      margin: const EdgeInsets.only(bottom: 20),
                    ),
                  ),
                  Text(
                    editIndex != null ? 'Edit Task' : 'Create New Task',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 221, 83, 104),
                    ),
                  ),
                  const SizedBox(height: 20),

                  TaskTitleField(controller: titleController),
                  const SizedBox(height: 12),

                  TaskDescriptionField(controller: descController),
                  const SizedBox(height: 16),

                  TaskCategoryDropdown(
                    selectedCategory: selectedCategory,
                    categories: categories,
                    onChanged: (value) =>
                        setModalState(() => selectedCategory = value),
                  ),
                  const SizedBox(height: 20),

                  TaskActionRow(
                    isFavorite: isFavorite,
                    isRepeating: isRepeating,
                    scheduledDate: scheduledDate,
                    reminderTime: reminderTime,
                    onFavoriteTap: () =>
                        setModalState(() => isFavorite = !isFavorite),
                    onRepeatTap: () =>
                        setModalState(() => isRepeating = !isRepeating),
                    onDatePicked: (date) =>
                        setModalState(() => scheduledDate = date),
                    onTimePicked: (time) =>
                        setModalState(() => reminderTime = time),
                  ),
                  const SizedBox(height: 24),

                  TaskSubmitButton(
                    editIndex: editIndex,
                    taskBox: taskBox,
                    titleController: titleController,
                    descController: descController,
                    isFavorite: isFavorite,
                    scheduledDate: scheduledDate,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
