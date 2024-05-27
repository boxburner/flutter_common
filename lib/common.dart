
  import 'package:intl/intl.dart'; // Add this import statement
class KreaticCommon {

  static final DateFormat formaterForDay = DateFormat('dd.MM.yyyy');
  static final DateFormat formaterForHour = DateFormat('HH:mm');
  static final DateFormat formaterForFile = DateFormat('HHmmss');
  static final DateFormat formaterForDayWithHour = DateFormat('dd.MM.yy HH:mm');
  static final DateTime never = DateTime(1900, 1, 1);
  static final DateTime infinityDate = DateTime(4999, 1, 1);
  static final RegExp decimalRegex = RegExp(r'^(\d+)?\.?\d{0,2}');

  static DateTime startOfDay(DateTime selectedDate) {
    return DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
  }
  static DateTime endOfDay(DateTime selectedDate) {
    return DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
  }

  static DateTime tomorrow(DateTime selectedDate) {
    return DateTime(selectedDate.year, selectedDate.month, selectedDate.day)
        .add(const Duration(days: 1));
  }

  static String truncate(String text,
      {int length = 7, String omission = '...'}) {
    if (length >= text.length) {
      return text;
    }
    return text.replaceRange(length, text.length, omission);
  }
}
