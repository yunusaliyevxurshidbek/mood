import 'package:flutter/material.dart';

abstract class MoodChartEvent {}

class LoadMoodData extends MoodChartEvent {
  final DateTime selectedDate;
  final int selectedTabIndex;

  LoadMoodData({required this.selectedDate, required this.selectedTabIndex});
}
