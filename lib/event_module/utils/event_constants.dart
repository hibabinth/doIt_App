import 'package:flutter/material.dart';

class EventConstants {
  // Colors
  static const Color primaryColor = Color.fromARGB(255, 221, 83, 104);
  static const Color lightPinkColor = Color(0xFFFFA7A7);
  static const Color backgroundColor = Color(0xFFF5F5F5);

  // Text Styles
  static const TextStyle titleTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static const TextStyle subtitleTextStyle = TextStyle(
    fontSize: 13,
    color: Colors.grey,
  );

  static const TextStyle headerTextStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  // Spacing
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  // Border Radius
  static const double defaultRadius = 12.0;
  static const double largeRadius = 16.0;
  static const double smallRadius = 8.0;

  // Sizes
  static const double iconSizeMedium = 22.0;
  static const double iconSizeSmall = 18.0;
  static const double cardElevation = 6.0;
}
