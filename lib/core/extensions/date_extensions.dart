import 'package:intl/intl.dart';

extension DateExtensions on DateTime {
  String formatToString([String pattern = 'dd MMM yyyy']) {
    return DateFormat(pattern).format(this);
  }

  String formatToTime() {
    return DateFormat('hh:mm a').format(this);
  }

  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}
