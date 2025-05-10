import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../../../data/models/insight_models/average_daily_mood_model.dart';

class AverageMoodChart extends StatelessWidget {
  final List<AverageDailyMoodModel> moods;

   AverageMoodChart({super.key, required this.moods});

  static const Map<int, Color> moodColors = {
    5: Color(0xFF4CAF50),
    4: Color(0xFF8BC34A),
    3: Color(0xFFFFC107),
    2: Color(0xFFFF9800),
    1: Color(0xFFF44336),
  };

  final List<Map<String, dynamic>> moodEmojis = [
    {"asset": "assets/pack/1_5.svg"},
    {"asset": "assets/pack/1_4.svg"},
    {"asset": "assets/pack/1_3.svg"},
    {"asset": "assets/pack/1_2.svg"},
    {"asset": "assets/pack/1_1.svg"},
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> moodList = moods.map((mood) {
      DateTime date = DateFormat("yyyy-MM-dd").parse(mood.date);
      String day = DateFormat('E').format(date);
      return {
        'day': day,
        'value': mood.value,
      };
    }).toList();

    return Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: Row(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: moodEmojis.map((emoji) {
                  return Center(
                    child: SvgPicture.asset(
                      emoji["asset"],
                      height: 30,
                      width: 30,
                    ),
                  );
                }).toList(),
              ),
              Expanded(
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceEvenly,
                    maxY: 5,
                    minY: 0,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          final value = moodList[groupIndex]["value"];
                          return BarTooltipItem(
                            "${moodList[groupIndex]["day"]}: ${value != 0 ? value : 'No data'}",
                            const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            if (value.toInt() >= 0 &&
                                value.toInt() < moodList.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  moodList[value.toInt()]["day"],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: const FlGridData(show: false),
                    barGroups: moodList.asMap().entries.map((entry) {
                      final index = entry.key;
                      final day = entry.value;
                      final value = day["value"];
                      final color = value > 0
                          ? moodColors[value] ?? Colors.grey
                          : Colors.grey;
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: value.toDouble(),
                            color: color,
                            width: 25,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}