import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../crisis/crisis_safety_sheet.dart';
import 'widgets/tension_curve_painter.dart';

class TensionCurveScreen extends StatefulWidget {
  const TensionCurveScreen({super.key, required this.config});

  final LogbookConfig config;

  @override
  State<TensionCurveScreen> createState() => _TensionCurveScreenState();
}

class _TensionCurveScreenState extends State<TensionCurveScreen> {
  final List<TensionPoint> points = [];
  bool hasShownCrisis = false;

  void addPoint(Offset localPosition, Size size) {
    final hour = (localPosition.dx / size.width * 24)
        .clamp(0, 23.99)
        .toDouble();
    final tension = (10 - localPosition.dy / size.height * 10).round().clamp(
      1,
      10,
    );
    final point = TensionPoint(hour: hour, tension: tension);
    setState(() {
      points.removeWhere((existing) => (existing.hour - hour).abs() < .75);
      points.add(point);
    });
    if (tension >= 7 && !hasShownCrisis) {
      hasShownCrisis = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          showCrisisSafetySheet(
            context,
            reason:
                'A tension point of $tension/10 was recorded. Your curve is saved in this moment; the rest can wait.',
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final highTension = points.any((point) => point.tension >= 7);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
      children: [
        const Text(
          'SPANNUNGSKURVE',
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Notice the shape.',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Text(
          '${widget.config.cycle.startLabel} to ${widget.config.cycle.endLabel}  •  tap anywhere to place a point',
          style: const TextStyle(color: LogbookColors.muted, height: 1.4),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: highTension
                  ? LogbookColors.coral.withValues(alpha: .5)
                  : LogbookColors.panelLight,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Text(
                    'Tension',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  Text(
                    '${points.length} ${points.length == 1 ? 'point' : 'points'}',
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 260,
                width: double.infinity,
                child: LayoutBuilder(
                  builder: (context, constraints) => GestureDetector(
                    onTapDown: (details) => addPoint(
                      details.localPosition,
                      Size(constraints.maxWidth, 260),
                    ),
                    child: CustomPaint(
                      painter: TensionCurvePainter(points: points),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.config.cycle.startLabel,
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  const Text(
                    '12:00',
                    style: TextStyle(color: LogbookColors.muted, fontSize: 11),
                  ),
                  Text(
                    widget.config.cycle.endLabel,
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (highTension) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: LogbookColors.coral.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: LogbookColors.coral.withValues(alpha: .35),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.pause_circle_outline_rounded,
                  color: LogbookColors.coral,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'High tension recorded. Your 5-step analysis is deferred until you feel grounded.',
                    style: TextStyle(color: LogbookColors.mint, height: 1.35),
                  ),
                ),
                TextButton(
                  onPressed: () => showCrisisSafetySheet(
                    context,
                    reason: 'You marked a high-tension moment. Choose one grounding step before doing any analysis.',
                  ),
                  child: const Text(
                    'Ground',
                    style: TextStyle(color: LogbookColors.coral),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        _legend(),
      ],
    );
  }

  Widget _legend() => Row(
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: LogbookColors.aqua,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(width: 8),
      const Text(
        'Logged tension',
        style: TextStyle(color: LogbookColors.muted, fontSize: 12),
      ),
      const SizedBox(width: 18),
      Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: LogbookColors.coral,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(width: 8),
      const Text(
        'Grounding threshold',
        style: TextStyle(color: LogbookColors.muted, fontSize: 12),
      ),
    ],
  );
}
