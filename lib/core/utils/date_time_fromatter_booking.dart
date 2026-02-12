import 'package:intl/intl.dart';
class DateTimeFormatter {
 static String formatDateTime(String dateTimeString) {
    final now = DateTime.now();
    final dateTime = DateTime.parse(dateTimeString);

    final formattedTime = DateFormat('dd MMM hh:mm a').format(dateTime);

    // Check difference in days
    final diff = dateTime
        .difference(DateTime(now.year, now.month, now.day))
        .inDays;

    String dayText;
    if (diff == 0) {
      dayText = 'Today';
    } else if (diff == 1) {
      dayText = 'Tomorrow';
    } else {
      dayText = DateFormat('EEE').format(dateTime); // e.g., Wed, Thu, etc.
    }

    return '$dayText, $formattedTime';
  }
}