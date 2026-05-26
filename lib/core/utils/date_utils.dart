import 'package:intl/intl.dart';

class DateUtils {
  DateUtils._();

  static final DateFormat _displayFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _timeFormat = DateFormat('hh:mm a');
  static final DateFormat _apiDateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _apiDateTimeFormat = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
  static final DateFormat _dayFormat = DateFormat('EEEE');
  static final DateFormat _shortDayFormat = DateFormat('EEE');
  static final DateFormat _monthFormat = DateFormat('MMMM');

  static String formatDate(DateTime date) {
    return _displayFormat.format(date);
  }

  static String formatTime(DateTime date) {
    return _timeFormat.format(date);
  }

  static String formatApiDate(DateTime date) {
    return _apiDateFormat.format(date);
  }

  static String formatApiDateTime(DateTime date) {
    return _apiDateTimeFormat.format(date);
  }

  static String formatDay(DateTime date) {
    return _dayFormat.format(date);
  }

  static String formatShortDay(DateTime date) {
    return _shortDayFormat.format(date);
  }

  static String formatMonth(DateTime date) {
    return _monthFormat.format(date);
  }

  static String formatSlot(DateTime date) {
    return '${_shortDayFormat.format(date)}, ${_displayFormat.format(date)} at ${_timeFormat.format(date)}';
  }

  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 1) {
      return 'Just now';
    }
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    }
    if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    }
    return formatDate(date);
  }

  static List<DateTime> getNext7Days() {
    final now = DateTime.now();
    return List.generate(7, (index) => now.add(Duration(days: index)));
  }

  static List<DateTime> generateTimeSlots({
    required DateTime date,
    int startHour = 8,
    int endHour = 20,
    int intervalMinutes = 60,
  }) {
    final slots = <DateTime>[];
    DateTime current = DateTime(date.year, date.month, date.day, startHour);
    final end = DateTime(date.year, date.month, date.day, endHour);

    while (current.isBefore(end)) {
      slots.add(current);
      current = current.add(Duration(minutes: intervalMinutes));
    }
    return slots;
  }

  static DateTime parseApiDate(String dateStr) {
    try {
      return _apiDateTimeFormat.parse(dateStr);
    } catch (_) {
      try {
        return _apiDateFormat.parse(dateStr);
      } catch (_) {
        return DateTime.now();
      }
    }
  }

  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year && date.month == tomorrow.month && date.day == tomorrow.day;
  }

  static String getDayLabel(DateTime date) {
    if (isToday(date)) return 'Today';
    if (isTomorrow(date)) return 'Tomorrow';
    return formatShortDay(date);
  }
}
