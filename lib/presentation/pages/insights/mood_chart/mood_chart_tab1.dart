import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart.dart';
import '../charts/bar_chart.dart';

class MoodChartTab1 extends StatefulWidget {
  const MoodChartTab1({super.key});

  @override
  State<MoodChartTab1> createState() => _MoodChartTab1State();
}

class _MoodChartTab1State extends State<MoodChartTab1>
    with TickerProviderStateMixin {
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
          Container(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
            height: 260,
            color: context.colors.onPrimary,
            child: BarChartOfMoodChart(startDate: startDate),
          ),
        ],
      ),
    );
  }
}
