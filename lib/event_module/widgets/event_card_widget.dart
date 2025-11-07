import 'package:flutter/material.dart';
import 'package:doit_app/db/db_models.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../utils/event_constants.dart';
import '../utils/event_theme.dart';
import 'event_action_buttons.dart';

class EventCardWidget extends StatelessWidget {
  final EventModel event;
  final int eventIndex;
  final Box<EventModel> eventBox; // ✅ FIXED: typed Box
  final VoidCallback onUpdate;
  final bool isCompact;

  const EventCardWidget({
    super.key,
    required this.event,
    required this.eventIndex,
    required this.eventBox, // ✅ FIXED type consistency
    required this.onUpdate,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final title = event.title.trim().isNotEmpty
        ? event.title
        : 'Untitled Event';
    final startTime = DateFormat('h:mm a').format(event.eventStartTime);
    final endTime = DateFormat('h:mm a').format(event.eventEndTime);

    if (isCompact) {
      return _buildCompactCard(title, startTime, endTime);
    }

    return _buildFullCard(title, startTime, endTime);
  }

  Widget _buildFullCard(String title, String startTime, String endTime) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: EventTheme.getCardDecoration(isFavorite: event.isFavorite),
      child: Padding(
        padding: const EdgeInsets.all(EventConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 50,
                  decoration: BoxDecoration(
                    color: EventConstants.primaryColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: EventConstants.titleTextStyle),
                      const SizedBox(height: 4),
                      _buildTimeRow(startTime, endTime),
                    ],
                  ),
                ),
                EventActionButtons(
                  event: event,
                  eventIndex: eventIndex,
                  eventBox: eventBox, // ✅ type safe
                  onUpdate: onUpdate,
                ),
              ],
            ),
            if (event.description != null && event.description!.isNotEmpty)
              _buildDescription(),
            if (event.location != null && event.location!.isNotEmpty)
              _buildLocation(),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactCard(String title, String startTime, String endTime) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
        border: event.isFavorite
            ? Border.all(color: EventConstants.primaryColor, width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 40,
            decoration: BoxDecoration(
              color: EventConstants.primaryColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: EventConstants.primaryColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                _buildTimeRow(startTime, endTime, isCompact: true),
              ],
            ),
          ),
          EventActionButtons(
            event: event,
            eventIndex: eventIndex,
            eventBox: eventBox, // ✅ type safe
            onUpdate: onUpdate,
            isCompact: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTimeRow(
    String startTime,
    String endTime, {
    bool isCompact = false,
  }) {
    return Row(
      children: [
        Icon(Icons.access_time, size: isCompact ? 12 : 14, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          '$startTime - $endTime',
          style: TextStyle(
            fontSize: isCompact ? 12 : 13,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 8),
      child: Text(
        event.description!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: EventConstants.subtitleTextStyle,
      ),
    );
  }

  Widget _buildLocation() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 8),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              event.location!,
              style: EventConstants.subtitleTextStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
