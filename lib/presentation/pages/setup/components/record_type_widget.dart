import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mood_tracker/core/services/log_service.dart';

Future<Map<String, List<String>>> fetchEmojis() async {
  final firestore = FirebaseFirestore.instance;

  final collectionRef = firestore.collection('32_emojis');
  final docSnapshot = await collectionRef.limit(1).get();

  if (docSnapshot.docs.isEmpty) return {};

  final docId = docSnapshot.docs.first.id;

  final List<String> subCollections = [
    'emotions',
    'work',
    "better-me",
    "chores",
    "food",
    "health",
    "hobbies",
    "productivity",
    "school",
    "sleep",
    "social",
    "sports",
    "weather",
  ]; // agar boshqalar ham bo‘lsa qo‘shasiz

  Map<String, List<String>> finalMap = {};

  for (String subCollection in subCollections) {
    final subColRef = collectionRef.doc(docId).collection(subCollection);
    final subColSnapshot = await subColRef.get();

    List<String> texts = subColSnapshot.docs
        .map((e) => e['text']?.toString() ?? '')
        .where((text) => text.isNotEmpty)
        .toList();

    finalMap[subCollection] = texts;

    LogService.i('💡 $subCollection: $texts');
  }

  return finalMap;
}
