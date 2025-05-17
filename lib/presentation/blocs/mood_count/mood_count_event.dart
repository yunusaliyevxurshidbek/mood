import 'package:flutter/material.dart';

abstract class MoodCountEvent {}

class LoadMoodCountData extends MoodCountEvent {
  final DateTime selectedDate;
  final int selectedTabIndex;

  LoadMoodCountData(
      {required this.selectedDate, required this.selectedTabIndex});
}
