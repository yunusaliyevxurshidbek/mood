import 'package:flutter/material.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/gauge_chart.dart';

class MoodCountTab1 extends StatefulWidget {
  const MoodCountTab1({super.key});

  @override
  State<MoodCountTab1> createState() => _MoodCountTab1State();
}

class _MoodCountTab1State extends State<MoodCountTab1> {
  @override
  Widget build(BuildContext context) {
    return  GaugeChart();
  }
}
