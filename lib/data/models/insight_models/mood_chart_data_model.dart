import 'package:flutter/material.dart';

class MoodChartData {
  final String mood;
  final DateTime date;

  MoodChartData({required this.date, required this.mood});

  factory MoodChartData.fromMap(Map<String, dynamic> map, String docId) {
    return MoodChartData(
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
