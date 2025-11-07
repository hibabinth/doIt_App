import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';

class CompletedTaskItem extends StatelessWidget {
  final TaskModel task;

  const CompletedTaskItem({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 16,
        ),
        leading: const Icon(
          Icons.check,
          color: Color.fromARGB(255, 221, 83, 104),
          size: 28,
        ),
        title: Text(
          task.title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Color.fromARGB(255, 221, 83, 104),
            decoration: TextDecoration.lineThrough,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((task.description ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                task.description ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[700],
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Completed on: ${task.createdAt?.toLocal().toString().split('.')[0] ?? 'Unknown'}',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}
