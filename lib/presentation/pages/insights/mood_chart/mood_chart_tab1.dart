import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/components/week_navigator.dart';

import '../charts/bar_chart.dart';


class MoodChartTab1 extends StatefulWidget {
  const MoodChartTab1({super.key});

  @override
  State<MoodChartTab1> createState() => _MoodChartTab1State();
}

class _MoodChartTab1State extends State<MoodChartTab1> with TickerProviderStateMixin{
  DateTime selectedDate = DateTime.now();


  void _changeWeek(DateTime newDate) {
    setState(() {
      selectedDate = newDate;
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(6.r),
          bottomRight: Radius.circular(6.r),
        ),
      ),
      child: Column(
        spacing: 10,
        children: [

          //! week_navigator:
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 16),
             child: WeekNavigator(
              selectedDate: selectedDate,
              onWeekChanged: _changeWeek,
                       ),
           ),

          //! bar_chart:
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 260,
            color: context.colors.onPrimary,
              child: MoodChart(startDate: selectedDate)
          ),
        ],
      ),
    );
  }
}