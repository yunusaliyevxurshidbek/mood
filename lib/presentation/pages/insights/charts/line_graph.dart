import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

class MoodData {
  final int day;
  final int moodLevel;
  final Color color;

  MoodData(this.day, this.moodLevel, this.color);
}

class LineGraph extends StatefulWidget {
  final DateTime startDate;
  LineGraph({Key? key, required this.startDate}) : super(key: key);

  static const Map<int, Color> moodColors = {
    5: Color(0xFF4CAF50),
    4: Color(0xFF8BC34A),
    3: Color(0xFFFFC107),
    2: Color(0xFFFF9800),
    1: Color(0xFFF44336),
  };

  @override
  State<LineGraph> createState() => _LineGraphState();
}

class _LineGraphState extends State<LineGraph> {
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
        Expanded(
          child: Row(
            spacing: 5,
            children: [
              buildMoodColum(),
              Expanded(
                child: buildLineChart(context),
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

  Widget buildLineChart(BuildContext context) {
    return LineChart(
      LineChartData(
        maxY: 5,
        minY: 0,
        lineTouchData: LineTouchData(
          enabled: true,
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (List<LineBarSpot> touchedSpots) {
              return touchedSpots.map((spot) {
                final moodLevel = moodData[spot.x.toInt()].moodLevel;
                String emoji = '$moodLevel';
                return LineTooltipItem(
                  emoji,
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                );
              }).toList();
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: AxisTitles(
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
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: moodData.asMap().entries.map((entry) {
              final index = entry.key;
              final data = entry.value;
              return FlSpot(index.toDouble(), data.moodLevel.toDouble());
            }).toList(),
            isCurved: false,
            color: const Color(0xFF4CAF50),
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) {
                return FlDotCirclePainter(
                  radius: 6,
                  color: moodData[index].color,
                  strokeWidth: 2,
                  strokeColor: Colors.white,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              color: const Color(0xFF4CAF50).withOpacity(0.2),
            ),
          ),
        ],
      ),
    );
  }
}
