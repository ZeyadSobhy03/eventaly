import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String get getMonthFromDate {
    DateFormat formatter = DateFormat('MMMM');
    return formatter.format(this);
  }

  String get toFormatDate {
    DateFormat formatter = DateFormat('dd/MM/yyyy');
    return formatter.format(this);
  }
  String get toFormatDateWithTime {
    DateFormat formatter = DateFormat('hh:mm a');
    return formatter.format(this);
  }
  String get getTime{
    DateFormat formatter = DateFormat('hh:mm a');
    return formatter.format(this);

  }
}
