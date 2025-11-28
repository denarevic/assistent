import 'package:flutter/material.dart';
import '../../core/utils/extensions.dart';

class ExpenseChart extends StatelessWidget {
  final double income;
  final double spent;

  const ExpenseChart({super.key, required this.income, required this.spent});

  @override
  Widget build(BuildContext context) {
    final percent = spent == 0 ? 0 : spent / (income + spent);

    return SizedBox(
      height: 200,
      width: 200,
      child: CustomPaint(
        painter: _ChartPainter(percent),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  final double percent;

  _ChartPainter(this.percent);

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke;

    final fg = Paint()
      ..color = Colors.red
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    canvas.drawArc(rect, -90.radians, 360.radians, false, bg);
    canvas.drawArc(rect, -90.radians, 360 * percent, false, fg);
  }

  @override
  bool shouldRepaint(_) => true;
}
