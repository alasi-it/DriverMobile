import 'package:easy_localization/easy_localization.dart';

class DateTimeHelper {
  static const _placeholder = '-';

  /// e.g. 24 October, 2026
  static String formatDate(DateTime? date, String locale) =>
      _format(date, 'dd MMMM, yyyy', locale);

  /// e.g. 09:30 AM
  static String formatTime(DateTime? date, String locale) =>
      _format(date, 'hh:mm a', locale);

  /// e.g. 04 August - 02:23 PM
  static String formatDateTime(DateTime? date, String locale) =>
      _format(date, 'dd MMMM - hh:mm a', locale);

  static String _format(DateTime? date, String pattern, String locale) {
    if (date == null) return _placeholder;
    return DateFormat(pattern, locale).format(date);
  }
}
