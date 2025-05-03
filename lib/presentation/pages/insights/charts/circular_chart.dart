import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CircularChartData {
  CircularChartData(this.mood, this.value, this.svgPath, this.color);
  final String mood;
  final int value;
  final String svgPath;
  final Color color;
}

class CircularBarChart extends StatefulWidget {
  const CircularBarChart({super.key});

  @override
  State<CircularBarChart> createState() => _CircularBarChartState();
}

class _CircularBarChartState extends State<CircularBarChart> {
  late List<CircularChartData> _chartData;
  late TooltipBehavior _tooltipBehavior;

  @override
  void initState() {
    _chartData = getCircularChartData();
    _tooltipBehavior = TooltipBehavior(enable: true);
    super.initState();
  }

  List<CircularChartData> getCircularChartData() {
    return [
      CircularChartData("Great", 86, 'assets/pack/1_5.svg', const Color(0xFF4AAF57)),
      CircularChartData("Good", 113, 'assets/pack/1_4.svg', const Color(0xFF8BC255)),
      CircularChartData("Okay", 55, 'assets/pack/1_3.svg', const Color(0xFFFFC02D)),
      CircularChartData("Not Good", 28, 'assets/pack/1_2.svg', const Color(0xFFFF981F)),
      CircularChartData("Bad", 60, 'assets/pack/1_1.svg', const Color(0xFFF54336)),
    ];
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
                  series: <CircularSeries>[
                    RadialBarSeries<CircularChartData, String>(
                      dataSource: _chartData.reversed.toList(),
                      maximumValue: 150,                                  //total.toDouble(),
                      radius: '100%',
                      gap: '8%',
                      cornerStyle: CornerStyle.bothCurve,
                      xValueMapper: (CircularChartData data, _) => data.mood,
                      yValueMapper: (CircularChartData data, _) => data.value,
                      pointColorMapper: (CircularChartData data, _) => data.color,
                      innerRadius: '30%',
                      dataLabelSettings: const DataLabelSettings(isVisible: false),
                    ),
                  ],
                ),
                Positioned(
                  child: Text(
                    '$total',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  top: 60,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: _chartData.map((data) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 1.0),
                        child: Row(
                          spacing: 6,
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

                            SvgPicture.asset(data.svgPath, width: 20, height: 20),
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
