import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart.dart';


class MoodData {
  final String label;
  final int moodLevel;
  final Color color;

  MoodData(this.label, this.moodLevel, this.color);
}

class BarChartOfMoodChart extends StatefulWidget {
  final DateTime startDate;
  BarChartOfMoodChart({Key? key, required this.startDate}) : super(key: key);

  static const Map<int, Color> moodColors = {
    5: Color(0xFF4CAF50),
    4: Color(0xFF8BC34A),
    3: Color(0xFFFFC107),
    2: Color(0xFFFF9800),
    1: Color(0xFFF44336),
  };

  @override
  State<BarChartOfMoodChart> createState() => _BarChartOfMoodChartState();
}

class _BarChartOfMoodChartState extends State<BarChartOfMoodChart> {
  late List<MoodData> moodData;
  late int displayMode;

  @override
  void initState() {
    super.initState();
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    displayMode = parentState?.selectedTabIndex ?? 0;
    moodData = generateMoodData();
  }

  @override
  void didUpdateWidget(BarChartOfMoodChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    final newDisplayMode = parentState?.selectedTabIndex ?? 0;

    if (!DateUtils.isSameDay(
        oldWidget.startDate, widget.startDate) || displayMode != newDisplayMode ) {
      setState(() {
        displayMode = newDisplayMode;
        moodData = generateMoodData();
      });
    }
  }

  List<MoodData> generateMoodData() {
    switch (displayMode) {
      case 1: // Monthly
        final daysToShow = [1, 4, 8, 12, 16, 20, 24];
        return daysToShow.map((day) {
          DateTime date = DateTime(widget.startDate.year, widget.startDate.month, day);
          int moodLevel = Random().nextInt(5) + 1;
          return MoodData(day.toString(), moodLevel, getMoodColor(moodLevel));
        }).toList();

      case 2: // Yearly
        return List.generate(7, (index) {
          final monthDate = DateTime(widget.startDate.year, widget.startDate.month - index);
          final monthName = DateFormat("MMM").format(monthDate);
          int moodLevel = Random().nextInt(5) + 1;
          return MoodData(monthName, moodLevel, getMoodColor(moodLevel));
        }).reversed.toList();

      default: // Weekly
        final startDate = widget.startDate;
        return List.generate(7, (index) {
          DateTime date = startDate.add(Duration(days: index));
          int moodLevel = Random().nextInt(5) + 1;
          return MoodData(date.day.toString(), moodLevel, getMoodColor(moodLevel));
        });
    }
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
                  final data = moodData[value.toInt()];
                  return Container(
                    margin: const EdgeInsets.only(top: 8),
                    child: Text(
                      data.label,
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