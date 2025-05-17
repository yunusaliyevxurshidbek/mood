import 'package:flutter/material.dart';

abstract class MoodDataEvent {}

class LoadCurrentMonthMoodData extends MoodDataEvent {
  final DateTime date;
  LoadCurrentMonthMoodData({required this.date});
}

class LoadCurrentYearMoodData extends MoodDataEvent {
  final int year;
  LoadCurrentYearMoodData({required this.year});
}
