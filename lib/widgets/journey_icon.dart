import 'package:flutter/material.dart';

/// Two map-pins joined by a dashed path, matching the "Journey" glyph style
/// (start point -> destination point) rather than a generic route icon.
class JourneyIcon extends StatelessWidget {
  const JourneyIcon({super.key, this.size = 24, this.color = Colors.black});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _JourneyIconPainter(color),
    );
  }
}

class _JourneyIconPainter extends CustomPainter {
  _JourneyIconPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()..color = color;
    final dashPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.075
      ..strokeCap = StrokeCap.round;

    final smallCenter = Offset(size.width * 0.24, size.height * 0.68);
    final smallR = size.width * 0.11;
    final bigCenter = Offset(size.width * 0.68, size.height * 0.30);
    final bigR = size.width * 0.20;

    final connector = Path()
      ..moveTo(smallCenter.dx + smallR * 0.8, smallCenter.dy - smallR * 0.3)
      ..quadraticBezierTo(
        size.width * 0.48,
        size.height * 0.60,
        bigCenter.dx - bigR * 0.6,
        bigCenter.dy + bigR * 0.95,
      );
    _drawDashedPath(canvas, connector, dashPaint);

    canvas.drawPath(_pinPath(smallCenter, smallR), fillPaint);
    canvas.drawPath(_pinPath(bigCenter, bigR), fillPaint);
  }

  Path _pinPath(Offset center, double r) {
    final head = Path()..addOval(Rect.fromCircle(center: center, radius: r));
    final tip = Path()
      ..moveTo(center.dx - r * 0.58, center.dy + r * 0.55)
      ..lineTo(center.dx + r * 0.58, center.dy + r * 0.55)
      ..lineTo(center.dx, center.dy + r * 1.75)
      ..close();
    return Path.combine(PathOperation.union, head, tip);
  }

  void _drawDashedPath(
    Canvas canvas,
    Path source,
    Paint paint, {
    double dashWidth = 2.2,
    double dashGap = 2.2,
  }) {
    for (final metric in source.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance = next + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _JourneyIconPainter oldDelegate) =>
      oldDelegate.color != color;
}
