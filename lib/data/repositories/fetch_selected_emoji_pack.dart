import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<String>> fetchSelectedEmojiPack(String? emojiThemeId) async {
  if (emojiThemeId == null) return [];

  final index = int.tryParse(emojiThemeId.split("_").last);
  if (index == null) return [];

  final documentId = 'K1xUW6PZxumvcMY6HExF';
  final collectionName = "emoji_${index + 1}";

  try {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('emojis')
        .doc(documentId)
        .collection(collectionName)
        .orderBy('position')
        .get();

    return querySnapshot.docs.map((doc) => doc['svg'] as String).toList();
  } catch (e) {
    print("Error fetching selected emoji pack: $e");
    return [];
  }
}
