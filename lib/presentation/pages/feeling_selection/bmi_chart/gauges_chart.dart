import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BMIScreen extends StatefulWidget {
  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final List<String> svgPaths = [
    'assets/pack/1_1.svg',
    'assets/pack/1_2.svg',
    'assets/pack/1_3.svg',
    'assets/pack/1_4.svg',
    'assets/pack/1_5.svg',
  ];

  double _currentValue = 22;

  int _getSvgIndex(double value) {
    if (value < 16) return 0;
    if (value < 22) return 1;
    if (value < 28) return 2;
    if (value < 34) return 3;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final selectedSvg = svgPaths[_getSvgIndex(_currentValue)];

    return Container(
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          // Dynamic main_icon:
          SvgPicture.asset(
            selectedSvg,
            height: 130,
            width: 130,
          ),
          SizedBox(
            width: 0.6.sw,
            child: SfRadialGauge(
              axes: <RadialAxis>[
                RadialAxis(
                  radiusFactor: 1.2,
                  minimum: 10,
                  maximum: 40,
                  showLabels: false,
                  showTicks: true,
                  startAngle: 180,
                  endAngle: 0,
                  ranges: <GaugeRange>[
                    GaugeRange(
                      startValue: 10,
                      endValue: 16,
                      color: const Color(0xFFF54336),
                      startWidth: 40,
                      endWidth: 40,
                    ),
                    GaugeRange(
                      startValue: 16,
                      endValue: 22,
                      color: const Color(0xFFFF981F),
                      startWidth: 40,
                      endWidth: 40,
                    ),
                    GaugeRange(
                      startValue: 22,
                      endValue: 28,
                      color: const Color(0xFFFFC02D),
                      startWidth: 40,
                      endWidth: 40,
                    ),
                    GaugeRange(
                      startValue: 28,
                      endValue: 34,
                      color: const Color(0xFF8BC255),
                      startWidth: 40,
                      endWidth: 40,
                    ),
                    GaugeRange(
                      startValue: 34,
                      endValue: 40,
                      color: const Color(0xFF4AAF57),
                      startWidth: 40,
                      endWidth: 40,
                    ),
                  ],
                  pointers: <GaugePointer>[
                    NeedlePointer(
                      value: _currentValue,
                      enableAnimation: true,
                      onValueChanged: (newValue) {
                        setState(() {
                          _currentValue = newValue;
                        });
                      },
                      needleColor: context.colors.scrim,
                      needleStartWidth: 2,
                      needleEndWidth: 12,
                      knobStyle: KnobStyle(
                        knobRadius: 0.115,
                        color: context.colors.component,
                        borderWidth: 5,
                      ),
                    ),
                  ],
                  annotations: <GaugeAnnotation>[
                    _buildAnnotation(svgPaths[0], -160, context),
                    _buildAnnotation(svgPaths[1], -127, context),
                    _buildAnnotation(svgPaths[2], -90, context),
                    _buildAnnotation(svgPaths[3], -52, context),
                    _buildAnnotation(svgPaths[4], -20, context),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  GaugeAnnotation _buildAnnotation(String path, double angle, BuildContext context) {
    return GaugeAnnotation(
      angle: angle,
      positionFactor: 0.85,
      widget: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          border: Border.all(width: 2, color: context.colors.onPrimary),
        ),
        child: SvgPicture.asset(path, width: 30, height: 30),
      ),
    );
  }
}

