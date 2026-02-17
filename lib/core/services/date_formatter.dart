import 'package:easy_localization/easy_localization.dart';

class DateFormatter {
  static String formatToHoursMinutes(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime);
  }
}
