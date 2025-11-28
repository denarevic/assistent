import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Аналитика')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Text('Завершенные задачи', style: TextStyle(fontSize: 18)),
          SizedBox(height: 12),
          SizedBox(height: 200, child: BarChart(BarChartData(barGroups: List.generate(7, (i) => BarChartGroupData(x: i, barRods: [BarChartRodData(toY: (i+1)*2.0)])))),
          SizedBox(height: 24),
          Text('Среднее время выполнения', style: TextStyle(fontSize: 18)),
          SizedBox(height: 12),
          SizedBox(height: 160, child: LineChart(LineChartData(lineBarsData: [LineChartBarData(spots: List.generate(6, (i) => FlSpot(i.toDouble(), (i*2%5).toDouble())))])))
        ]),
      ),
    );
  }
}