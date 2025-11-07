import 'package:flutter/material.dart';

class CompletedTaskHeader extends StatelessWidget {
  final bool isLoading;
  final bool hasUser;
  final bool hasTasks;

  const CompletedTaskHeader({
    super.key,
    required this.isLoading,
    required this.hasUser,
    required this.hasTasks,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!hasUser) {
      return const Center(
        child: Text(
          'No logged-in user found.\nPlease log in again.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    if (!hasTasks) {
      return const Center(
        child: Text(
          'No completed tasks yet!',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
