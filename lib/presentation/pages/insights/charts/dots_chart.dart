import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/presentation/pages/insights/charts/bar_chart.dart';
import 'package:mood_tracker/presentation/pages/insights/components/insight_shimmer_loading.dart';
import 'package:mood_tracker/presentation/pages/insights/mood_chart/mood_chart.dart';

import '../../../blocs/mood_chart/mood_chart_bloc.dart';
import '../../../blocs/mood_chart/mood_chart_state.dart';

class DotsChart extends StatefulWidget {
  final DateTime startDate;
  const DotsChart({Key? key, required this.startDate}) : super(key: key);

  static const Map<int, Color> moodColors = {
    1: Color(0xFFF44336), // Bad
    2: Color(0xFFFF9800), // Not Good
    3: Color(0xFFFFC107), // Okay
    4: Color(0xFF8BC34A), // Good
    5: Color(0xFF4CAF50), // Great
  };
  @override
  _DotsChartState createState() => _DotsChartState();
}

class _DotsChartState extends State<DotsChart> {
  late int displayMode;

  @override
  void initState() {
    super.initState();
    final parent = context.findAncestorStateOfType<MoodChartState>();
    displayMode = parent?.selectedTabIndex ?? 0;
  }

  @override
  void didUpdateWidget(covariant DotsChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final parent = context.findAncestorStateOfType<MoodChartState>();
    final newMode = parent?.selectedTabIndex ?? 0;
    if (!DateUtils.isSameDay(oldWidget.startDate, widget.startDate) ||
        newMode != displayMode) {
      setState(() {
        displayMode = newMode;
      });
    }
  }

  String _cleanMood(String mood) {
    if (mood.startsWith('Great')) return 'Great';
    if (mood.startsWith('Good')) return 'Good';
    if (mood.startsWith('Okay')) return 'Okay';
    if (mood.startsWith('Not Good')) return 'Not Good';
    if (mood.startsWith('Bad')) return 'Bad';
    return mood;
  }

  int _getMoodLevel(String cleanMood) {
    switch (cleanMood) {
      case 'Bad':
        return 1;
      case 'Not Good':
        return 2;
      case 'Okay':
        return 3;
      case 'Good':
        return 4;
      case 'Great':
        return 5;
      default:
        return 0;
    }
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
          final moodList = state.moodList;

          final monday = widget.startDate.subtract(
            Duration(days: widget.startDate.weekday - 1),
          );

          List<String> labels = [];
          List<MoodData> moodDataList = [];

          switch (displayMode) {
            case 1: // Monthly
              final days = [1, 4, 8, 12, 16, 20, 24];
              labels = days.map((d) => d.toString()).toList();
              for (var d in days) {
                final date =
                    DateTime(widget.startDate.year, widget.startDate.month, d);
                final entry = moodList.where((m) {
                  final dt = DateTime.parse(m.date.toString());
                  return dt.year == date.year &&
                      dt.month == date.month &&
                      dt.day == date.day;
                }).toList();
                if (entry.isNotEmpty) {
                  final clean = _cleanMood(entry.first.mood);
                  final level = _getMoodLevel(clean);
                  moodDataList.add(MoodData(
                      d.toString(), level, DotsChart.moodColors[level]!));
                } else {
                  moodDataList.add(MoodData(d.toString(), 0, Colors.grey));
                }
              }
              break;
            case 2: // Yearly
              labels = List.generate(7, (i) {
                final dt =
                    DateTime(widget.startDate.year, widget.startDate.month - i);
                return DateFormat('MMM').format(dt);
              }).reversed.toList();
              for (var m in labels) {
                final monthNum = DateFormat.MMM().parse(m).month;
                final entry = moodList.where((e) {
                  final dt = DateTime.parse(e.date.toString());
                  return dt.year == widget.startDate.year &&
                      dt.month == monthNum;
                }).toList();
                if (entry.isNotEmpty) {
                  final clean = _cleanMood(entry.first.mood);
                  final level = _getMoodLevel(clean);
                  moodDataList
                      .add(MoodData(m, level, DotsChart.moodColors[level]!));
                } else {
                  moodDataList.add(MoodData(m, 0, Colors.grey));
                }
              }
              break;
            default: // Weekly
              labels = List.generate(
                  7, (i) => monday.add(Duration(days: i)).day.toString());
              for (int i = 0; i < labels.length; i++) {
                final date = monday.add(Duration(days: i));
                final entry = moodList.where((m) {
                  final dt = DateTime.parse(m.date.toString());
                  return dt.year == date.year &&
                      dt.month == date.month &&
                      dt.day == date.day;
                }).toList();
                if (entry.isNotEmpty) {
                  final clean = _cleanMood(entry.first.mood);
                  final level = _getMoodLevel(clean);
                  moodDataList.add(
                      MoodData(labels[i], level, DotsChart.moodColors[level]!));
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
              Container(
                width: 1,
                color: Colors.grey.withOpacity(0.3),
                margin: const EdgeInsetsDirectional.symmetric(horizontal: 8),
              ),
              Expanded(child: _buildCircleChart(moodData)),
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
        const SizedBox(
          height: 15,
        )
      ],
    );
  }

  Widget _buildCircleChart(List<MoodData> moodData) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const circleSize = 30.0;
        const numSections = 5;
        final numDays = moodData.length;

        return Stack(
          children: [
            Row(
              children: List.generate(
                  numDays,
                  (_) => Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border(
                                right: BorderSide(
                                    color: Colors.grey.withOpacity(0.2),
                                    width: 1)),
                          ),
                        ),
                      )),
            ),
            Column(
              children: List.generate(numSections, (r) {
                final level = numSections - r;
                return Expanded(
                  child: Row(
                    children: moodData.map((d) {
                      return Expanded(
                        child: Center(
                          child: d.moodLevel == level
                              ? Container(
                                  width: circleSize,
                                  height: circleSize,
                                  decoration: BoxDecoration(
                                      color: d.color, shape: BoxShape.circle))
                              : const SizedBox(
                                  width: circleSize, height: circleSize),
                        ),
                      );
                    }).toList(),
                  ),
                );
              })
                ..add(Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: moodData
                        .map((d) => Expanded(
                              child: Center(
                                  child: Text(
                                d.label,
                                style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15.sp,
                                    color: context.colors.greyScale700),
                              )),
                            ))
                        .toList(),
                  ),
                )),
            ),
          ],
        );
      },
    );
  }
}

class MoodData {
  final String label;
  final int moodLevel;
  final Color color;

  MoodData(this.label, this.moodLevel, this.color);
}
