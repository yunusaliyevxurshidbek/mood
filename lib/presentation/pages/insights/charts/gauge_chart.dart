import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../../data/models/mood_count_gauge_chart_model.dart';

class GaugeChart extends StatelessWidget {
  GaugeChart({super.key});

  final List<SvgItem> svgItems = [
    SvgItem(asset: 'assets/pack/1_1.svg', label: 'Bad', value: 60),
    SvgItem(asset: 'assets/pack/1_2.svg', label: 'Not Good', value: 28),
    SvgItem(asset: 'assets/pack/1_3.svg', label: 'Okay', value: 55),
    SvgItem(asset: 'assets/pack/1_4.svg', label: 'Good', value: 113),


    SvgItem(asset: 'assets/pack/1_5.svg', label: 'Great', value: 86),
  ];

  @override
  Widget build(BuildContext context) {
    final total = svgItems.fold(0, (sum, item) => sum + item.value);
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.lightGreen,
      Colors.green,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  startDegreeOffset: 180,
                  sectionsSpace: 2,
                  centerSpaceRadius: 80,
                  sections: [
                    ...svgItems.toList().asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      return PieChartSectionData(
                        value: item.value.toDouble(),
                        color: colors[index],
                        radius: 40,
                        titleStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: index >= 3 || index == 0 ? Colors.white : Colors.black,
                        ),
                        showTitle: false,
                        title: item.label,
                      );
                    }),
                    PieChartSectionData(
                      value: 342,
                      color: Colors.black,
                      radius: 0,
                      title: '',
                      showTitle: false,
                    ),
                  ],
                ),
              ),
              Text(
                '$total',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        //! bottom_svg:
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: svgItems.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset(
                  item.asset,
                  height: 40,
                  width: 40,
                ),
                Positioned(
                  top: -10,
                  right: -10,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors[index],
                      border: Border.all(width: 1,color: context.colors.onPrimary),
                    ),
                    child: Text(
                      "${item.value}",
                      style: TextStyle(
                        color: index >= 3 || index == 0
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        )
      ],
    );
  }
}