import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';

import '../../../blocs/mood_stability/mood_stability_bloc.dart';
import '../../../blocs/mood_stability/mood_stability_event.dart';
import '../../../blocs/mood_stability/mood_stability_state.dart';

class LineChartSample extends StatelessWidget {
  const LineChartSample({Key? key}) : super(key: key);

  static const Map<String, double> _moodValues = {
    'Bad': 0.5,
    'Not Good': 1.5,
    'Okay': 2.5,
    'Good': 3.5,
    'Great': 4.5,
    'None': 0,
  };

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MoodStabilityBloc()..add(LoadCurrentMonthMoodData()),
      child: BlocBuilder<MoodStabilityBloc, MoodStabilityState>(
        builder: (context, state) {
          if (state is MoodStabilityLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is MoodStabilityError) {
            return Center(child: Text(state.message));
          }
          if (state is MoodStabilityLoaded) {
            final monthly = state.monthlyMoods;
            final spots = <FlSpot>[];
            for (int i = 0; i < monthly.length; i++) {
              final mood = monthly[i].mood;
              final y = _moodValues[mood] ?? 0;
              spots.add(FlSpot(i.toDouble(), y));
            }

            return Expanded(
              child: LineChart(
                LineChartData(
                  minY: -0.1,
                  maxY: 5,
                  clipData: const FlClipData.all(),
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: false,
                        interval: 1,
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: false,
                        interval: (monthly.length / 6).floorToDouble(),
                      ),
                    ),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      curveSmoothness: 0.6,
                      barWidth: 3,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        applyCutOffY: false,
                        color: context.colors.primary.withOpacity(0.3),
                      ),
                      color: context.colors.primary,
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
