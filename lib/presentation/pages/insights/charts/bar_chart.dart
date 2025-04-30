import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';


class MoodData {
  final int day;
  final int moodLevel;
  final Color color;

  MoodData(this.day, this.moodLevel, this.color);
}

class MoodChart extends StatefulWidget {
  final DateTime startDate;
  MoodChart({Key? key, required this.startDate}) : super(key: key);

  static const Map<int, Color> moodColors = {
    5: Color(0xFF4CAF50),
    4: Color(0xFF8BC34A),
    3: Color(0xFFFFC107),
    2: Color(0xFFFF9800),
    1: Color(0xFFF44336),
  };

  @override
  State<MoodChart> createState() => _MoodChartState();
}

class _MoodChartState extends State<MoodChart> {
  late List<MoodData> moodData;

  @override
  void initState() {
    super.initState();
    moodData = generateMoodData();
  }

  List<MoodData> generateMoodData() {
    return List.generate(7, (index) {
      DateTime date = widget.startDate.subtract(Duration(days: widget.startDate.weekday - 1)).add(Duration(days: index));
      int moodLevel = Random().nextInt(5) + 1;
      return MoodData(date.day, moodLevel, getMoodColor(moodLevel));
    });
  }

  static const Map<int, Color> moodColors = {
    5: Color(0xFF4CAF50),
    4: Color(0xFF8BC34A),
    3: Color(0xFFFFC107),
    2: Color(0xFFFF9800),
    1: Color(0xFFF44336),
  };

  Color getMoodColor(int moodLevel) {
    return moodColors[moodLevel] ?? Colors.grey;
  }

  final List<Map<String, dynamic>> moodEmojis = [
    {"asset": "assets/pack/1_5.svg", "color": const Color(0xFF4CAF50)},
    {"asset": "assets/pack/1_4.svg", "color": const Color(0xFF8BC34A)},
    {"asset": "assets/pack/1_3.svg", "color": const Color(0xFFFFC107)},
    {"asset": "assets/pack/1_2.svg", "color": const Color(0xFFFF9800)},
    {"asset": "assets/pack/1_1.svg", "color": const Color(0xFFF44336)},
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
              buildMoodColum(),
              Expanded(
                child: buildBarChart(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget buildMoodColum() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: moodEmojis.map((mood) {
        return Center(
          child: SvgPicture.asset(
            height: 30,
            width: 30,
            mood["asset"],
          ),
        );
      }).toList(),
    );
  }

  Widget buildBarChart(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceEvenly,
        maxY: 5,
        minY: 0,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final moodLevel = moodData[groupIndex].moodLevel;
              String emoji = moodEmojis.reversed.toList()[moodLevel - 1]["emoji"];
              return BarTooltipItem(
                emoji,
                const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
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
                if (value.toInt() >= 0 && value.toInt() < moodData.length) {
                  return Container(
                    margin: const EdgeInsets.only(top: 8),
                    child: Text(
                      moodData[value.toInt()].day.toString(),
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                        color: context.colors.greyScale700,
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
        barGroups: moodData.asMap().entries.map((entry) {
          final index = entry.key;
          final data = entry.value;
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: data.moodLevel.toDouble(),
                color: data.color,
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
    );
  }
}