import 'package:doit_app/db/db_models.dart';
import 'package:doit_app/list_module/functions/list_function.dart';
import 'package:doit_app/list_module/functions/list_bottom_sheet.dart';
// import 'package:doit_app/list_module/list_constants.dart';
import 'package:doit_app/list_module/screens/list_detail_screen.dart';
// import 'package:doit_app/list_module/list_function.dart';
import 'package:doit_app/list_module/widgets/list_constants.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ListCardWidget extends StatelessWidget {
  final int index;
  final ListModel list;
  final VoidCallback onUpdate;
  final Box<ListModel> listBox;

  const ListCardWidget({
    super.key,
    required this.index,
    required this.list,
    required this.onUpdate,
    required this.listBox,
  });

  Future<void> _showDeleteConfirmation(BuildContext context) async {
    final title = list.title.trim().isNotEmpty ? list.title : 'Untitled List';

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: ListConstants.primaryColor,
              ),
              SizedBox(width: 8),
              Text('Delete List'),
            ],
          ),
          content: Text('Are you sure you want to delete "$title"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                await ListDB.deleteList(index);
                if (!context.mounted) return;
                Navigator.of(context).pop();
                onUpdate();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$title deleted'),
                    backgroundColor: ListConstants.primaryColor,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ListConstants.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = list.title.trim().isNotEmpty ? list.title : 'Untitled List';
    final description = list.description?.trim() ?? '';
    final completedCount = list.items.where((item) => item.isCompleted).length;
    final totalCount = list.items.length;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ListDetailScreen(listIndex: index),
          ),
        ).then((_) => onUpdate());
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(ListConstants.cardBorderRadius),
          boxShadow: [
            BoxShadow(
              color: ListConstants.lightPrimaryColor.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: list.isFavorite
                ? ListConstants.primaryColor
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(title, style: ListConstants.titleStyle)),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          list.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: list.isFavorite
                              ? ListConstants.primaryColor
                              : ListConstants.lightPrimaryColor,
                          size: ListConstants.iconSize,
                        ),
                        onPressed: () async {
                          await ListDB.toggleFavorite(index);
                          onUpdate();
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: ListConstants.lightPrimaryColor,
                          size: ListConstants.iconSize,
                        ),
                        onPressed: () {
                          ListBottomSheet.showAddListSheet(
                            context,
                            listBox: listBox,
                            editIndex: index,
                          ).then((_) => onUpdate());
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                          size: ListConstants.iconSize,
                        ),
                        onPressed: () => _showDeleteConfirmation(context),
                      ),
                    ],
                  ),
                ],
              ),
              if (description.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: ListConstants.descriptionStyle,
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.checklist_rounded,
                    size: 16,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$completedCount / $totalCount items completed',
                    style: ListConstants.itemCountStyle,
                  ),
                  const Spacer(),
                  Container(
                    width: ListConstants.progressBarWidth,
                    height: ListConstants.progressBarHeight,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: totalCount > 0
                          ? completedCount / totalCount
                          : 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: ListConstants.primaryColor,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
