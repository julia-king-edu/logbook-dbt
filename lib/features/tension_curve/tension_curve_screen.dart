import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../l10n/app_localizations.dart';
import '../chain_analysis/deferred_chain_analysis_sheet.dart';
import '../crisis/crisis_safety_sheet.dart';
import '../reports/logbook_pdf_report.dart';
import '../shared/day_selector.dart';
import 'widgets/tension_curve_painter.dart';

class TensionCurveScreen extends StatefulWidget {
  const TensionCurveScreen({
    super.key,
    required this.config,
    required this.database,
    required this.date,
    required this.onDateChanged,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;

  @override
  State<TensionCurveScreen> createState() => _TensionCurveScreenState();
}

class _TensionCurveScreenState extends State<TensionCurveScreen> {
  final List<TensionPoint> points = [];
  final Set<int> safetyShownHours = {};

  @override
  void initState() {
    super.initState();
    _loadPoints();
  }

  @override
  void didUpdateWidget(covariant TensionCurveScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.date != widget.date) {
      _loadPoints();
    }
  }

  Future<void> _loadPoints() async {
    final requestedDayKey = _dayKey;
    final saved = await widget.database.loadTensionPoints(requestedDayKey);
    if (!mounted || requestedDayKey != _dayKey) return;
    setState(() {
      points
        ..clear()
        ..addAll(saved);
      safetyShownHours.clear();
    });
  }

  Future<void> exportReport() async {
    final l10n = AppLocalizations.of(context);
    final analyses = await widget.database.loadCrisisAnalyses();
    final dailyLogs = await widget.database.loadDailyLogs();
    final analysesByWeekday = <int, List<CrisisAnalysis>>{};
    for (final analysis in analyses) {
      final date = DateTime(
        analysis.dayKey ~/ 10000,
        (analysis.dayKey % 10000) ~/ 100,
        analysis.dayKey % 100,
      );
      analysesByWeekday.putIfAbsent(date.weekday, () => []).add(analysis);
    }
    final dailyLogsByWeekday = <int, DailyProtocolLog>{};
    for (final log in dailyLogs.values) {
      final date = DateTime(
        log.dayKey ~/ 10000,
        (log.dayKey % 10000) ~/ 100,
        log.dayKey % 100,
      );
      dailyLogsByWeekday[date.weekday] = log;
    }
    final file = await LogbookPdfReport.exportWeeklyReport(
      config: widget.config,
      pointsByWeekday: {widget.date.weekday: points},
      analysesByWeekday: analysesByWeekday,
      dailyLogsByWeekday: dailyLogsByWeekday,
      l10n: l10n,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.reportSaved(file.path))),
    );
  }

  void addPoint(Offset localPosition, Size size) {
    final hour = (localPosition.dx / size.width * 24).round().clamp(0, 23);
    final tension = (10 - localPosition.dy / size.height * 10).round().clamp(
      1,
      10,
    );
    final point = TensionPoint(
      hour: hour,
      tension: tension,
      loggedAt: DateTime.now(),
    );
    setState(() {
      points.removeWhere((existing) => existing.hour == hour);
      points.add(point);
    });
    widget.database.saveTensionPoint(_dayKey, point);
    final isRecent = _isRecentCrisisPoint(point);
    if (tension >= 7 && isRecent && safetyShownHours.add(hour)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          showCrisisSafetySheet(
            context,
            reason: l10n.tensionCrisisRecorded(tension, _hourLabel(hour)),
            showContacts: widget.config.showCrisisContacts,
          );
        }
      });
    }
  }

  bool _isRecentCrisisPoint(TensionPoint point) {
    final now = DateTime.now();
    var cycleStart = DateTime(
      widget.date.year,
      widget.date.month,
      widget.date.day,
      widget.config.cycle.startHour,
    );
    if (now.isBefore(cycleStart)) {
      cycleStart = cycleStart.subtract(const Duration(days: 1));
    }
    final pointTime = cycleStart.add(Duration(hours: point.hour));
    final age = now.difference(pointTime);
    return !age.isNegative &&
        age.inMinutes <= widget.config.crisisPopupWindowMinutes;
  }

  void deletePoint(Offset localPosition, Size size) {
    final hour = (localPosition.dx / size.width * 24).round().clamp(0, 23);
    final removed = points.where((point) => point.hour == hour).toList();
    if (removed.isEmpty) return;
    setState(() => points.removeWhere((point) => point.hour == hour));
    widget.database.deleteTensionPoint(_dayKey, hour);
  }

  String _hourLabel(int hour) {
    final actualHour = (widget.config.cycle.startHour + hour) % 24;
    return '${actualHour.toString().padLeft(2, '0')}:00';
  }

  int get _dayKey {
    return widget.date.year * 10000 + widget.date.month * 100 + widget.date.day;
  }

  String _crisisKey(TensionPoint point) => '$_dayKey-${point.hour}';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final highTension = points.any((point) => point.tension >= 7);
    final crisisPoints = [...points.where((point) => point.tension >= 7)]
      ..sort((a, b) => a.hour.compareTo(b.hour));

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        DaySelector(date: widget.date, onChanged: widget.onDateChanged),
        const SizedBox(height: LogbookGaps.section),
        Container(
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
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
                  Text(
                    l10n.tensionLabel,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textLarge,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    l10n.pointsCount(points.length),
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: LogbookGaps.medium),
              LayoutBuilder(
                builder: (context, constraints) {
                  final chartWidth = math.max(
                    constraints.maxWidth - 32,
                    24 * 42.0,
                  );
                  final hourWidth = chartWidth / 24;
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
                              style: const TextStyle(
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
                          scrollDirection: Axis.horizontal,
                          child: Column(
                            children: [
                              SizedBox(
                                width: chartWidth,
                                height: 260,
                                child: GestureDetector(
                                  onTapDown: (details) => addPoint(
                                    details.localPosition,
                                    Size(chartWidth, 260),
                                  ),
                                  onLongPressStart: (details) => deletePoint(
                                    details.localPosition,
                                    Size(chartWidth, 260),
                                  ),
                                  child: CustomPaint(
                                    painter: TensionCurvePainter(
                                      points: points,
                                    ),
                                    child: const SizedBox.expand(),
                                  ),
                                ),
                              ),
                              const SizedBox(height: LogbookGaps.small),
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
                                            _hourLabel(index * 2),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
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
            ],
          ),
        ),
        if (highTension) ...[
          const SizedBox(height: LogbookGaps.small),
          Container(
            padding: LogbookInsets.cardTight,
            decoration: BoxDecoration(
              color: LogbookColors.coral.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(LogbookRadii.card),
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
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    l10n.highTensionBanner,
                    style: const TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.35,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => showCrisisSafetySheet(
                    context,
                    reason: l10n.groundReason,
                    showContacts: widget.config.showCrisisContacts,
                  ),
                  child: Text(
                    l10n.groundButton,
                    style: const TextStyle(
                      color: LogbookColors.coral,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Column(
            children: crisisPoints
                .map(
                  (point) => Padding(
                    padding: const EdgeInsets.only(bottom: LogbookPaddings.padSmall),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => showDeferredChainAnalysisSheet(
                          context,
                          database: widget.database,
                          crisisKey: _crisisKey(point),
                          dayKey: _dayKey,
                          hour: point.hour,
                          tension: point.tension,
                          trigger: l10n.deferredAnalysisTrigger(
                            _hourLabel(point.hour),
                            point.tension,
                          ),
                        ),
                        icon: const Icon(Icons.history_edu_rounded),
                        label: Text(
                          l10n.analyzeCrisisPoint(_hourLabel(point.hour)),
                          style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
        const SizedBox(height: LogbookGaps.medium),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: exportReport,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(
              l10n.exportLocalPdfReport,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.panelLight,
              foregroundColor: LogbookColors.mint,
            ),
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        _legend(l10n),
      ],
    );
  }

  Widget _legend(AppLocalizations l10n) => Row(
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: LogbookColors.aqua,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(width: LogbookGaps.small),
      Text(
        l10n.loggedTension,
        style: const TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
        ),
      ),
      const SizedBox(width: LogbookGaps.large),
      Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: LogbookColors.coral,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(width: LogbookGaps.small),
      Text(
        l10n.groundingThreshold,
        style: const TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
        ),
      ),
    ],
  );
}
