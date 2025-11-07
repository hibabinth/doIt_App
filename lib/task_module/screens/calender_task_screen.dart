import 'package:doit_app/task_module/widgets/calender/calendar_grid.dart';
import 'package:doit_app/task_module/widgets/calender/month_header.dart';
import 'package:doit_app/task_module/widgets/calender/task_list.dart';
import 'package:doit_app/task_module/widgets/calender/week_days_header.dart';
import 'package:flutter/material.dart';
// import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/task_module/function/task_function.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CalenderTaskScreen extends StatefulWidget {
  const CalenderTaskScreen({super.key});

  @override
  State<CalenderTaskScreen> createState() => _CalenderTaskScreenState();
}

class _CalenderTaskScreenState extends State<CalenderTaskScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedDate = DateTime.now();
  Map<DateTime, List<Map<String, dynamic>>> _tasks = {};
  List<Map<String, dynamic>> _selectedDayTasks = [];
  String? currentUserId;

  @override
  void initState() {
    super.initState();
    _loadCurrentUserId();
  }

  Future<void> _loadCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    String? userId =
        prefs.getString('currentUserId') ?? prefs.getString('loggedInUserId');
    setState(() => currentUserId = userId);
    if (currentUserId != null) await _loadTasksForMonth();
  }

  Future<void> _loadTasksForMonth() async {
    if (currentUserId == null) return;

    final tasks = await TaskDB.getTasksForMonth(
      _focusedDate.year,
      _focusedDate.month,
    );
    tasks.removeWhere((key, value) {
      value.removeWhere((taskMap) => taskMap['task'].userId != currentUserId);
      return value.isEmpty;
    });

    setState(() {
      _tasks = tasks;
      _selectedDayTasks = _getTasksForDay(_selectedDate);
    });
  }

  List<Map<String, dynamic>> _getTasksForDay(DateTime day) =>
      _tasks[DateTime(day.year, day.month, day.day)] ?? [];

  @override
  Widget build(BuildContext context) {
    if (currentUserId == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFFFFA7A7)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Column(
          children: [
            MonthHeader(
              focusedDate: _focusedDate,
              onPreviousMonth: () {
                setState(
                  () => _focusedDate = DateTime(
                    _focusedDate.year,
                    _focusedDate.month - 1,
                  ),
                );
                _loadTasksForMonth();
              },
              onNextMonth: () {
                setState(
                  () => _focusedDate = DateTime(
                    _focusedDate.year,
                    _focusedDate.month + 1,
                  ),
                );
                _loadTasksForMonth();
              },
            ),
            const WeekDaysHeader(),
            CalendarGrid(
              focusedDate: _focusedDate,
              selectedDate: _selectedDate,
              getTasksForDay: _getTasksForDay,
              onDateSelected: (date) {
                setState(() {
                  _selectedDate = date;
                  _selectedDayTasks = _getTasksForDay(date);
                });
              },
            ),
            const SizedBox(height: 20),
            TaskList(
              selectedDate: _selectedDate,
              selectedDayTasks: _selectedDayTasks,
              onTaskDeleted: (index) async {
                await TaskDB.deleteTask(index);
                _loadTasksForMonth();
              },
              onTaskCompleted: (index) async {
                await TaskDB.toggleComplete(index);
                _loadTasksForMonth();
              },
            ),
          ],
        ),
      ),
    );
  }
}
