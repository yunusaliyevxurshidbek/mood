import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/line_graph.dart';

import '../components/week_navigator.dart';

class MoodChartTab2 extends StatefulWidget {
  const MoodChartTab2({super.key});

  @override
  State<MoodChartTab2> createState() => _MoodChartTab2State();
}

class _MoodChartTab2State extends State<MoodChartTab2> {

  DateTime selectedDate = DateTime.now();


  void _changeWeek(DateTime newDate) {
    setState(() {
      selectedDate = newDate;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(6.r),
          bottomRight: Radius.circular(6.r),
        ),
        color: context.colors.onPrimary,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 5),
      child: Column(
        spacing: 20,
        children: [
          //! week_navigator:
          WeekNavigator(
            selectedDate: selectedDate,
            onWeekChanged: _changeWeek,
          ),

          Container(
            height: 260,
              child: LineGraph(startDate: selectedDate
              )
          ),
        ],
      ),
    );
  }
}