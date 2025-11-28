import 'package:flutter/material.dart';
import '../../domain/models/transaction_model.dart';
import '../../core/constants.dart';

class PieChartWidget extends StatelessWidget {
  final List<TransactionModel> transactions;
  const PieChartWidget({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    final Map<String, double> categorySum = {};
    double totalExpenses = 0;
    for (var t in transactions) {
      if (t.type == TransactionType.expense) {
        totalExpenses += t.amount;
        categorySum[t.category] = (categorySum[t.category] ?? 0) + t.amount;
      }
    }
    final entries = categorySum.entries.toList();
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: CustomPaint(
            painter: _PiePainter(entries, totalExpenses),
            child: Center(
              child: Text(
                totalExpenses == 0 ? 'Нет трат' : '${(totalExpenses).toStringAsFixed(0)} ₽',
                style: TextStyle(fontSize: 16, color: kPrimaryColor),
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: entries.map((e) {
            final color = _colorForCategory(e.key);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 12, height: 12, color: color),
                SizedBox(width: 6),
                Text('${e.key} ${e.value.toStringAsFixed(0)} ₽'),
              ],
            );
          }).toList(),
        )
      ],
    );
  }

  Color _colorForCategory(String key) {
    final colors = [kPrimaryColor, kAccentColor, Colors.orange, Colors.purple, Colors.grey];
    return colors[key.hashCode % colors.length];
  }
}

class _PiePainter extends CustomPainter {
  final List<MapEntry<String, double>> entries;
  final double total;
  _PiePainter(this.entries, this.total);

  @override
  void paint(Canvas canvas, Size size) {
    if (total <= 0) return;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final center = rect.center;
    final radius = size.width * 0.4;
    double startAngle = -90 * 3.1415926535 / 180;
    final paint = Paint()..style = PaintingStyle.fill;
    for (var e in entries) {
      final sweep = (e.value / total) * 2 * 3.1415926535;
      paint.color = _colorForCategory(e.key);
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, sweep, true, paint);
      startAngle += sweep;
    }
  }

  Color _colorForCategory(String key) {
    final colors = [kPrimaryColor, kAccentColor, Colors.orange, Colors.purple, Colors.grey];
    return colors[key.hashCode % colors.length];
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}