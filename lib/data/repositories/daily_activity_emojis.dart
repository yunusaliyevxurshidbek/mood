import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/data/models/daily_activity_model.dart';
import '../models/daily_activity_category_model.dart';

Future<List<EmojiCategoryModel>> getAllEmojis() async {
  final snapshot = await FirebaseFirestore.instance
      .collection('32_emojis')
      .doc('ZmEESjdZmUq9kASxWwcD')
      .get();

  final categories = [
    'emotions',
    'work',
    'school',
    "health",
    "sleep",
    "food",
    "hobbies",
    "social",
    "better-me",
    "productivity",
    "chores",
    "weather",
    "sports"
  ];

  List<EmojiCategoryModel> result = [];

  for (var categoryName in categories) {
    final emojiSnapshot = await FirebaseFirestore.instance
        .collection('32_emojis')
        .doc('ZmEESjdZmUq9kASxWwcD')
        .collection(categoryName)
        .orderBy('index')
        .get();

    final emojis = emojiSnapshot.docs.map((doc) {
      return DailyActivityModel.fromJson(doc.data());
    }).toList();

    result.add(
      EmojiCategoryModel(
        categoryName: categoryName,
        emojis: emojis,
      ),
    );
  }

  return result;
}
