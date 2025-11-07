import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/list_module/functions/list_function.dart';
import 'package:doit_app/list_module/widgets/list_card_widget.dart';
import 'package:doit_app/list_module/widgets/list_constants.dart';
import 'package:doit_app/list_module/widgets/list_search_delegate.dart';
// import 'package:doit_app/list_module/list_card_widget.dart';
// import 'package:doit_app/list_module/list_constants.dart';
// import 'package:doit_app/list_module/list_function.dart';
// import 'package:doit_app/list_module/list_search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoriteListScreen extends StatefulWidget {
  const FavoriteListScreen({super.key});

  @override
  State<FavoriteListScreen> createState() => _FavoriteListScreenState();
}

class _FavoriteListScreenState extends State<FavoriteListScreen> {
  late final Box<ListModel> listBox;
  List<Map<String, dynamic>> _favoriteLists = [];

  @override
  void initState() {
    super.initState();
    listBox = Hive.box<ListModel>('listBox');
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final lists = await ListDB.getFavoriteListsForCurrentUser();
    if (mounted) {
      setState(() {
        _favoriteLists = lists;
      });
    }
  }

  void _openSearch() {
    showSearch(
      context: context,
      delegate: ListSearchDelegate(
        allLists: _favoriteLists,
        listBox: listBox,
        onUpdate: () {
          if (mounted) {
            setState(() {});
            _loadFavorites();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Search Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              readOnly: true,
              onTap: _openSearch,
              decoration: InputDecoration(
                hintText: 'Search favorite lists...',
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                prefixIcon: Icon(
                  Icons.search,
                  color: ListConstants.lightPrimaryColor,
                ),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Favorite Lists
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: ListDB.getFavoriteListsForCurrentUser(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final lists = snapshot.data ?? [];

                // Update _favoriteLists for search
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted && _favoriteLists.length != lists.length) {
                    setState(() {
                      _favoriteLists = lists;
                    });
                  }
                });

                if (lists.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 80,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "No Favorite Lists",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Mark lists as favorite to see them here",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: lists.length,
                  itemBuilder: (context, listIndex) {
                    final index = lists[listIndex]['index'] as int;
                    final list = lists[listIndex]['list'] as ListModel;

                    return ListCardWidget(
                      index: index,
                      list: list,
                      onUpdate: () {
                        if (mounted) setState(() {});
                      },
                      listBox: listBox,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
