import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ChartsWidget extends StatelessWidget {
  const ChartsWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(height: 160, child: LineChart(LineChartData(lineBarsData: [LineChartBarData(spots: [FlSpot(0,1),FlSpot(1,2),FlSpot(2,1.5),FlSpot(3,3)])]))),
      SizedBox(height: 12),
      SizedBox(height: 80, child: BarChart(BarChartData(barGroups: List.generate(7,(i)=>BarChartGroupData(x:i, barRods:[BarChartRodData(toY:(i+1).toDouble())]))))),
    ]);
  }
}