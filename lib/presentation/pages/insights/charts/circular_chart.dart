import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:mood_tracker/data/models/insight_models/mood_count_data_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CircularChartData {
  CircularChartData(this.mood, this.value, this.svgPath, this.color);

  final String mood;
  final int value;
  final String svgPath;
  final Color color;
}

class CircularBarChart extends StatefulWidget {
  final List<MoodCountData> moodData;
  const CircularBarChart({
    Key? key,
    required this.moodData,
  }) : super(key: key);

  @override
  State<CircularBarChart> createState() => _CircularBarChartState();
}

class _CircularBarChartState extends State<CircularBarChart> {
  late List<CircularChartData> _chartData;
  late TooltipBehavior _tooltipBehavior;

  @override
  void initState() {
    super.initState();
    _tooltipBehavior = TooltipBehavior(enable: true);
    _chartData = _buildChartData(widget.moodData);
  }

  List<CircularChartData> _buildChartData(List<MoodCountData> moodData) {
    const moodTypes = ["Great", "Good", "Okay", "Not Good", "Bad"];
    const svgPaths = [
      'assets/pack/1_5.svg',
      'assets/pack/1_4.svg',
      'assets/pack/1_3.svg',
      'assets/pack/1_2.svg',
      'assets/pack/1_1.svg',
    ];
    const colors = [
      Color(0xFF4AAF57), // Great
      Color(0xFF8BC255), // Good
      Color(0xFFFFC02D), // Okay
      Color(0xFFFF981F), // Not Good
      Color(0xFFF54336), // Bad
    ];

    final counts = <String, int>{for (var m in moodTypes) m: 0};

    for (var entry in moodData) {
      final key = entry.mood.trim();
      if (counts.containsKey(key)) {
        counts[key] = counts[key]! + 1;
      }
    }

    final List<CircularChartData> data = [];
    for (var i = 0; i < moodTypes.length; i++) {
      final mood = moodTypes[i];
      data.add(
        CircularChartData(
          mood,
          counts[mood]!,
          svgPaths[i],
          colors[i],
        ),
      );
    }
    return data;
  }

  int get total => _chartData.fold(0, (sum, item) => sum + item.value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 350,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SfCircularChart(
                  margin: EdgeInsets.zero,
                  tooltipBehavior: _tooltipBehavior,
                  series: [
                    RadialBarSeries<CircularChartData, String>(
                      dataSource: _chartData.reversed.toList(),
                      maximumValue: total.toDouble(),
                      radius: '100%',
                      gap: '8%',
                      cornerStyle: CornerStyle.bothCurve,
                      xValueMapper: (data, _) => data.mood,
                      yValueMapper: (data, _) => data.value,
                      pointColorMapper: (data, _) => data.color,
                      innerRadius: '30%',
                      dataLabelSettings:
                          const DataLabelSettings(isVisible: false),
                    ),
                  ],
                ),
                Text(
                  '$total',
                  style: GoogleFonts.urbanist(
                    fontSize: 35.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Positioned(
                  left: 20,
                  top: 60,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: _chartData.map((data) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2.0),
                        child: Row(
                          spacing: 6,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text.rich(
                              TextSpan(
                                text: '${data.mood} ',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: context.colors.greyScale700,
                                ),
                                children: [
                                  TextSpan(
                                    text: '(${data.value})',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: context.colors.scrim,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SvgPicture.asset(data.svgPath,
                                width: 20, height: 20),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
