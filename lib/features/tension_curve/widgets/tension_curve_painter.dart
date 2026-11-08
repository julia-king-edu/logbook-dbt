import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/tension_point.dart';

class TensionCurvePainter extends CustomPainter {
  const TensionCurvePainter({required this.points});

  final List<TensionPoint> points;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .8)
      ..strokeWidth = 1;
    final linePaint = Paint()
      ..color = LogbookColors.aqua
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final areaPaint = Paint()
      ..color = LogbookColors.aqua.withValues(alpha: .08)
      ..style = PaintingStyle.fill;
    final dotPaint = Paint()..color = LogbookColors.mint;
    final alertPaint = Paint()
      ..color = LogbookColors.coral.withValues(alpha: .2);

    for (var index = 0; index <= 10; index++) {
      final y = _yForTension(index, size.height);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    for (var index = 0; index <= 6; index++) {
      final x = size.width * index / 6;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    if (points.isEmpty) return;
    final ordered = [...points]..sort((a, b) => a.hour.compareTo(b.hour));
    final curve = _curvePath(ordered, size);
    final area = Path.from(curve)
      ..lineTo(_xForHour(ordered.last.hour, size.width), size.height)
      ..lineTo(_xForHour(ordered.first.hour, size.width), size.height)
      ..close();
    canvas.drawPath(area, areaPaint);
    canvas.drawPath(curve, linePaint);

    for (final point in ordered) {
      final position = Offset(
        _xForHour(point.hour, size.width),
        _yForTension(point.tension, size.height),
      );
      if (point.tension >= 7) canvas.drawCircle(position, 12, alertPaint);
      canvas.drawCircle(position, 5, dotPaint);
      canvas.drawCircle(
        position,
        5,
        Paint()
          ..color = point.tension >= 7 ? LogbookColors.coral : LogbookColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  Path _curvePath(List<TensionPoint> points, Size size) {
    if (points.length == 1) {
      final position = Offset(
        _xForHour(points.first.hour, size.width),
        _yForTension(points.first.tension, size.height),
      );
      return Path()
        ..moveTo(position.dx, position.dy)
        ..lineTo(position.dx + .1, position.dy);
    }

    final path = Path();
    final coordinates = points
        .map(
          (point) => Offset(
            _xForHour(point.hour, size.width),
            _yForTension(point.tension, size.height),
          ),
        )
        .toList();
    path.moveTo(coordinates.first.dx, coordinates.first.dy);
    for (var index = 0; index < coordinates.length - 1; index++) {
      final current = coordinates[index];
      final next = coordinates[index + 1];
      final previous = index == 0 ? current : coordinates[index - 1];
      final following = index + 2 >= coordinates.length
          ? next
          : coordinates[index + 2];
      final controlOne = current + (next - previous) / 6;
      final controlTwo = next - (following - current) / 6;
      path.cubicTo(
        controlOne.dx,
        controlOne.dy,
        controlTwo.dx,
        controlTwo.dy,
        next.dx,
        next.dy,
      );
    }
    return path;
  }

  double _xForHour(double hour, double width) => width * hour / 24;

  double _yForTension(int tension, double height) =>
      height - (height * tension / 10);

  @override
  bool shouldRepaint(covariant TensionCurvePainter oldDelegate) =>
      oldDelegate.points != points;
}
