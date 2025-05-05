import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/bar_chart.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart.dart';

class MoodData {
  final String label;
  final int moodLevel;
  final Color color;

  MoodData(this.label, this.moodLevel, this.color);
}

class DotsChart extends StatefulWidget {
  final DateTime startDate;
  DotsChart({Key? key, required this.startDate, required int displayMode}) : super(key: key);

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
  late int displayMode;

  @override
  void initState() {
    super.initState();
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    displayMode = parentState?.selectedTabIndex ?? 0;
    moodData = generateMoodData();
  }

  @override
  void didUpdateWidget(DotsChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    final newDisplayMode = parentState?.selectedTabIndex ?? 0;

    if(!DateUtils.isSameDay(
      oldWidget.startDate,widget.startDate) || displayMode != newDisplayMode) {
      setState(() {
        displayMode = newDisplayMode;
        moodData = generateMoodData();
      });
    }
  }

  List<MoodData> generateMoodData() {
    switch (displayMode) {
      case 1:  //Monthly
        final daysToShow = [1,4,8,12,16,20,24];
        return daysToShow.map((day) {
          DateTime date = DateTime(widget.startDate.year,widget.startDate.month,day);
          int moodLevel = Random().nextInt(5) + 1;
          return MoodData(day.toString(), moodLevel, getMoodColor(moodLevel));
        }).toList();
      case 2:  //Yearly
        return List.generate(7, (index) {
          final monthDate = DateTime(widget.startDate.year,widget.startDate.month - index);
          final monthName = DateFormat("MMM").format(monthDate);
          int moodLevel = Random().nextInt(5) + 1;
          return MoodData(monthName, moodLevel, getMoodColor(moodLevel));
        }).reversed.toList();
      default:  //Weekly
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
                    // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(numDays, (dayIndex) {
                      final data = moodData[dayIndex];
                         return Expanded(
                           child: Center(
                             child: data.moodLevel == moodLevel
                                 ? Container(
                               width: circleSize,
                               height: circleSize,
                               decoration: BoxDecoration(
                                 color: data.color,
                                 shape: BoxShape.circle,
                               ),
                             )
                                 : const SizedBox(width: circleSize, height: circleSize),

                           ),
                         );
                    }),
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
                              data.label,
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