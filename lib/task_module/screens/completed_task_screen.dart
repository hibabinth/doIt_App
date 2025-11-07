import 'package:doit_app/task_module/widgets/completed/completed_task_header.dart';
import 'package:doit_app/task_module/widgets/completed/completed_task_list.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:doit_app/task_module/widgets/completed_task/completed_task_header.dart';
// import 'package:doit_app/task_module/widgets/completed_task/completed_task_list.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key, required this.searchQuery});
  final String searchQuery;

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  String? currentUserId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCurrentUserId();
  }

  Future<void> _loadCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('currentUserId');
    print('✅ Loaded currentUserId: $userId');

    setState(() {
      currentUserId = userId;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: Hive.box<TaskModel>('taskBox').listenable(),
          builder: (context, Box<TaskModel> box, _) {
            final completedTasks =
                box.values
                    .where(
                      (task) =>
                          task.userId == currentUserId &&
                          task.isCompleted == true,
                    )
                    .toList()
                  ..sort((a, b) => b.createdAt!.compareTo(a.createdAt!));

            return isLoading || currentUserId == null
                ? CompletedTaskHeader(
                    isLoading: isLoading,
                    hasUser: currentUserId != null,
                    hasTasks: completedTasks.isNotEmpty,
                  )
                : completedTasks.isEmpty
                ? const CompletedTaskHeader(
                    isLoading: false,
                    hasUser: true,
                    hasTasks: false,
                  )
                : CompletedTaskList(tasks: completedTasks);
          },
        ),
      ),
    );
  }
}
