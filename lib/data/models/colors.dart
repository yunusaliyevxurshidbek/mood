import 'package:flutter/material.dart';
import 'color.dart';

class ColorsModel {
  ColorsModel(
      {required this.name,
      this.isPerimium = false,
      this.colors = const [],
      required this.id});

  final String name;
  final String id;
  final bool isPerimium;
  final List<ColorItem> colors;
}
