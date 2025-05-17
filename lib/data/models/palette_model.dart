import 'package:flutter/material.dart';

class PaletteColor {
  final String hex;
  final int position;

  PaletteColor({required this.hex, required this.position});

  factory PaletteColor.fromMap(Map<String, dynamic> map) {
    return PaletteColor(
      hex: map['hex'] as String,
      position: map['position'] as int,
    );
  }
}
