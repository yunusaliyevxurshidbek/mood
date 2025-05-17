import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mood_tracker/data/models/insight_models/mood_count_data_model.dart';

class RadarChartPage extends StatelessWidget {
  final List<MoodCountData> moodData;
  RadarChartPage({Key? key, required this.moodData}) : super(key: key);

  final List<String> moodTypes = ["Bad", "Not Good", "Okay", "Good", "Great"];

  @override
  Widget build(BuildContext context) {
    final counts = <String, int>{for (var type in moodTypes) type: 0};

    for (var entry in moodData) {
      final key = entry.mood.trim();
      if (counts.containsKey(key)) {
        counts[key] = counts[key]! + 1;
      }
    }

    final values = moodTypes.map((type) => counts[type]!).toList();
    final totalScore = values.fold(0, (sum, v) => sum + v);

    final List<String> svgPaths = [
      'assets/pack/1_1.svg',
      'assets/pack/1_2.svg',
      'assets/pack/1_3.svg',
      'assets/pack/1_4.svg',
      'assets/pack/1_5.svg',
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            height: 260,
            width: 260,
            child: Stack(
              children: [
                RadarChart(
                  RadarChartData(
                    radarShape: RadarShape.polygon,
                    borderData: FlBorderData(show: false),
                    radarBorderData: BorderSide.none,
                    tickCount: 5,
                    tickBorderData: BorderSide(color: Colors.green, width: 0.5),
                    gridBorderData: BorderSide(
                        color: Colors.green.withOpacity(0.1), width: 1),
                    ticksTextStyle: const TextStyle(color: Colors.transparent),
                    titleTextStyle: const TextStyle(color: Colors.transparent),
                    dataSets: [
                      RadarDataSet(
                        fillColor: Colors.green.withOpacity(0.4),
                        borderColor: Colors.green,
                        entryRadius: 3,
                        dataEntries: values
                            .map((v) => RadarEntry(value: v.toDouble()))
                            .toList(),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Text(
                    totalScore.toString(),
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                ...List.generate(values.length, (index) {
                  final angle =
                      (index * (2 * math.pi / values.length)) - math.pi / 2;
                  const radius = 105;
                  final dx = radius * math.cos(angle);
                  final dy = radius * math.sin(angle);

                  return Positioned(
                    left: 125 + dx - 20,
                    top: 125 + dy - 20,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: SvgPicture.asset(
                            svgPaths[index],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${values[index]}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
