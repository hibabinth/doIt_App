import 'package:flutter/material.dart';

class NoteContentField extends StatelessWidget {
  final TextEditingController controller;

  const NoteContentField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyle(fontSize: 16, color: Colors.grey[800], height: 1.5),
      decoration: InputDecoration(
        hintText: 'Start typing...',
        hintStyle: TextStyle(fontSize: 16, color: Colors.grey[400]),
        border: InputBorder.none,
      ),
      maxLines: null,
      minLines: 15,
      keyboardType: TextInputType.multiline,
    );
  }
}
