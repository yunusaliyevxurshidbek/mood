import 'package:flutter/material.dart';

class DailyActivityModel {
  final String icon;
  final String text;
  final int index;

  DailyActivityModel({
    required this.icon,
    required this.text,
    required this.index,
  });

  factory DailyActivityModel.fromJson(Map<String, dynamic> json) {
    return DailyActivityModel(
      icon: json['icon'] ?? '',
      text: json['text'] ?? '',
      index: json['index'] ?? 0,
    );
  }
}
