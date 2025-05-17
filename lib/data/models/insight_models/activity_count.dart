import 'package:flutter/material.dart';

class ActivityCountModel {
  final String categoryName;
  final DateTime date;
  final String emojiIcon;
  final String emojiText;

  ActivityCountModel({
    required this.categoryName,
    required this.date,
    required this.emojiIcon,
    required this.emojiText,
  });

  factory ActivityCountModel.fromMap(Map<String, dynamic> map) {
    return ActivityCountModel(
      categoryName: map['category_name'] ?? '',
      date: DateTime.parse(map['date']),
      emojiIcon: map['emoji_icon'] ?? '',
      emojiText: map['emoji_text'] ?? '',
    );
  }
}
