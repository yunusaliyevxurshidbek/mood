import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/presentation/pages/insights/components/insight_shimmer_loading.dart';

import '../../../blocs/mood_chart/mood_chart_bloc.dart';
import '../../../blocs/mood_chart/mood_chart_state.dart';
import '../mood_chart/mood_chart.dart';

class LineChartOfMoodChart extends StatefulWidget {
  final DateTime startDate;
  const LineChartOfMoodChart({Key? key, required this.startDate})
      : super(key: key);

  @override
  State<LineChartOfMoodChart> createState() => _LineChartOfMoodChartState();
}

class _LineChartOfMoodChartState extends State<LineChartOfMoodChart> {
  late int displayMode;

  @override
  void initState() {
    super.initState();
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    displayMode = parentState?.selectedTabIndex ?? 0;
  }

  @override
  void didUpdateWidget(covariant LineChartOfMoodChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    final parentState = context.findAncestorStateOfType<MoodChartState>();
    final newMode = parentState?.selectedTabIndex ?? 0;
    if (displayMode != newMode || oldWidget.startDate != widget.startDate) {
      setState(() {
        displayMode = newMode;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoodChartBloc, MoodChartBlocState>(
      builder: (context, state) {
        if (state is MoodChartLoading) {
          return insightShimmerLoading(context);
        } else if (state is MoodChartError) {
          return Center(child: Text('Xatolik: ${state.message}'));
        } else if (state is MoodChartLoaded) {
          final moodList = state.moodList;
          List<String> labels = [];
          List<MoodData> dataPoints = [];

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
                final level = entry.isNotEmpty ? mValue(entry.first.mood) : 0.0;
                dataPoints.add(MoodData(d.toString(), level, mColor(level)));
              }
              break;
            case 2: // Yearly
              final months = List.generate(7, (i) {
                final dt =
                    DateTime(widget.startDate.year, widget.startDate.month - i);
                return DateFormat('MMM').format(dt);
              }).reversed.toList();
              labels = months;
              for (var m in months) {
                final monthNum = DateFormat.MMM().parse(m).month;
                final entry = moodList.where((e) {
                  final dt = DateTime.parse(e.date.toString());
                  return dt.year == widget.startDate.year &&
                      dt.month == monthNum;
                }).toList();
                final level = entry.isNotEmpty ? mValue(entry.first.mood) : 0.0;
                dataPoints.add(MoodData(m, level, mColor(level)));
              }
              break;
            default: // Weekly
              final monday = widget.startDate
                  .subtract(Duration(days: widget.startDate.weekday - 1));
              labels = List.generate(
                  7, (i) => (monday.add(Duration(days: i)).day).toString());
              for (int i = 0; i < 7; i++) {
                final date = monday.add(Duration(days: i));
                final entry = moodList.where((m) {
                  final dt = DateTime.parse(m.date.toString());
                  return dt.year == date.year &&
                      dt.month == date.month &&
                      dt.day == date.day;
                }).toList();
                final level = entry.isNotEmpty ? mValue(entry.first.mood) : 0.0;
                dataPoints
                    .add(MoodData(date.day.toString(), level, mColor(level)));
              }
          }

          return _buildLineChart(labels, dataPoints, context);
        }
        return const SizedBox();
      },
    );
  }

  double mValue(String mood) {
    if (mood.startsWith('Great')) return 4.1;
    if (mood.startsWith('Good')) return 3.2;
    if (mood.startsWith('Okay')) return 2.3;
    if (mood.startsWith('Not Good')) return 1.4;
    if (mood.startsWith('Bad')) return 0.5;
    return 0.0;
  }

  Color mColor(double level) {
    if (level == 4.1) return const Color(0xFF4CAF50);
    if (level == 3.2) return const Color(0xFF8BC34A);
    if (level == 2.3) return const Color(0xFFFFC107);
    if (level == 1.4) return const Color(0xFFFF9800);
    if (level == 0.5) return const Color(0xFFF44336);
    return Colors.grey;
  }

  Widget _buildLineChart(
      List<String> labels, List<MoodData> data, BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: Row(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SvgPicture.asset('assets/pack/1_5.svg',
                      height: 30, width: 30),
                  SvgPicture.asset('assets/pack/1_4.svg',
                      height: 30, width: 30),
                  SvgPicture.asset('assets/pack/1_3.svg',
                      height: 30, width: 30),
                  SvgPicture.asset('assets/pack/1_2.svg',
                      height: 30, width: 30),
                  SvgPicture.asset('assets/pack/1_1.svg',
                      height: 30, width: 30),
                  const SizedBox(
                    height: 15,
                  )
                ],
              ),
              Expanded(
                child: LineChart(
                  LineChartData(
                    maxY: 4.8,
                    minY: 0,
                    lineTouchData: LineTouchData(
                      enabled: true,
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (spots) => spots.map((spot) {
                          final lvl = data[spot.x.toInt()].moodLevel;
                          String txt;
                          if (lvl == 4.1)
                            txt = 'Great';
                          else if (lvl == 3.2)
                            txt = 'Good';
                          else if (lvl == 2.3)
                            txt = 'Okay';
                          else if (lvl == 1.4)
                            txt = 'Not Good';
                          else if (lvl == 0.5)
                            txt = 'Bad';
                          else
                            txt = 'No data';
                          return LineTooltipItem(
                              txt,
                              const TextStyle(
                                  color: Colors.white, fontSize: 18));
                        }).toList(),
                      ),
                    ),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            return Text(labels[value.toInt()],
                                style: const TextStyle(fontSize: 12));
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: const FlGridData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: data
                            .asMap()
                            .entries
                            .map((e) =>
                                FlSpot(e.key.toDouble(), e.value.moodLevel))
                            .toList(),
                        isCurved: false,
                        color: const Color(0xFF8BC34A),
                        dotData: const FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          color: data.isNotEmpty
                              ? data.first.color.withOpacity(0.3)
                              : const Color(0xFF4CAF50).withOpacity(0.3),
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF8BC34A).withOpacity(0.4),
                              const Color(0xFF8BC34A).withOpacity(0.1),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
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
