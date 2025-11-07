import 'package:doit_app/task_module/screens/calender_task_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:doit_app/db/db_models.dart';

import 'package:doit_app/task_module/screens/completed_task_screen.dart';
import 'package:doit_app/task_module/screens/favorite_task_screen.dart';
import 'package:doit_app/task_module/function/task_function.dart';

import '../widgets/all task/task_fab.dart';
import '../widgets/all task/task_list.dart';
import '../widgets/all task/task_tab_bar.dart';

class TaskHomePage extends StatefulWidget {
  const TaskHomePage({super.key});

  @override
  State<TaskHomePage> createState() => _TaskHomePageState();
}

class _TaskHomePageState extends State<TaskHomePage>
    with SingleTickerProviderStateMixin {
  late final Box<TaskModel> taskBox;
  late final TabController _tabController;
  String? currentUserId;

  // Search related variables
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    taskBox = Hive.box<TaskModel>('taskBox');
    _tabController = TabController(length: 4, vsync: this)
      ..addListener(() => setState(() {}));
    _loadCurrentUserId();

    // Add listener to search controller
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      currentUserId =
          prefs.getString('currentUserId') ?? prefs.getString('loggedInUserId');
    });
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    int index,
    String title,
  ) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: Text('Are you sure you want to delete "$title"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await TaskDB.deleteTask(index);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _startSearch() {
    setState(() {
      _isSearching = true;
    });
  }

  void _stopSearch() {
    setState(() {
      _isSearching = false;
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Search tasks...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                style: const TextStyle(color: Color(0xFFFFA7A7), fontSize: 16),
              )
            : const Text(
                'My Task',
                style: TextStyle(
                  color: Color(0xFFFFA7A7),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: const Color(0xFFFFA7A7),
            ),
            onPressed: _isSearching ? _stopSearch : _startSearch,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: TaskTabBar(tabController: _tabController),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          TaskList(
            taskBox: taskBox,
            currentUserId: currentUserId,
            showDeleteDialog: _showDeleteConfirmation,
            searchQuery: _searchQuery,
          ),
          FavoriteTaskScreen(searchQuery: _searchQuery),
          CompletedTaskScreen(searchQuery: _searchQuery),
          const CalenderTaskScreen(),
        ],
      ),
      floatingActionButton: TaskFAB(taskBox: taskBox),
    );
  }
}
