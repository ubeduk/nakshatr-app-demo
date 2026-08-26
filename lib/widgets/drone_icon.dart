import 'package:flutter/material.dart';

/// A small stylized quadcopter (drone) glyph, since Flutter/Material has no
/// built-in drone icon. Drawn as four rotor arms with a center body.
class DroneIcon extends StatelessWidget {
  const DroneIcon({super.key, this.size = 24, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _DroneIconPainter(color),
    );
  }
}

class _DroneIconPainter extends CustomPainter {
  _DroneIconPainter(this.color);

  final Color color;

  static const _armDirections = [
    Offset(-1, -1),
    Offset(1, -1),
    Offset(-1, 1),
    Offset(1, 1),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..strokeWidth = size.width * 0.08
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final fillPaint = Paint()..color = color;

    final center = Offset(size.width / 2, size.height / 2);
    final armLen = size.width * 0.34;
    final diag = armLen / 1.4142135623730951;
    final rotorRadius = size.width * 0.15;

    for (final d in _armDirections) {
      final armEnd = Offset(center.dx + d.dx * diag, center.dy + d.dy * diag);
      canvas.drawLine(center, armEnd, strokePaint);
      canvas.drawCircle(armEnd, rotorRadius, strokePaint);
    }

    // Body
    canvas.drawCircle(center, size.width * 0.09, fillPaint);
    // Camera gimbal
    canvas.drawCircle(
      Offset(center.dx, center.dy + size.height * 0.2),
      size.width * 0.055,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DroneIconPainter oldDelegate) =>
      oldDelegate.color != color;
}
