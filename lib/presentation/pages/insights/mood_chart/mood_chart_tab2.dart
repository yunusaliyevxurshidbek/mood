import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/line_graph.dart';
import '../components/week_navigator.dart';
import 'mood_chart.dart';

class MoodChartTab2 extends StatefulWidget {
  const MoodChartTab2({super.key});

  @override
  State<MoodChartTab2> createState() => _MoodChartTab2State();
}

class _MoodChartTab2State extends State<MoodChartTab2> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    final selectedDate = parentState?.selectedDate ?? DateTime.now();
    final selectedTabIndex = parentState?.selectedTabIndex ?? 0;

    DateTime startDate;
    if (selectedTabIndex == 1) {
      startDate = DateTime(selectedDate.year, selectedDate.month, 1);
    } else if (selectedTabIndex == 2) {
      startDate = DateTime(selectedDate.year, selectedDate.month, 1);
    } else {
      startDate =
          selectedDate.subtract(Duration(days: selectedDate.weekday - 1));
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(6.r),
          bottomRight: Radius.circular(6.r),
        ),
        color: context.colors.onPrimary,
      ),
      padding:
          const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 5),
      child: Column(
        spacing: 20,
        children: [
          //! dots_chart:
          SizedBox(
              height: 260,
              child: LineChartOfMoodChart(
                startDate: selectedDate,
              )),
        ],
      ),
    );
  }
}
