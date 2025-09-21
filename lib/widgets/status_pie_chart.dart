import 'package:flutter/material.dart';

class StatusPieChart extends StatelessWidget {
  final Map<String, double> data;
  final Map<String, Color> colorMap;

  const StatusPieChart({Key? key, required this.data, required this.colorMap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: PieChartPainter(data: data, colorMap: colorMap),
      size: const Size(200, 200),
    );
  }
}

class PieChartPainter extends CustomPainter {
  final Map<String, double> data;
  final Map<String, Color> colorMap;

  PieChartPainter({required this.data, required this.colorMap});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paint = Paint()..style = PaintingStyle.fill;

    double startAngle = 0;

    data.forEach((key, value) {
      final sweepAngle = 2 * 3.14159 * (value / 100);

      paint.color = colorMap[key] ?? Colors.grey;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      startAngle += sweepAngle;
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
