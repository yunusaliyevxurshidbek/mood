import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/edit_moods_model.dart';
import '../models/palette_model.dart';

Future<List<EditMoodsModel>> fetchAllPalettes(String documentId) async {
  List<EditMoodsModel> palettes = [];

  for (int i = 1; i <= 5; i++) {
    final paletteName = 'palette_$i';

    final snapshot = await FirebaseFirestore.instance
        .collection('emoji_colors')
        .doc(documentId)
        .collection(paletteName)
        .get();

    final colors = snapshot.docs
        .map((doc) => PaletteColor.fromMap(doc.data()))
        .toList()
      ..sort((a, b) => a.position.compareTo(b.position));

    final colorList = colors.map((e) => _hexToColor(e.hex)).toList();

    palettes.add(
      EditMoodsModel(
        id: paletteName, // ← bu yerda id sifatida palette nomini beryapmiz
        colors: colorList,
        isPremium: i >= 4,
        isSelected: false,
      ),
    );
  }

  return palettes;
}

Color _hexToColor(String hex) {
  hex = hex.replaceAll('#', '');
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  return Color(int.parse(hex, radix: 16));
}
