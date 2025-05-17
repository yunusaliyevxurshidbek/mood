import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/components/insight_shimmer_loading.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart.dart';
import '../../../blocs/mood_chart/mood_chart_bloc.dart';
import '../../../blocs/mood_chart/mood_chart_state.dart';

class BarChartOfMoodChart extends StatefulWidget {
  final DateTime startDate;
  const BarChartOfMoodChart({Key? key, required this.startDate})
      : super(key: key);

  static const Map<String, double> moodValues = {
    'Bad': 0.5,
    'Not Good': 1.4,
    'Okay': 2.3,
    'Good': 3.2,
    'Great': 4.1,
  };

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

  String _cleanMoodString(String mood) {
    if (mood.startsWith('Great')) return 'Great';
    if (mood.startsWith('Good')) return 'Good';
    if (mood.startsWith('Okay')) return 'Okay';
    if (mood.startsWith('Not Good')) return 'Not Good';
    if (mood.startsWith('Bad')) return 'Bad';

    return mood;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoodChartBloc, MoodChartBlocState>(
      builder: (context, state) {
        if (state is MoodChartLoading) {
          return insightShimmerLoading(context);
        } else if (state is MoodChartError) {
          return Center(child: Text('Error: ${state.message}'));
        } else if (state is MoodChartLoaded) {
          List<String> labels = [];
          List<MoodData> moodDataList = [];

          switch (displayMode) {
            case 1: // Monthly
              final daysToShow = [1, 4, 8, 12, 16, 20, 24];
              labels = daysToShow.map((day) => day.toString()).toList();

              for (int i = 0; i < labels.length; i++) {
                final dayNumber = int.parse(labels[i]);

                final moodForDay = state.moodList.where((mood) {
                  final moodDate = DateTime.parse(mood.date.toString());
                  return moodDate.day == dayNumber &&
                      moodDate.month == widget.startDate.month &&
                      moodDate.year == widget.startDate.year;
                }).toList();

                if (moodForDay.isNotEmpty) {
                  final mood = moodForDay.first.mood;
                  final cleanMood = _cleanMoodString(mood);
                  final moodValue =
                      BarChartOfMoodChart.moodValues[cleanMood] ?? 0;
                  final color =
                      BarChartOfMoodChart.moodColors[cleanMood] ?? Colors.grey;
                  moodDataList.add(MoodData(labels[i], moodValue, color));
                } else {
                  moodDataList.add(MoodData(labels[i], 0, Colors.grey));
                }
              }
              break;

            case 2: // Yearly
              labels = List.generate(7, (index) {
                final monthDate = DateTime(
                    widget.startDate.year, widget.startDate.month - index);
                return DateFormat("MMM").format(monthDate);
              }).reversed.toList();

              for (int i = 0; i < labels.length; i++) {
                final monthName = labels[i];
                final monthNumber = DateFormat.MMM().parse(monthName).month;

                final moodForMonth = state.moodList.where((mood) {
                  final moodDate = DateTime.parse(mood.date.toString());
                  return moodDate.month == monthNumber &&
                      moodDate.year == widget.startDate.year;
                }).toList();

                if (moodForMonth.isNotEmpty) {
                  final mood = moodForMonth.first.mood;
                  final cleanMood = _cleanMoodString(mood);
                  final moodValue =
                      BarChartOfMoodChart.moodValues[cleanMood] ?? 0;
                  final color =
                      BarChartOfMoodChart.moodColors[cleanMood] ?? Colors.grey;
                  moodDataList.add(MoodData(labels[i], moodValue, color));
                } else {
                  moodDataList.add(MoodData(labels[i], 0, Colors.grey));
                }
              }
              break;

            default: // Weekly
              labels = List.generate(7, (index) {
                DateTime date = widget.startDate.add(Duration(days: index));
                return date.day.toString();
              });

              for (int i = 0; i < labels.length; i++) {
                final date = widget.startDate.add(Duration(days: i));

                final moodForDay = state.moodList.where((mood) {
                  final moodDate = DateTime.parse(mood.date.toString());
                  return moodDate.day == date.day &&
                      moodDate.month == date.month &&
                      moodDate.year == date.year;
                }).toList();

                if (moodForDay.isNotEmpty) {
                  final mood = moodForDay.first.mood;
                  final cleanMood = _cleanMoodString(mood);
                  final moodValue =
                      BarChartOfMoodChart.moodValues[cleanMood] ?? 0;
                  final color =
                      BarChartOfMoodChart.moodColors[cleanMood] ?? Colors.grey;
                  moodDataList.add(MoodData(labels[i], moodValue, color));
                } else {
                  moodDataList.add(MoodData(labels[i], 0, Colors.grey));
                }
              }
          }

          return _buildChart(moodDataList);
        }
        return const SizedBox();
      },
    );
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
                    maxY: 4.8,
                    minY: 0,
                    barTouchData: BarTouchData(
                      enabled: true,
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          final moodValue = moodData[groupIndex].moodLevel;
                          String moodText = '';

                          if (moodValue == 0.5)
                            moodText = 'Bad';
                          else if (moodValue == 1.4)
                            moodText = 'Not Good';
                          else if (moodValue == 2.3)
                            moodText = 'Okay';
                          else if (moodValue == 3.2)
                            moodText = 'Good';
                          else if (moodValue == 4.1)
                            moodText = 'Great';
                          else
                            moodText = 'No mood';

                          return BarTooltipItem(
                            moodText,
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
                            if (value.toInt() >= 0 &&
                                value.toInt() < moodData.length) {
                              return Container(
                                margin: const EdgeInsets.only(top: 8),
                                child: Text(
                                  moodData[value.toInt()].label,
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.sp,
                                    color: context.colors.greyScale700,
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
                            toY: data.moodLevel,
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
      spacing: 5,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SvgPicture.asset('assets/pack/1_5.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_4.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_3.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_2.svg', height: 30, width: 30),
        SvgPicture.asset('assets/pack/1_1.svg', height: 30, width: 30),
        SizedBox(
          height: 20,
        )
      ],
    );
  }
}

class MoodData {
  final String label;
  final double moodLevel;
  final Color color;

  MoodData(this.label, this.moodLevel, this.color);
}
