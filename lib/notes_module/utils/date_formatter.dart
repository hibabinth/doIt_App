import 'package:intl/intl.dart';

class DateFormatter {
  static String formatNoteDate(DateTime date) {
    return DateFormat('MMM dd, yyyy • h:mm a').format(date);
  }

  static String formatDetailDate(DateTime date) {
    return DateFormat('MMMM dd, yyyy • h:mm a').format(date);
  }
}
