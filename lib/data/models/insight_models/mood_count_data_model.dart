import 'package:flutter/material.dart';

class MoodCountData {
  final String mood;
  final DateTime date;

  MoodCountData({required this.date, required this.mood});

  factory MoodCountData.fromMap(Map<String, dynamic> map, String docId) {
    return MoodCountData(
      mood: map["mood"] ?? "",
      date: DateTime.tryParse(docId) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mood': mood,
      'date': date,
    };
  }

  @override
  String toString() => 'MoodChartData(mood: $mood, date: $date)';
}
