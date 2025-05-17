import 'package:flutter/material.dart';

class Ringtone {
  final String name;
  final String fileName;

  Ringtone({required this.name, required this.fileName});

  @override
  String toString() => name;
}
