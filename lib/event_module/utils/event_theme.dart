import 'package:flutter/material.dart';
import 'event_constants.dart';

class EventTheme {
  static ThemeData getDatePickerTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      colorScheme: const ColorScheme.light(
        primary: EventConstants.primaryColor,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: Colors.black,
      ),
    );
  }

  static ThemeData getTimePickerTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      colorScheme: const ColorScheme.light(
        primary: EventConstants.primaryColor,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: Colors.black,
      ),
    );
  }

  static BoxDecoration getCardDecoration({bool isFavorite = false}) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(EventConstants.largeRadius),
      boxShadow: [
        BoxShadow(
          color: EventConstants.lightPinkColor.withOpacity(0.15),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
      border: isFavorite
          ? Border.all(color: EventConstants.primaryColor, width: 2)
          : null,
    );
  }

  static BoxDecoration getHeaderDecoration() {
    return BoxDecoration(
      color: Colors.grey[50],
      borderRadius: BorderRadius.circular(EventConstants.defaultRadius),
    );
  }
}
