import 'package:flutter/material.dart';

class CreateNoteAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onSave;
  final bool isEdit;

  const CreateNoteAppBar({
    super.key,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onSave,
    required this.isEdit,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Color(0xFFFFA7A7)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        isEdit ? 'Edit Note' : 'Create Note',
        style: const TextStyle(
          color: Color.fromARGB(255, 221, 83, 104),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite
                ? const Color.fromARGB(255, 221, 83, 104)
                : const Color(0xFFFFA7A7),
          ),
          onPressed: onFavoriteToggle,
        ),
        IconButton(
          icon: const Icon(
            Icons.check,
            color: Color.fromARGB(255, 221, 83, 104),
          ),
          onPressed: onSave,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
