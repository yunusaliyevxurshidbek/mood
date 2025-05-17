import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Post {
  final String icon;
  final String title;
  final DateTime dateTime;
  final String formattedDateTime;
  final List<String> tags;
  final String note;
  final String? audio;
  final List<String> images;

  Post({
    required this.icon,
    required this.title,
    required this.dateTime,
    required this.tags,
    required this.note,
    this.audio,
    required this.images,
  }) : formattedDateTime = DateFormat("MMM d - HH:mm").format(dateTime);
}
