import 'package:flutter/material.dart';
import 'package:mood_tracker/data/models/daily_activity_model.dart';

class EmojiCategoryModel {
  final String categoryName;
  final List<DailyActivityModel> emojis;

  EmojiCategoryModel({
    required this.categoryName,
    required this.emojis,
  });
}
