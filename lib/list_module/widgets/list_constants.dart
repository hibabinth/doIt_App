import 'package:flutter/material.dart';

class ListConstants {
  // Colors
  static const Color primaryColor = Color.fromARGB(255, 221, 83, 104);
  static const Color lightPrimaryColor = Color(0xFFFFA7A7);
  static const Color backgroundColor = Color(0xFFF5F5F5);

  // Text Styles
  static const TextStyle titleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static TextStyle descriptionStyle = TextStyle(
    fontSize: 13,
    color: Colors.grey[600],
  );

  static TextStyle itemCountStyle = TextStyle(
    fontSize: 12,
    color: Colors.grey[500],
  );

  // Dimensions
  static const double cardBorderRadius = 16.0;
  static const double iconSize = 22.0;
  static const double progressBarHeight = 6.0;
  static const double progressBarWidth = 60.0;
}
