import 'package:intl/intl.dart';

String formatDateTime(DateTime dateTime) {
  return DateFormat("MMM d - HH:mm").format(dateTime);
}
