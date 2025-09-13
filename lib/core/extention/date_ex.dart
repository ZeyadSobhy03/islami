import 'package:intl/intl.dart';

extension TimePartsExtension on String {
  String get to12HourTimeOnly {
    try {
      final inputFormat = DateFormat("HH:mm");
      final outputFormat = DateFormat("hh:mm");
      final dateTime = inputFormat.parse(this);
      return outputFormat.format(dateTime);
    } catch (e) {
      return this;
    }
  }

  String get amPmOnly {
    try {
      final inputFormat = DateFormat("HH:mm");
      final outputFormat = DateFormat("a");
      final dateTime = inputFormat.parse(this);
      return outputFormat.format(dateTime);
    } catch (e) {
      return '';
    }
  }
}
