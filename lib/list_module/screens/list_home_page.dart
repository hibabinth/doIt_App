import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/list_module/functions/favorite_list_screen.dart';
import 'package:doit_app/list_module/functions/list_function.dart';
import 'package:doit_app/list_module/functions/list_bottom_sheet.dart';
import 'package:doit_app/list_module/widgets/list_card_widget.dart';
import 'package:doit_app/list_module/widgets/list_constants.dart';
import 'package:doit_app/list_module/widgets/list_search_delegate.dart';
// import 'package:doit_app/list_module/list_card_widget.dart';
// import 'package:doit_app/list_module/list_constants.dart';
// import 'package:doit_app/list_module/list_function.dart';
// import 'package:doit_app/list_module/list_search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ListHomePage extends StatefulWidget {
  const ListHomePage({super.key});

  @override
  State<ListHomePage> createState() => _ListHomePageState();
}

class _ListHomePageState extends State<ListHomePage>
    with SingleTickerProviderStateMixin {
  late final Box<ListModel> listBox;
  late final TabController _tabController;
  List<Map<String, dynamic>> _allLists = [];

  @override
  void initState() {
    super.initState();
    listBox = Hive.box<ListModel>('listBox');
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _loadLists();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadLists() async {
    final lists = await ListDB.getListsForCurrentUser();
    if (mounted) {
      setState(() {
        _allLists = lists;
      });
    }
  }

  void _openSearch() {
    showSearch(
      context: context,
      delegate: ListSearchDelegate(
        allLists: _allLists,
        listBox: listBox,
        onUpdate: () {
          if (mounted) {
            setState(() {});
            _loadLists();
          }
        },
      ),
    );
  }

  /// ✅ Build all lists for the current user
  Widget _buildListView() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: ListDB.getListsForCurrentUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final lists = snapshot.data ?? [];

        // Update _allLists for search
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _allLists.length != lists.length) {
            setState(() {
              _allLists = lists;
            });
          }
        });

        if (lists.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.list_alt_outlined,
                  size: 80,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 16),
                Text(
                  "No Lists Yet",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Tap the + button to create a list",
                  style: TextStyle(fontSize: 14, color: Colors.grey[400]),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: ListConstants.lightPrimaryColor),
          onPressed: () {},
        ),
        title: const Text(
          'My Lists',
          style: TextStyle(
            color: ListConstants.lightPrimaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.search,
              color: ListConstants.lightPrimaryColor,
            ),
            onPressed: _openSearch,
          ),
        ],
        bottom: PreferredSize(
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
                controller: _tabController,
                indicator: BoxDecoration(
                  color: ListConstants.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                labelColor: Colors.white,
                unselectedLabelColor: ListConstants.lightPrimaryColor,
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(icon: Icon(Icons.list, size: 18), text: "All Lists"),
                  Tab(
                    icon: Icon(Icons.favorite_outlined, size: 18),
                    text: "Favorites",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildListView(), const FavoriteListScreen()],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ListBottomSheet.showAddListSheet(context, listBox: listBox).then((_) {
            if (mounted) setState(() {});
          });
        },
        backgroundColor: ListConstants.primaryColor,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: const Icon(Icons.add),
      ),
    );
  }
}
