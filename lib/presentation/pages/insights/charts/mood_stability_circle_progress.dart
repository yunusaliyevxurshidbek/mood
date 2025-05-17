import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/blocs/mood_stability/mood_stability_event.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../../../core/constants/light_mode.dart';
import '../../../../data/models/insight_models/average_daily_mood_model.dart';
import '../../../blocs/mood_stability/mood_stability_bloc.dart';
import '../../../blocs/mood_stability/mood_stability_state.dart';
import 'mood_stability_line_graph.dart';

class MoodStabilityCircleProgress extends StatelessWidget {
  const MoodStabilityCircleProgress({super.key});

  double _calculateMoodPercentage(List<AverageDailyMoodModel> moods) {
    final totalMoods = moods.where((m) => m.mood != "None").length;
    final goodMoods =
        moods.where((m) => m.mood == "Good" || m.mood == "Great").length;

    if (totalMoods == 0) return 0;
    return (goodMoods / totalMoods) * 100;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MoodStabilityBloc()..add(LoadCurrentMonthMoodData()),
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<MoodStabilityBloc, MoodStabilityState>(
            builder: (context, state) {
              if (state is MoodStabilityLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is MoodStabilityLoaded) {
                final percentage = _calculateMoodPercentage(state.monthlyMoods);

                return _MoodStabilityChart(percentValue: percentage);
              } else if (state is MoodStabilityError) {
                return Center(child: Text("Error: ${state.message}"));
              }
              return const Center(child: Text("No Data!"));
            },
          ),
        ),
      ),
    );
  }
}

class _MoodStabilityChart extends StatefulWidget {
  final double percentValue;

  const _MoodStabilityChart({required this.percentValue});

  @override
  State<_MoodStabilityChart> createState() => _MoodStabilityChartState();
}

class _MoodStabilityChartState extends State<_MoodStabilityChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _animation = Tween<double>(begin: 0, end: widget.percentValue / 100)
        .animate(_controller)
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
  void didUpdateWidget(covariant _MoodStabilityChart oldWidget) {
    if (oldWidget.percentValue != widget.percentValue) {
      _animation = Tween<double>(begin: 0, end: widget.percentValue / 100)
          .animate(_controller);
      _controller.reset();
      _controller.forward();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 25,
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircularPercentIndicator(
          radius: 75.r,
          lineWidth: 14.w,
          animation: false,
          percent: _animation.value.clamp(0.0, 1.0),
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
                    fontSize: 12.sp,
                  ),
                )
              ],
            ),
          ),
          circularStrokeCap: CircularStrokeCap.round,
          progressColor: LightMode.main,
          backgroundColor: const Color(0xffEEEEEE),
        ),
        const Expanded(child: LineChartSample()),
      ],
    );
  }
}
