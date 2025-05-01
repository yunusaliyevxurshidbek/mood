import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/dots_chart.dart';
import 'package:mood_tracker/presentation/pages/insights/components/week_navigator.dart';

class MoodChartTab3 extends StatefulWidget {
  const MoodChartTab3({super.key});

  @override
  State<MoodChartTab3> createState() => _MoodChartTab3State();
}

class _MoodChartTab3State extends State<MoodChartTab3> {
  DateTime selectedDate = DateTime.now();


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
          SizedBox(
            height: 260,
              child: DotsChart(startDate: selectedDate )
          ),
        ],
      ),
    );
  }
}