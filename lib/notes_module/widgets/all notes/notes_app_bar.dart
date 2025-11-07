import 'package:flutter/material.dart';
import 'menu_button.dart';
import 'search_button.dart';
import 'notes_tab_bar.dart';

class NotesAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController tabController;

  const NotesAppBar({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: const MenuButton(),
      title: const Text(
        'My Notes',
        style: TextStyle(
          color: Color(0xFFFFA7A7),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: const [SearchButton()],
      bottom: NotesTabBar(tabController: tabController),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(110);
}
