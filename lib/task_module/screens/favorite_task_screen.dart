import 'package:flutter/material.dart';
import 'package:doit_app/task_module/widgets/favorites/favorite_task_list.dart';

class FavoriteTaskScreen extends StatelessWidget {
  final String searchQuery;

  const FavoriteTaskScreen({super.key, this.searchQuery = ''});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: FavoriteTaskList(searchQuery: searchQuery),
    );
  }
}
