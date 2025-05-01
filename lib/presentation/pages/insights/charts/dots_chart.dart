import 'dart:math';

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

class DotsChart extends StatefulWidget {
  final DateTime startDate;
  DotsChart({Key? key, required this.startDate}) : super(key: key);

  static const Map<int, Color> moodColors = {
    5: Color(0xFF4CAF50),
    4: Color(0xFF8BC34A),
    3: Color(0xFFFFC107),
    2: Color(0xFFFF9800),
    1: Color(0xFFF44336),
  };

  @override
  State<DotsChart> createState() => _DotsChartState();
}

class _DotsChartState extends State<DotsChart> {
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildMoodColumn(),

              Container(
                width: 1,
                color: Colors.grey.withOpacity(0.3),
                margin: const EdgeInsets.symmetric(horizontal: 8),
              ),

              Expanded(
                child: buildCircleChart(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget buildMoodColumn() {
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

  Widget buildCircleChart() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double circleSize = 30.0;
        const int numSections = 5;
        final int numDays = moodData.length;

        return Stack(
          children: [

            // vertical_lines:
            Row(
              children: List.generate(numDays, (_) {
                return Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1),
                      ),
                    ),
                  ),
                );
              }),
            ),

            // main_chart:
            Column(
              children: List.generate(numSections, (sectionIndex) {
                final moodLevel = numSections - sectionIndex;
                return Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: moodData.map((data) {
                      return data.moodLevel == moodLevel
                          ? Container(
                        width: circleSize,
                        height: circleSize,
                        decoration: BoxDecoration(
                          color: data.color,
                          shape: BoxShape.circle,
                        ),
                      )
                          : const SizedBox(width: circleSize, height: circleSize);
                    }).toList(),
                  ),
                );
              })
                ..add(

                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: moodData.map((data) {
                        return Expanded(
                          child: Center(
                            child: Text(
                              data.day.toString(),
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w500,
                                fontSize: 15.sp,
                                color: context.colors.greyScale700,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                ),
            ),
          ],
        );
      },
    );
  }

}