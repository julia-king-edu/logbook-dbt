import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../l10n/app_localizations.dart';
import '../reports/logbook_pdf_report.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key, required this.config, required this.database});

  final LogbookConfig config;
  final LogbookDatabase database;

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  DateTime selectedWeek = DateTime.now();

  DateTime get selectedMonday {
    final monday = selectedWeek.subtract(
      Duration(days: selectedWeek.weekday - 1),
    );
    return DateTime(monday.year, monday.month, monday.day);
  }

  Future<void> exportReview() async {
    final l10n = AppLocalizations.of(context);
    final dailyLogs = await widget.database.loadDailyLogs();
    final analyses = await widget.database.loadCrisisAnalyses();
    final allTension = await widget.database.loadAllTensionPoints();

    final analysesByWeekday = <int, List<CrisisAnalysis>>{};
    for (final analysis in analyses) {
      final date = DateTime(
        analysis.dayKey ~/ 10000,
        (analysis.dayKey % 10000) ~/ 100,
        analysis.dayKey % 100,
      );
      analysesByWeekday.putIfAbsent(date.weekday, () => []).add(analysis);
    }

    final dailyByWeekday = <int, DailyProtocolLog>{};
    final pointsByWeekday = <int, List<TensionPoint>>{};
    for (var i = 0; i < 7; i++) {
      final dayDate = selectedMonday.add(Duration(days: i));
      final k = dayDate.year * 10000 + dayDate.month * 100 + dayDate.day;
      if (dailyLogs[k] != null) {
        dailyByWeekday[i + 1] = dailyLogs[k]!;
      }
      pointsByWeekday[i + 1] = allTension[k] ?? [];
    }

    final file = await LogbookPdfReport.exportWeeklyReport(
      config: widget.config,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: analysesByWeekday,
      dailyLogsByWeekday: dailyByWeekday,
      l10n: l10n,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.reviewPdfSaved(file.path))));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FutureBuilder<
      (Map<int, DailyProtocolLog>, Map<int, List<TensionPoint>>)
    >(
      future: Future.wait([
        widget.database.loadDailyLogs(),
        widget.database.loadAllTensionPoints(),
      ]).then((v) => (v[0] as Map<int, DailyProtocolLog>, v[1] as Map<int, List<TensionPoint>>)),
      builder: (context, snapshot) {
        final logs = snapshot.data?.$1 ?? const {};
        final tension = snapshot.data?.$2 ?? const {};

        return ListView(
          padding: LogbookInsets.screen,
          children: [
            _weekSelector(l10n),
            const SizedBox(height: LogbookGaps.section),
            _section(
              l10n.weeklyMatrixSection,
              _matrix(logs, l10n),
            ),
            const SizedBox(height: LogbookGaps.section),
            _section(l10n.tensionPatternsSection, _patternCard(tension, l10n)),
            const SizedBox(height: LogbookGaps.section),
            _section(
              l10n.offlineExportSection,
              Row(
                children: [
                  const Icon(
                    Icons.ios_share_rounded,
                    color: LogbookColors.aqua,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      l10n.offlineExportSubtitle,
                      style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                    ),
                  ),
                  TextButton(
                    onPressed: exportReview,
                    child: Text(
                      l10n.export,
                      style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _weekSelector(AppLocalizations l10n) {
    final monday = selectedMonday;
    final sunday = monday.add(const Duration(days: 6));
    final label =
        '${monday.day}.${monday.month}.${monday.year} - ${sunday.day}.${sunday.month}.${sunday.year}';
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: LogbookPaddings.padSmall,
        vertical: LogbookPaddings.padTiny,
      ),
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.chevron_left_rounded,
              color: LogbookColors.mint,
            ),
            onPressed: () => setState(() {
              selectedWeek = selectedWeek.subtract(const Duration(days: 7));
            }),
          ),
          Expanded(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.chevron_right_rounded,
              color: LogbookColors.mint,
            ),
            onPressed: () => setState(() {
              selectedWeek = selectedWeek.add(const Duration(days: 7));
            }),
          ),
          IconButton(
            tooltip: l10n.exportVectorPdfTooltip,
            onPressed: exportReview,
            icon: const Icon(
              Icons.picture_as_pdf_outlined,
              color: LogbookColors.mint,
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, Widget child) => Material(
    color: LogbookColors.deepTeal,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      side: const BorderSide(color: LogbookColors.panelLight),
    ),
    child: ExpansionTile(
      shape: const Border(),
      collapsedShape: const Border(),
      initiallyExpanded: true,
      tilePadding: LogbookInsets.sectionHeader,
      childrenPadding: LogbookInsets.sectionBody,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      leading: const Icon(Icons.analytics_outlined, color: LogbookColors.aqua),
      children: [child],
    ),
  );

  Widget _matrix(Map<int, DailyProtocolLog> logs, AppLocalizations l10n) {
    final days = l10n.matrixWeekdays;
    final monday = selectedMonday;
    final rows = <(String, String Function(DailyProtocolLog?))>[
      (l10n.distressLabel, (log) => log == null ? '-' : '${log.distress}'),
      (
        l10n.selfCompassionLabel,
        (log) => log == null ? '-' : '${log.selfCompassion}',
      ),
      (
        l10n.suicidalIdeationLabel,
        (log) => log == null ? '-' : '${log.suicidalIdeation}',
      ),
      (
        l10n.dissociationLabel,
        (log) => log == null ? '-' : '${log.dissociation}',
      ),
      (
        l10n.sleepQualityLabel,
        (log) => log == null ? '-' : '${log.sleepQuality}',
      ),
      (
        l10n.skillsAppliedLabel,
        (log) => log == null ? '-' : '${log.skillsApplied}',
      ),
      (
        l10n.therapyTrustLabel,
        (log) => log == null ? '-' : '${log.therapyTrust}',
      ),
      (
        l10n.pleasantActivitiesLabel,
        (log) => log == null ? '-' : '${log.pleasantActivities}',
      ),
      (l10n.exerciseLabel, (log) => log == null ? '-' : '${log.exercise}'),
      (
        l10n.therapyTasksLabel,
        (log) => log == null ? '-' : (log.therapyTasks ? l10n.yes : l10n.no),
      ),
      (
        l10n.fluidIntakeLabel,
        (log) => log == null || log.fluidIntakeMl <= 0
            ? '-'
            : '${log.fluidIntakeMl} ml',
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 14,
        dataRowMinHeight: 30,
        dataRowMaxHeight: 36,
        headingRowHeight: 38,
        headingRowColor: const WidgetStatePropertyAll(LogbookColors.panelLight),
        columns: [
          DataColumn(
            label: Text(
              l10n.matrixMetric,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          ),
          ...List.generate(7, (index) {
            final dayDate = monday.add(Duration(days: index));
            return DataColumn(
              label: Text(
                '${days[index]}\n${dayDate.day.toString().padLeft(2, '0')}.${dayDate.month.toString().padLeft(2, '0')}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textTiny,
                ),
              ),
            );
          }),
        ],
        rows: rows
            .map(
              (row) => DataRow(
                cells: [
                  DataCell(
                    Text(
                      row.$1,
                      style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                    ),
                  ),
                  ...List.generate(
                    7,
                    (index) {
                      final dayDate = monday.add(Duration(days: index));
                      final k = dayDate.year * 10000 +
                          dayDate.month * 100 +
                          dayDate.day;
                      return DataCell(
                        Text(
                          row.$2(logs[k]),
                          style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                        ),
                      );
                    },
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _patternCard(
    Map<int, List<TensionPoint>> allTension,
    AppLocalizations l10n,
  ) {
    final currentWeekPoints = <TensionPoint>[];
    final prevWeekPoints = <TensionPoint>[];

    final curMonday = selectedMonday;
    final prevMonday = curMonday.subtract(const Duration(days: 7));

    for (var i = 0; i < 7; i++) {
      final curDate = curMonday.add(Duration(days: i));
      final curK =
          curDate.year * 10000 + curDate.month * 100 + curDate.day;
      currentWeekPoints.addAll(allTension[curK] ?? []);

      final prevDate = prevMonday.add(Duration(days: i));
      final prevK =
          prevDate.year * 10000 + prevDate.month * 100 + prevDate.day;
      prevWeekPoints.addAll(allTension[prevK] ?? []);
    }

    return Column(
      children: [
        Container(
          height: 130,
          decoration: BoxDecoration(
            color: LogbookColors.ink,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: CustomPaint(
            painter: _PatternPainter(
              currentPoints: currentWeekPoints,
              previousPoints: prevWeekPoints,
            ),
            child: const SizedBox.expand(),
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            const Icon(
              Icons.layers_outlined,
              size: 16,
              color: LogbookColors.aqua,
            ),
            const SizedBox(width: LogbookGaps.small),
            Text(
              l10n.currentWeekLabel,
              style: const TextStyle(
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
              style: const TextStyle(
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
    required this.currentPoints,
    required this.previousPoints,
  });

  final List<TensionPoint> currentPoints;
  final List<TensionPoint> previousPoints;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .7)
      ..strokeWidth = 1;
    for (var index = 0; index <= 6; index++) {
      canvas.drawLine(
        Offset(size.width * index / 6, 0),
        Offset(size.width * index / 6, size.height),
        grid,
      );
    }
    for (var index = 0; index <= 4; index++) {
      canvas.drawLine(
        Offset(0, size.height * index / 4),
        Offset(size.width, size.height * index / 4),
        grid,
      );
    }

    // Draw previous week curve (translucent)
    if (previousPoints.isNotEmpty) {
      final prevPaint = Paint()
        ..color = LogbookColors.aqua.withValues(alpha: .3)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;
      _drawPointsCurve(canvas, size, previousPoints, prevPaint);
    }

    // Draw current week curve (solid)
    if (currentPoints.isNotEmpty) {
      final curPaint = Paint()
        ..color = LogbookColors.aqua
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke;
      _drawPointsCurve(canvas, size, currentPoints, curPaint);
    }
  }

  void _drawPointsCurve(
    Canvas canvas,
    Size size,
    List<TensionPoint> pts,
    Paint linePaint,
  ) {
    final sorted = [...pts]..sort((a, b) => a.hour.compareTo(b.hour));
    final path = Path();
    for (var i = 0; i < sorted.length; i++) {
      final x = sorted[i].hour / 24 * size.width;
      final y = size.height - (size.height * (sorted[i].tension - 1) / 9);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _PatternPainter oldDelegate) => true;
}
