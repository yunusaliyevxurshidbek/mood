import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AverageMoodChart extends StatelessWidget {
  AverageMoodChart({super.key});

  final List<Map<String, dynamic>> moodList = [
    {"day": "Mon", "value": 5},
    {"day": "Tue", "value": 4},
    {"day": "Wed", "value": 3},
    {"day": "Thu", "value": 2},
    {"day": "Fri", "value": 1},
    {"day": "Sat", "value": 4},
    {"day": "Sun", "value": 3},
  ];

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
    return Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: Row(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //! emoji_column:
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

              //! bar_chart:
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
                          final moodLevel = moodList[groupIndex]["value"];
                          return BarTooltipItem(
                            "${moodList[groupIndex]["day"]}: $moodLevel",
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
                            if (value.toInt() >= 0 && value.toInt() < moodList.length) {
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
                      final color = moodColors[value]!;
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