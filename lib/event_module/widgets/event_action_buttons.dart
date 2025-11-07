import 'package:doit_app/event_module/utils/event_bottom_sheet.dart';
import 'package:doit_app/event_module/utils/event_function.dart';
import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:hive/hive.dart';
import '../utils/event_constants.dart';
import '../utils/event_dialogs.dart';

class EventActionButtons extends StatelessWidget {
  final EventModel event;
  final int eventIndex;
  final Box<EventModel> eventBox; // ✅ FIXED - Added generic type
  final VoidCallback onUpdate;
  final bool isCompact;

  const EventActionButtons({
    super.key,
    required this.event,
    required this.eventIndex,
    required this.eventBox,
    required this.onUpdate,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = isCompact
        ? EventConstants.iconSizeSmall
        : EventConstants.iconSizeMedium;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(
            event.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: event.isFavorite
                ? EventConstants.primaryColor
                : EventConstants.lightPinkColor,
            size: iconSize,
          ),
          onPressed: () async {
            await EventDB.toggleFavorite(eventIndex);
            onUpdate();
          },
          padding: isCompact ? EdgeInsets.zero : null,
          constraints: isCompact ? const BoxConstraints() : null,
        ),
        if (isCompact) const SizedBox(width: 4),
        IconButton(
          icon: Icon(
            Icons.edit_outlined,
            color: EventConstants.lightPinkColor,
            size: iconSize,
          ),
          onPressed: () {
            EventBottomSheet.showAddEventSheet(
              context,
              eventBox: eventBox,
              editIndex: eventIndex,
            ).then((_) => onUpdate());
          },
          padding: isCompact ? EdgeInsets.zero : null,
          constraints: isCompact ? const BoxConstraints() : null,
        ),
        if (isCompact) const SizedBox(width: 4),
        IconButton(
          icon: Icon(Icons.delete_outline, color: Colors.red, size: iconSize),
          onPressed: () {
            final title = event.title.trim().isNotEmpty
                ? event.title
                : 'Untitled Event';
            EventDialogs.showDeleteConfirmation(
              context,
              eventIndex,
              title,
              onUpdate,
            );
          },
          padding: isCompact ? EdgeInsets.zero : null,
          constraints: isCompact ? const BoxConstraints() : null,
        ),
      ],
    );
  }
}
