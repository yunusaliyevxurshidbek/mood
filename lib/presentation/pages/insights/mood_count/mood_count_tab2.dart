import 'package:flutter/material.dart';

import '../charts/radar_chart.dart';

class MoodCountTab2 extends StatefulWidget {
  const MoodCountTab2({super.key});

  @override
  State<MoodCountTab2> createState() => _MoodCountTab2State();
}

class _MoodCountTab2State extends State<MoodCountTab2> {
  @override
  Widget build(BuildContext context) {
    return  RadarChartPage();
  }
}
