import 'package:flutter/material.dart';

String todayFormatDate(DateTime date) {
  final month = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ][date.month - 1];
  return 'Today, $month ${date.day}';
}
