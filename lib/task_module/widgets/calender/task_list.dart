import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';

class TaskList extends StatelessWidget {
  final DateTime selectedDate;
  final List<Map<String, dynamic>> selectedDayTasks;
  final Future<void> Function(int index) onTaskDeleted;
  final Future<void> Function(int index) onTaskCompleted;

  const TaskList({
    super.key,
    required this.selectedDate,
    required this.selectedDayTasks,
    required this.onTaskDeleted,
    required this.onTaskCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildHeader(),
          if (selectedDayTasks.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Icon(
                    Icons.event_available,
                    size: 48,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No tasks scheduled',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: selectedDayTasks.length,
              itemBuilder: (context, index) {
                final task = selectedDayTasks[index]['task'] as TaskModel;
                final taskIndex = selectedDayTasks[index]['index'] as int;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: GestureDetector(
                      onTap: () => onTaskCompleted(taskIndex),
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: task.isCompleted
                            ? const Color(0xFFFFA7A7)
                            : Colors.transparent,
                        child: task.isCompleted
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              )
                            : const Icon(
                                Icons.circle_outlined,
                                size: 16,
                                color: Color(0xFFFFA7A7),
                              ),
                      ),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        fontWeight: FontWeight.w600,
                        color: task.isCompleted
                            ? Colors.grey
                            : const Color(0xFFFFA7A7),
                      ),
                    ),
                    subtitle: task.description?.isNotEmpty == true
                        ? Text(
                            task.description!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Colors.grey[600]),
                          )
                        : null,
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                      ),
                      onPressed: () => onTaskDeleted(taskIndex),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${selectedDate.day} ${_monthName(selectedDate.month)}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFA7A7),
            ),
          ),
          if (selectedDayTasks.isNotEmpty)
            Text(
              '${selectedDayTasks.length} tasks',
              style: const TextStyle(
                color: Color(0xFFFFA7A7),
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }
}
