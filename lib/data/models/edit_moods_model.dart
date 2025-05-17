import 'package:flutter/material.dart';
import 'dart:ui';

class EditMoodsModel {
  final String id;
  final List<Color> colors;
  final bool isPremium;
  bool isSelected;

  EditMoodsModel({
    required this.id,
    required this.colors,
    this.isSelected = false,
    this.isPremium = false,
  });

  factory EditMoodsModel.fromMap(String docId, Map<String, dynamic> map) {
    final colorList = (map['colors'] as List)
        .map((hex) => Color(int.parse(hex.replaceFirst('#', '0xff'))))
        .toList();

    return EditMoodsModel(
      id: docId,
      colors: colorList,
      isPremium: map['isPremium'] ?? false,
    );
  }
}
