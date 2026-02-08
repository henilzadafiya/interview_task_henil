import 'package:intl/intl.dart';

class DateHelper {
  DateHelper._();

  static String getMeetingTitle(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selected = DateTime(date.year, date.month, date.day);

    if (selected == today) return "Today's Meetings";
    if (selected == today.subtract(const Duration(days: 1))) {
      return "Yesterday's Meetings";
    }
    if (selected == today.add(const Duration(days: 1))) {
      return "Tomorrow's Meetings";
    }

    final day = date.day;
    final suffix = _getOrdinalSuffix(day);
    final month = DateFormat('MMMM').format(date);
    return "$day$suffix $month Meetings";
  }

  static String _getOrdinalSuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  static String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  static String formatDisplayDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDayName(DateTime date) {
    return DateFormat('EEE').format(date);
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }

  static bool isPast(DateTime dateTime) {
    return dateTime.isBefore(DateTime.now());
  }
}
