import 'package:intl/intl.dart';

extension NullableDateFormat on DateFormat {
  String formatNullable(DateTime? date, {String replacementIfNull = ''}) {
    return date == null ? replacementIfNull : format(date);
  }
}
