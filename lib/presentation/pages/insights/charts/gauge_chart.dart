import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_tracker/core/constants/app_colors.dart';
import '../../../../data/models/insight_models/mood_count_data_model.dart';
import '../../../../data/models/mood_count_gauge_chart_model.dart';

class GaugeChart extends StatelessWidget {
  final List<MoodCountData> moodData;
  GaugeChart({super.key, required this.moodData});

  @override
  Widget build(BuildContext context) {
    final moodTypes = ["Bad", "Not Good", "Okay", "Good", "Great"];
    final counts = <String, int>{for (var type in moodTypes) type: 0};

    for (var entry in moodData) {
      final key = entry.mood.trim();
      if (counts.containsKey(key)) {
        counts[key] = counts[key]! + 1;
      }
    }

    final svgItems = moodTypes
        .asMap()
        .entries
        .map((e) {
      final idx = e.key;
      final label = e.value;
      return SvgItem(
        asset: "assets/pack/1_${idx + 1}.svg",
        label: label,
        value: counts[label]!,
      );
    }).toList();

    final total = svgItems.fold<int>(0, (sum, i) => sum + i.value);

    final colors = [
      const Color(0xFFF44336),
      const Color(0xFFFF9800),
      const Color(0xFFFFC107),
      const Color(0xFF8BC34A),
      const Color(0xFF4CAF50),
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
                    for (var i = 0; i < svgItems.length; i++)
                      PieChartSectionData(
                        value: svgItems[i].value.toDouble(),
                        color: colors[i],
                        radius: 40.0,
                        showTitle: false,
                      ),

                    PieChartSectionData(
                      value: total > 0 ? total.toDouble() : 1.0,
                      color: Colors.black,
                      radius: 0.0,
                      title: '',
                      showTitle: false,
                    ),
                  ],
                ),
              ),
              Text(
                '$total',
                style: GoogleFonts.urbanist(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w700,
                  color: context.colors.scrim,
                ),
              ),
            ],
          ),
        ),
        // Legend icons with counts
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: svgItems
              .asMap()
              .entries
              .map((entry) {
            final idx = entry.key;
            final item = entry.value;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset(
                  item.asset,
                  height: 40,
                  width: 40,
                ),
                if (item.value > 0)
                  Positioned(
                    top: -10,
                    right: -10,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors[idx],
                        border: Border.all(
                          width: 1,
                          color: Theme
                              .of(context)
                              .colorScheme
                              .onPrimary,
                        ),
                      ),
                      child: Text(
                        '${item.value}',
                        style: TextStyle(
                          color: (idx == 0 || idx >= 3)
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}