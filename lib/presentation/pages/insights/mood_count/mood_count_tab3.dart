import 'package:flutter/material.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class MoodCountTab3 extends StatefulWidget {
  const MoodCountTab3({super.key});

  @override
  State<MoodCountTab3> createState() => _MoodCountTab3State();
}

class _MoodCountTab3State extends State<MoodCountTab3> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow,
      height: 50,
      width: 120,
    );
  }
}
