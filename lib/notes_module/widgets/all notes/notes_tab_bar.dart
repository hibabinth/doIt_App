import 'package:flutter/material.dart';

class NotesTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController tabController;

  const NotesTabBar({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(60),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TabBar(
            controller: tabController,
            indicator: BoxDecoration(
              color: const Color.fromARGB(255, 221, 83, 104),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white, width: 1),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: const Color(0xFFFFA7A7),
            labelStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            tabs: const [
              Tab(icon: Icon(Icons.note, size: 18), text: "All Notes"),
              Tab(
                icon: Icon(Icons.favorite_outlined, size: 18),
                text: "Favorites",
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
