import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LineChartSample extends StatelessWidget {
  const LineChartSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: LineChart(
        sampleData(),
      ),
    );
  }

  LineChartData sampleData() {
    return LineChartData(
      gridData: const FlGridData(
        show: false,
      ),
      titlesData: const FlTitlesData(
        show: false,
      ),
      borderData: FlBorderData(
        show: false,
      ),
      lineBarsData: [
        LineChartBarData(
          spots: [
            const FlSpot(0, 2),
            const FlSpot(1, 0.5),
            const FlSpot(2, 1),
            const FlSpot(3, 0.5),
            const FlSpot(4, 0.2),
            const FlSpot(5, 3),
            const FlSpot(6, 1.8),
            const FlSpot(7, 2.5),
          ],
          isCurved: true,
          belowBarData: BarAreaData(
            show: true,
            color: const Color(0x80B5E28C),
          ),
          barWidth: 3,
          color: const Color(0xFF8BC34A),
          dotData: const FlDotData(
            show: false,
          ),
        ),
      ],
      minY: 0,
    );
  }
}
