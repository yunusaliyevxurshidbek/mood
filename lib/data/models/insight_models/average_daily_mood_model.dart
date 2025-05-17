import 'package:flutter/material.dart';

class AverageDailyMoodModel {
  final String date;
  final String mood;

  int get value {
    switch (mood) {
      case 'Great':
        return 5;
      case 'Good':
        return 4;
      case 'Okay':
        return 3;
      case 'Not Good':
        return 2;
      case 'Bad':
        return 1;
      default:
        return 0;
    }
  }

  AverageDailyMoodModel({
    required this.date,
    required this.mood,
  });

  factory AverageDailyMoodModel.fromMap(Map<String, dynamic> map, String id) {
    return AverageDailyMoodModel(
      date: id,
      mood: map['mood'] ?? 'None',
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date,
        'mood': mood,
        'value': value,
      };
}
