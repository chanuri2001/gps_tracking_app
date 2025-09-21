import 'package:flutter/material.dart';

class HeatMapChart extends StatelessWidget {
  const HeatMapChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 30,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Sun', style: TextStyle(fontSize: 10)),
                  Text('Sat', style: TextStyle(fontSize: 10)),
                  Text('Fri', style: TextStyle(fontSize: 10)),
                  Text('Thu', style: TextStyle(fontSize: 10)),
                  Text('Wed', style: TextStyle(fontSize: 10)),
                  Text('Tue', style: TextStyle(fontSize: 10)),
                  Text('Mon', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
            Expanded(
              child: CustomPaint(
                painter: HeatMapPainter(),
                size: const Size(double.infinity, 200),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class HeatMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / 24; // 24 hours
    final cellHeight = size.height / 7; // 7 days

    final paint = Paint()..style = PaintingStyle.fill;

    // Generate random heat map data
    for (int day = 0; day < 7; day++) {
      for (int hour = 0; hour < 24; hour++) {
        // Intensity increases from left to right and top to bottom
        final intensity = (day + hour) / (7 + 24);

        // Special case for tooltip
        if (day == 2 && hour == 10) {
          paint.color = Colors.blue[400]!;
        } else {
          // Color based on intensity
          paint.color = Colors.blue.withOpacity(intensity * 0.8);
        }

        final rect = Rect.fromLTWH(
          hour * cellWidth,
          day * cellHeight,
          cellWidth,
          cellHeight,
        );

        canvas.drawRect(rect, paint);

        // Add border
        final borderPaint =
            Paint()
              ..style = PaintingStyle.stroke
              ..color = Colors.white
              ..strokeWidth = 1;

        canvas.drawRect(rect, borderPaint);
      }
    }

    // Draw tooltip for Wednesday at 10am
    final tooltipPaint = Paint()..color = Colors.blue[600]!;

    final tooltipRect = Rect.fromLTWH(
      10 * cellWidth - 40,
      2 * cellHeight - 30,
      80,
      25,
    );

    final tooltipPath =
        Path()
          ..addRRect(
            RRect.fromRectAndRadius(tooltipRect, const Radius.circular(5)),
          )
          ..moveTo(10 * cellWidth, 2 * cellHeight - 5)
          ..lineTo(10 * cellWidth + 5, 2 * cellHeight)
          ..lineTo(10 * cellWidth - 5, 2 * cellHeight);

    canvas.drawPath(tooltipPath, tooltipPaint);

    // Draw tooltip text
    const tooltipText = 'Wed, 10 am: 99 mi';
    final textSpan = TextSpan(
      text: tooltipText,
      style: const TextStyle(color: Colors.white, fontSize: 12),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        tooltipRect.left + (tooltipRect.width - textPainter.width) / 2,
        tooltipRect.top + (tooltipRect.height - textPainter.height) / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
