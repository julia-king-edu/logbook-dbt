import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/tension_point.dart';

/// Analysis state of a high-tension (`>= 7`) hour point on the curve.
enum CrisisPointStatus { unanalyzed, general, dissociation }

class TensionCurvePainter extends CustomPainter {
  const TensionCurvePainter({
    required this.points,
    this.showTensionDotNumbers = true,
    this.crisisStatuses = const {},
    this.crisisStatusesByMinute,
    this.dayStartHour = 0,
    this.intervalMinutes = 60,
    this.selectedHour,
    this.selectedMinute,
    this.previewHour,
    this.previewMinute,
    this.previewTension,
  });

  final List<TensionPoint> points;
  final bool showTensionDotNumbers;
  final Map<int, CrisisPointStatus> crisisStatuses;
  final Map<int, CrisisPointStatus>? crisisStatusesByMinute;
  final int dayStartHour;
  final int intervalMinutes;
  final int? selectedHour;
  final int? selectedMinute;
  final int? previewHour;
  final int? previewMinute;
  final int? previewTension;

  Color _crisisColorFor(TensionPoint point) {
    final byMinute = crisisStatusesByMinute;
    final status = byMinute != null
        ? byMinute[point.cycleMinute(dayStartHour)]
        : crisisStatuses[point.hour];
    return switch (status) {
      CrisisPointStatus.general => LogbookColors.purple,
      CrisisPointStatus.dissociation => LogbookColors.amber,
      _ => LogbookColors.coral,
    };
  }

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .8)
      ..strokeWidth = 1;
    final minorGridPaint = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .35)
      ..strokeWidth = 0.8;
    final linePaint = Paint()
      ..color = LogbookColors.aqua
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final areaPaint = Paint()
      ..color = LogbookColors.aqua.withValues(alpha: .08)
      ..style = PaintingStyle.fill;
    final thresholdPaint = Paint()
      ..color = LogbookColors.panelLight
      ..strokeWidth = 2.5;

    final outerRRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(LogbookRadii.medium),
    );
    final outerBorderPaint = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .8)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    canvas.save();
    canvas.clipRRect(outerRRect);

    for (var index = 2; index <= 9; index++) {
      final y = _yForTension(index, size.height);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final slotCount = 1440 ~/ intervalMinutes;
    for (var index = 1; index < slotCount; index++) {
      final minuteOfDay = index * intervalMinutes;
      final x = _xForHour(minuteOfDay / 60.0, size.width);
      final isFullHour = minuteOfDay % 60 == 0;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        isFullHour ? gridPaint : minorGridPaint,
      );
    }

    final effectiveSelectedHour = selectedMinute != null
        ? selectedMinute! / 60.0
        : selectedHour?.toDouble();
    if (effectiveSelectedHour != null) {
      final sx = _xForHour(effectiveSelectedHour, size.width);
      final colWidth = size.width / slotCount;
      canvas.drawRect(
        Rect.fromLTWH(
          (sx - colWidth / 2).clamp(0, size.width),
          0,
          colWidth,
          size.height,
        ),
        Paint()..color = LogbookColors.aqua.withValues(alpha: .08),
      );
      canvas.drawLine(
        Offset(sx, 0),
        Offset(sx, size.height),
        Paint()
          ..color = LogbookColors.aqua.withValues(alpha: .45)
          ..strokeWidth = 1.5,
      );
    }

    final thresholdY = _yForTension(7, size.height);
    canvas.drawLine(
      Offset(0, thresholdY),
      Offset(size.width, thresholdY),
      thresholdPaint,
    );

    final orderedPoints = [...points]
      ..sort(
        (a, b) => a
            .cycleMinute(dayStartHour)
            .compareTo(b.cycleMinute(dayStartHour)),
      );
    Path? curve;
    if (orderedPoints.isNotEmpty) {
      curve = _curvePath(orderedPoints, size);
      final area = Path.from(curve)
        ..lineTo(
          _xForHour(orderedPoints.last.cycleHourPosition(dayStartHour), size.width),
          size.height,
        )
        ..lineTo(
          _xForHour(orderedPoints.first.cycleHourPosition(dayStartHour), size.width),
          size.height,
        )
        ..close();
      canvas.drawPath(area, areaPaint);
    }

    canvas.restore();
    canvas.drawRRect(outerRRect, outerBorderPaint);

    final badgeBgPaint = Paint()..color = LogbookColors.ink;
    if (curve != null) {
      canvas.drawPath(curve, linePaint);

      for (final point in orderedPoints) {
        final position = Offset(
          _xForHour(point.cycleHourPosition(dayStartHour), size.width),
          _yForTension(point.tension, size.height),
        );
        final isHigh = point.tension >= 7;
        final accent = isHigh ? _crisisColorFor(point) : LogbookColors.aqua;
        if (isHigh) {
          canvas.drawCircle(
            position,
            12,
            Paint()..color = accent.withValues(alpha: .22),
          );
        }
        if (showTensionDotNumbers) {
          canvas.drawCircle(position, 8.5, badgeBgPaint);
          canvas.drawCircle(
            position,
            8.5,
            Paint()
              ..color = accent
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.8,
          );
          final tp = TextPainter(
            text: TextSpan(
              text: '${point.tension}',
              style: TextStyle(
                color: accent,
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          tp.paint(
            canvas,
            Offset(position.dx - tp.width / 2, position.dy - tp.height / 2),
          );
        } else {
          canvas.drawCircle(position, 5.0, badgeBgPaint);
          canvas.drawCircle(
            position,
            5.0,
            Paint()
              ..color = accent
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.0,
          );
        }
      }
    }

    final effectivePreviewHour = previewMinute != null
        ? previewMinute! / 60.0
        : previewHour?.toDouble();
    if (effectivePreviewHour != null && previewTension != null) {
      final px = _xForHour(effectivePreviewHour, size.width);
      final py = _yForTension(previewTension!, size.height);
      final isHigh = previewTension! >= 7;
      final previewColor = isHigh ? LogbookColors.coral : LogbookColors.mint;
      final crosshairPaint = Paint()
        ..color = previewColor.withValues(alpha: .6)
        ..strokeWidth = 1.5;
      canvas.drawLine(
        Offset(px, 0),
        Offset(px, size.height),
        crosshairPaint,
      );
      canvas.drawLine(Offset(0, py), Offset(size.width, py), crosshairPaint);
      canvas.drawCircle(
        Offset(px, py),
        12,
        Paint()..color = previewColor.withValues(alpha: .22),
      );
      canvas.drawCircle(
        Offset(px, py),
        6,
        Paint()..color = previewColor,
      );
      canvas.drawCircle(
        Offset(px, py),
        6,
        Paint()
          ..color = LogbookColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  Path _curvePath(List<TensionPoint> points, Size size) {
    if (points.length == 1) {
      final position = Offset(
        _xForHour(points.first.cycleHourPosition(dayStartHour), size.width),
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
            _xForHour(point.cycleHourPosition(dayStartHour), size.width),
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

  double _xForHour(num hour, double width) => width * hour / 24;

  double _yForTension(int tension, double height) =>
      height - (height * (tension - 1) / 9);

  @override
  bool shouldRepaint(covariant TensionCurvePainter oldDelegate) => true;
}
