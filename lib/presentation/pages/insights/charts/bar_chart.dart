import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart.dart';

import '../../../../data/models/insight_models/mood_chart_data_model.dart';
import '../../../blocs/mood_chart/mood_chart_bloc.dart';
import '../../../blocs/mood_chart/mood_chart_state.dart';


class BarChartOfMoodChart extends StatefulWidget {
  final DateTime startDate;
  const BarChartOfMoodChart({Key? key, required this.startDate}) : super(key: key);

  static const Map<String, Color> moodColors = {
    'Great': Color(0xFF4CAF50),
    'Good': Color(0xFF8BC34A),
    'Okay': Color(0xFFFFC107),
    'Not Good': Color(0xFFFF9800),
    'Bad': Color(0xFFF44336),
  };

  @override
  State<BarChartOfMoodChart> createState() => _BarChartOfMoodChartState();
}

class _BarChartOfMoodChartState extends State<BarChartOfMoodChart> {
  late int displayMode;

  @override
  void initState() {
    super.initState();
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    displayMode = parentState?.selectedTabIndex ?? 0;
  }

  @override
  void didUpdateWidget(covariant BarChartOfMoodChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    final newDisplayMode = parentState?.selectedTabIndex ?? 0;

    if (displayMode != newDisplayMode) {
      setState(() {
        displayMode = newDisplayMode;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoodChartBloc, MoodChartBlocState>(
      builder: (context, state) {
        if (state is MoodChartLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is MoodChartError) {
          return Center(child: Text('Error: ${state.message}'));
        } else if (state is MoodChartLoaded) {
          final counts = _countMoods(state.moodList);

          List<String> labels = [];

          switch (displayMode) {
            case 1: // Monthly
              final daysToShow = [1, 4, 8, 12, 16, 20, 24];
              labels = daysToShow.map((day) => day.toString()).toList();
              break;
            case 2: // Yearly
              labels = List.generate(7, (index) {
                final monthDate = DateTime(widget.startDate.year, widget.startDate.month - index);
                return DateFormat("MMM").format(monthDate);
              }).reversed.toList();
              break;
            default: // Weekly
              labels = List.generate(7, (index) {
                DateTime date = widget.startDate.add(Duration(days: index));
                return date.day.toString();
              });
          }

          final moodCount = counts.values.toList();
          final moodColors = [
            const Color(0xFF4CAF50),
            const Color(0xFF8BC34A),
            const Color(0xFFFFC107),
            const Color(0xFFFF9800),
            const Color(0xFFF44336),
          ];

          final moodData = List.generate(labels.length, (index) {
            if (index < moodCount.length) {
              return MoodData(labels[index], moodCount[index], moodColors[index]);
            } else {
              return MoodData(labels[index], 0, Colors.grey);
            }
          });

          return _buildChart(moodData);
        }
        return const SizedBox();
      },
    );
  }

  Map<String, int> _countMoods(List<MoodChartData> moods) {
    final counts = {
      'Great': 0,
      'Good': 0,
      'Okay': 0,
      'Not Good': 0,
      'Bad': 0,
    };

    for (final mood in moods) {
      counts[mood.mood] = counts[mood.mood]! + 1;
    }

    return counts;
  }

  Widget _buildChart(List<MoodData> moodData) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildMoodColumn(),
              Expanded(
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceEvenly,
                    maxY: 5,
                    minY: 0,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          final count = moodData[groupIndex].moodLevel;
                          return BarTooltipItem(
                            count.toString(),
                            const TextStyle(color: Colors.white, fontSize: 18),
                          );
                        },
                      ),
                    ),
                    titlesData: FlTitlesData(
                      show: true,
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            if (value.toInt() >= 0 && value.toInt() < moodData.length) {
                              return Container(
                                margin: const EdgeInsets.only(top: 8),
                                child: Text(
                                  moodData[value.toInt()].label,
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.sp,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: const FlGridData(show: false),
                    barGroups: moodData.asMap().entries.map((entry) {
                      final index = entry.key;
                      final data = entry.value;
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: data.moodLevel.toDouble(),
                            color: data.color,
                            width: 25,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildMoodColumn() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SvgPicture.asset('assets/pack/1_5.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_4.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_3.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_2.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_1.svg', height: 30, width: 30),
      ],
    );
  }
}

class MoodData {
  final String label;
  final int moodLevel;
  final Color color;

  MoodData(this.label, this.moodLevel, this.color);
}