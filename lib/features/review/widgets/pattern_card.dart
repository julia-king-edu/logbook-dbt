import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/tension_point.dart';
import '../../../core/utils/date_key.dart';
import '../../../l10n/app_localizations.dart';

class HourlyTensionAverage {
  const HourlyTensionAverage({required this.hour, required this.tension});

  final int hour;
  final double tension;
}

class ReviewPatternCard extends StatefulWidget {
  const ReviewPatternCard({
    super.key,
    required this.selectedMonday,
    required this.dayStartHour,
    required this.allTension,
    required this.computeWeeklyHourlyAverages,
  });

  final DateTime selectedMonday;
  final int dayStartHour;
  final Map<int, List<TensionPoint>> allTension;
  final List<HourlyTensionAverage> Function(List<List<TensionPoint>> weekDays)
      computeWeeklyHourlyAverages;

  @override
  State<ReviewPatternCard> createState() => _ReviewPatternCardState();
}

class _ReviewPatternCardState extends State<ReviewPatternCard> {
  final ScrollController _scrollController = ScrollController();
  bool _didInitialCenter = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _centerPatternPlot() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.maxScrollExtent <= 0) return;
    _scrollController.jumpTo(position.maxScrollExtent / 2);
  }

  String _patternHourLabel(int hour) {
    final actualHour = (widget.dayStartHour + hour) % 24;
    return '${actualHour.toString().padLeft(2, '0')}:00';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currentWeekDays = <List<TensionPoint>>[];
    final prevWeekDays = <List<TensionPoint>>[];

    final curMonday = widget.selectedMonday;
    final prevMonday = curMonday.subtract(const Duration(days: 7));

    for (var i = 0; i < 7; i++) {
      final curDate = curMonday.add(Duration(days: i));
      currentWeekDays.add(widget.allTension[dayKeyFromDate(curDate)] ?? const []);

      final prevDate = prevMonday.add(Duration(days: i));
      prevWeekDays.add(widget.allTension[dayKeyFromDate(prevDate)] ?? const []);
    }

    final currentAverages = widget.computeWeeklyHourlyAverages(currentWeekDays);
    final prevAverages = widget.computeWeeklyHourlyAverages(prevWeekDays);

    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final chartWidth = math.max(
              constraints.maxWidth - 32,
              24 * 26.0,
            );
            final hourWidth = chartWidth / 24;

            if (!_didInitialCenter) {
              _didInitialCenter = true;
              WidgetsBinding.instance.addPostFrameCallback(
                (_) => _centerPatternPlot(),
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 260,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      10,
                      (index) => Text(
                        '${10 - index}',
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textTiny,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    child: Column(
                      children: [
                        Container(
                          width: chartWidth,
                          height: 260,
                          decoration: BoxDecoration(
                            color: LogbookColors.ink,
                            borderRadius:
                                BorderRadius.circular(LogbookRadii.card),
                          ),
                          child: CustomPaint(
                            painter: _PatternPainter(
                              currentAverages: currentAverages,
                              previousAverages: prevAverages,
                            ),
                            child: const SizedBox.expand(),
                          ),
                        ),
                        const SizedBox(height: LogbookGaps.large),
                        SizedBox(
                          width: chartWidth,
                          height: 42,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: List.generate(
                              13,
                              (index) => Positioned(
                                left: index * hourWidth * 2 - hourWidth,
                                width: hourWidth * 2,
                                top: 0,
                                child: Transform.translate(
                                  offset: const Offset(-8, 0),
                                  child: Transform.rotate(
                                    angle: -math.pi / 4,
                                    alignment: Alignment.topCenter,
                                    child: Text(
                                      _patternHourLabel(index * 2),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: LogbookColors.muted,
                                        fontSize: LogbookFontSizes.textTiny,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Icon(
              Icons.layers_outlined,
              size: 16,
              color: LogbookColors.aqua,
            ),
            const SizedBox(width: LogbookGaps.small),
            Text(
              l10n.currentWeekLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            const SizedBox(width: LogbookGaps.large),
            Icon(
              Icons.layers_outlined,
              size: 16,
              color: LogbookColors.aqua.withValues(alpha: .35),
            ),
            const SizedBox(width: LogbookGaps.small),
            Text(
              l10n.previousWeekLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            const SizedBox(width: LogbookGaps.large),
            Container(
              width: 14,
              height: 2.5,
              color: LogbookColors.panelLight,
            ),
            const SizedBox(width: LogbookGaps.small),
            Text(
              l10n.reviewHighTensionThreshold,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PatternPainter extends CustomPainter {
  const _PatternPainter({
    required this.currentAverages,
    required this.previousAverages,
  });

  final List<HourlyTensionAverage> currentAverages;
  final List<HourlyTensionAverage> previousAverages;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .7)
      ..strokeWidth = 1;
    final thresholdPaint = Paint()
      ..color = LogbookColors.panelLight
      ..strokeWidth = 2.5;

    for (var index = 0; index <= 24; index++) {
      final x = size.width * index / 24;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        grid,
      );
    }

    for (var index = 1; index <= 10; index++) {
      final y = _yForTension(index, size.height);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        grid,
      );
    }

    final thresholdY = _yForTension(7, size.height);
    canvas.drawLine(
      Offset(0, thresholdY),
      Offset(size.width, thresholdY),
      thresholdPaint,
    );

    if (previousAverages.isNotEmpty) {
      final prevPaint = Paint()
        ..color = LogbookColors.aqua.withValues(alpha: .3)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      _drawAveragesCurve(canvas, size, previousAverages, prevPaint);
    }

    if (currentAverages.isNotEmpty) {
      final curPaint = Paint()
        ..color = LogbookColors.aqua
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      _drawAveragesCurve(canvas, size, currentAverages, curPaint);

      final dotPaint = Paint()..color = LogbookColors.mint;
      final alertPaint = Paint()
        ..color = LogbookColors.coral.withValues(alpha: .2);
      for (final point in currentAverages) {
        final position = Offset(
          _xForHour(point.hour, size.width),
          _yForTension(point.tension, size.height),
        );
        if (point.tension >= 7) {
          canvas.drawCircle(position, 12, alertPaint);
        }
        canvas.drawCircle(position, 4.5, dotPaint);
        canvas.drawCircle(
          position,
          4.5,
          Paint()
            ..color = point.tension >= 7
                ? LogbookColors.coral
                : LogbookColors.ink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }
  }

  void _drawAveragesCurve(
    Canvas canvas,
    Size size,
    List<HourlyTensionAverage> pts,
    Paint linePaint,
  ) {
    final sorted = [...pts]..sort((a, b) => a.hour.compareTo(b.hour));
    if (sorted.isEmpty) return;
    if (sorted.length == 1) {
      final pos = Offset(
        _xForHour(sorted.first.hour, size.width),
        _yForTension(sorted.first.tension, size.height),
      );
      canvas.drawCircle(pos, 3, linePaint);
      return;
    }
    final coordinates = sorted
        .map(
          (point) => Offset(
            _xForHour(point.hour, size.width),
            _yForTension(point.tension, size.height),
          ),
        )
        .toList();
    final path = Path()..moveTo(coordinates.first.dx, coordinates.first.dy);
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
    canvas.drawPath(path, linePaint);
  }

  double _xForHour(num hour, double width) => width * hour / 24;

  double _yForTension(num tension, double height) =>
      height - (height * (tension - 1) / 9);

  @override
  bool shouldRepaint(covariant _PatternPainter oldDelegate) => true;
}
