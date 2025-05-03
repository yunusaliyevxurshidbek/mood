import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../../core/constants/light_mode.dart';
import 'mood_stability_line_graph.dart';

class MoodStabilityCircleProgress extends StatefulWidget {
  const MoodStabilityCircleProgress({super.key});

  @override
  State<MoodStabilityCircleProgress> createState() =>
      _MoodStabilityCircleProgressState();
}

class _MoodStabilityCircleProgressState
    extends State<MoodStabilityCircleProgress> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final double targetValue = 64;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _animation = Tween<double>(begin: 0, end: targetValue / 100).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          spacing: 25,
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CircularPercentIndicator(
              radius: 75.r,
              lineWidth: 14.w,
              animation: false,
              percent: _animation.value,
              center: Text.rich(
                TextSpan(
                  text: (_animation.value * 100).toStringAsFixed(0),
                  style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      fontSize: 20.sp,
                      color: context.colors.scrim,
                  ),
                  children: [
                    TextSpan(
                      text: "\n/ 100",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w500,
                        color: context.colors.greyScale700,
                        fontSize: 12.sp
                      )
                    )
                  ],
                ),
              ),
              circularStrokeCap: CircularStrokeCap.round,
              progressColor: LightMode.main,
              backgroundColor: const Color(0xffEEEEEE),
            ),
            const Expanded(
                child: LineChartSample(),
            )
          ],
        ),
      ),
    );
  }
}
