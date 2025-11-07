import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/list_module/widgets/list_card_widget.dart';
import 'package:doit_app/list_module/widgets/list_constants.dart';
// import 'package:doit_app/list_module/list_card_widget.dart';
// import 'package:doit_app/list_module/list_constants.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ListSearchDelegate extends SearchDelegate<String> {
  final List<Map<String, dynamic>> allLists;
  final Box<ListModel> listBox;
  final VoidCallback onUpdate;

  ListSearchDelegate({
    required this.allLists,
    required this.listBox,
    required this.onUpdate,
  });

  @override
  String get searchFieldLabel => 'Search lists...';

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: ListConstants.lightPrimaryColor),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.grey[400]),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          color: Colors.black87,
          fontSize: 18,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  List<Map<String, dynamic>> _getFilteredLists() {
    if (query.isEmpty) {
      return allLists;
    }

    final lowerQuery = query.toLowerCase();
    return allLists.where((item) {
      final list = item['list'] as ListModel;
      final title = list.title.toLowerCase();
      final description = (list.description ?? '').toLowerCase();

      return title.contains(lowerQuery) || description.contains(lowerQuery);
    }).toList();
  }

  Widget _buildResultsList(BuildContext context) {
    final filteredLists = _getFilteredLists();

    if (filteredLists.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              query.isEmpty ? "Start typing to search" : "No lists found",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            if (query.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                "Try searching with different keywords",
                style: TextStyle(fontSize: 14, color: Colors.grey[400]),
              ),
            ],
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredLists.length,
      itemBuilder: (context, listIndex) {
        final index = filteredLists[listIndex]['index'] as int;
        final list = filteredLists[listIndex]['list'] as ListModel;

        return ListCardWidget(
          index: index,
          list: list,
          onUpdate: () {
            onUpdate();
            // Refresh search results
            showResults(context);
          },
          listBox: listBox,
        );
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Container(color: Colors.grey[50], child: _buildResultsList(context));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container(color: Colors.grey[50], child: _buildResultsList(context));
  }
}
