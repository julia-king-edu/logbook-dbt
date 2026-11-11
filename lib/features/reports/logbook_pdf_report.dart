import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../l10n/app_localizations.dart';

class LogbookPdfReport {
  const LogbookPdfReport._();

  static Future<File> exportWeeklyReport({
    required LogbookConfig config,
    required Map<int, List<TensionPoint>> pointsByWeekday,
    required Map<int, List<CrisisAnalysis>> analysesByWeekday,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
    AppLocalizations? l10n,
  }) async {
    final reportL10n = l10n ??
        AppLocalizations.lookupAppLocalizations(
          Locale(config.languageCode ?? 'en'),
        );
    final document = pw.Document(title: reportL10n.pdfWeeklyProtocolTitle);
    final teal = PdfColor.fromHex('#0B3037');
    final aqua = PdfColor.fromHex('#2A9D8F');
    final muted = PdfColor.fromHex('#607D7D');
    final today = DateTime.now();
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final weekdays = reportL10n.matrixWeekdays;

    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(28),
        build: (context) => _weeklyMatrixPage(
          config: config,
          monday: monday,
          weekdays: weekdays,
          dailyLogsByWeekday: dailyLogsByWeekday,
          teal: teal,
          muted: muted,
          l10n: reportL10n,
        ),
      ),
    );

    for (var index = 0; index < 7; index++) {
      final date = monday.add(Duration(days: index));
      document.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: const pw.EdgeInsets.all(28),
          build: (context) => _dailyCurvePage(
            config: config,
            date: date,
            points: pointsByWeekday[index + 1] ?? const [],
            analyses: analysesByWeekday[index + 1] ?? const [],
            dayName: reportL10n.formatWeekday(index + 1),
            teal: teal,
            aqua: aqua,
            muted: muted,
            l10n: reportL10n,
          ),
        ),
      );
    }

    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/logbook-weekly-report.pdf');
    await file.writeAsBytes(await document.save());
    return file;
  }

  static pw.Widget _weeklyMatrixPage({
    required LogbookConfig config,
    required DateTime monday,
    required List<String> weekdays,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
    required PdfColor teal,
    required PdfColor muted,
    required AppLocalizations l10n,
  }) {
    final headers = List.generate(
      7,
      (index) =>
          '${weekdays[index]}\n${monday.add(Duration(days: index)).day.toString().padLeft(2, '0')}.${monday.add(Duration(days: index)).month.toString().padLeft(2, '0')}',
    );
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _reportHeader(
          l10n.pdfWeeklyProtocolTitle,
          l10n.pdfWeekOf(monday.day, monday.month, monday.year),
          config,
          teal,
          muted,
          l10n,
        ),
        pw.SizedBox(height: 22),
        pw.Table(
          border: pw.TableBorder.all(color: PdfColors.grey500),
          columnWidths: {
            0: const pw.FlexColumnWidth(2.8),
            for (var index = 1; index <= 7; index++)
              index: const pw.FlexColumnWidth(1),
          },
          children: [
            _row([l10n.matrixMetric, ...headers], header: true, teal: teal),
            _row([
              l10n.pdfPleasantEvents,
              ...List.generate(
                7,
                (index) =>
                    dailyLogsByWeekday[index + 1]?.pleasantEvents.isNotEmpty ==
                            true
                        ? dailyLogsByWeekday[index + 1]!.pleasantEvents
                        : '-',
              ),
            ]),
            _row([
              l10n.pdfUnpleasantEvents,
              ...List.generate(
                7,
                (index) =>
                    dailyLogsByWeekday[index + 1]?.difficultEvents.isNotEmpty ==
                            true
                        ? dailyLogsByWeekday[index + 1]!.difficultEvents
                        : '-',
              ),
            ]),
            _row([
              l10n.pdfSelfEfficacyMoment,
              ...List.generate(
                7,
                (index) =>
                    dailyLogsByWeekday[index + 1]
                                ?.selfEfficacyMoment
                                .isNotEmpty ==
                            true
                        ? dailyLogsByWeekday[index + 1]!.selfEfficacyMoment
                        : '-',
              ),
            ]),
            _row([
              l10n.pdfDistress,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.distress,
                ),
              ),
            ]),
            _row([
              l10n.pdfSelfCompassion,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.selfCompassion,
                ),
              ),
            ]),
            _row([
              l10n.pdfSuicidalIdeation,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.suicidalIdeation,
                ),
              ),
            ]),
            _row([
              l10n.pdfDissociation,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.dissociation,
                ),
              ),
            ]),
            _row([
              l10n.pdfSleepQuality,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.sleepQuality,
                ),
              ),
            ]),
            _row([
              l10n.pdfNewWaysThought,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  if (log == null || log.newWaysData.isEmpty) return '-';
                  final firstSkill = config.skills.firstOrNull ?? '';
                  final item = log.newWaysData[firstSkill] as Map?;
                  final val = item?['thought'];
                  if (val == null) return '-';
                  return val == true ? 'Ja' : 'Nein';
                },
              ),
            ]),
            _row([
              l10n.pdfNewWaysTried,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  if (log == null || log.newWaysData.isEmpty) return '-';
                  final firstSkill = config.skills.firstOrNull ?? '';
                  final item = log.newWaysData[firstSkill] as Map?;
                  final tried = item?['tried'];
                  return tried != null ? '$tried' : '-';
                },
              ),
            ]),
            _row([
              l10n.pdfSkillsApplied,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.skillsApplied,
                ),
              ),
            ]),
            _row([
              l10n.pdfTherapyTrust,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.therapyTrust,
                ),
              ),
            ]),
            _row([
              l10n.pdfPleasantActivities,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.pleasantActivities,
                ),
              ),
            ]),
            _row([
              l10n.pdfExercise,
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.exercise,
                ),
              ),
            ]),
            _row([
              l10n.pdfTherapyTasks,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  if (log == null || log.therapyTasks == null) return '-';
                  return log.therapyTasks! ? 'Ja' : 'Nein';
                },
              ),
            ]),
            _row([
              l10n.pdfProblemBehaviorUrge,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  if (log == null || log.problemBehaviorsData.isEmpty) return '-';
                  final first = config.targetBehaviors.firstOrNull ?? '';
                  final item = log.problemBehaviorsData[first] as Map?;
                  final urge = item?['urge'];
                  return urge != null ? '$urge' : '-';
                },
              ),
            ]),
            _row([
              l10n.pdfProblemBehaviorAction,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  if (log == null || log.problemBehaviorsData.isEmpty) return '-';
                  final first = config.targetBehaviors.firstOrNull ?? '';
                  final item = log.problemBehaviorsData[first] as Map?;
                  final val = item?['action'];
                  if (val == null) return '-';
                  return val == true ? 'Ja' : 'Nein';
                },
              ),
            ]),
            _row([
              l10n.pdfHydration,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  return log == null || log.fluidIntakeMl <= 0
                      ? '-'
                      : '${log.fluidIntakeMl} ml';
                },
              ),
            ]),
            _row([
              l10n.pdfMenstruation,
              ...List.generate(
                7,
                (index) {
                  final log = dailyLogsByWeekday[index + 1];
                  if (log == null || log.menstruation == null) return '-';
                  return log.menstruation! ? 'Ja' : 'Nein';
                },
              ),
            ]),
          ],
        ),
        pw.SizedBox(height: 18),
        pw.Row(
          children: [
            pw.Expanded(
              child: pw.Text(
                '${l10n.pdfMostPleasantWeek} ${dailyLogsByWeekday[7]?.mostPleasantWeekly.isNotEmpty == true ? dailyLogsByWeekday[7]!.mostPleasantWeekly : '________________________________'}',
                style: pw.TextStyle(fontSize: 10, color: muted),
              ),
            ),
            pw.Expanded(
              child: pw.Text(
                '${l10n.pdfMostUnpleasantWeek} ${dailyLogsByWeekday[7]?.mostUnpleasantWeekly.isNotEmpty == true ? dailyLogsByWeekday[7]!.mostUnpleasantWeekly : '________________________________'}',
                style: pw.TextStyle(fontSize: 10, color: muted),
              ),
            ),
          ],
        ),
        pw.Spacer(),
        pw.Text(
          l10n.pdfGeneratedLocally,
          style: pw.TextStyle(color: muted, fontSize: 9),
        ),
      ],
    );
  }

  static pw.Widget _dailyCurvePage({
    required LogbookConfig config,
    required DateTime date,
    required List<TensionPoint> points,
    required List<CrisisAnalysis> analyses,
    required String dayName,
    required PdfColor teal,
    required PdfColor aqua,
    required PdfColor muted,
    required AppLocalizations l10n,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _reportHeader(
          l10n.pdfTensionCurveTitle,
          '$dayName, ${date.day}.${date.month}.${date.year}',
          config,
          teal,
          muted,
          l10n,
        ),
        pw.SizedBox(height: 20),
        pw.Text(
          l10n.pdfTensionScaleLabel,
          style: pw.TextStyle(
            fontSize: 13,
            fontWeight: pw.FontWeight.bold,
            color: teal,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Container(
          height: 370,
          padding: const pw.EdgeInsets.fromLTRB(8, 18, 18, 26),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey500),
          ),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              pw.SizedBox(
                width: 24,
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    10,
                    (index) => pw.Text(
                      '${10 - index}',
                      style: pw.TextStyle(fontSize: 8, color: muted),
                    ),
                  ),
                ),
              ),
              pw.SizedBox(width: 8),
              pw.Expanded(
                child: pw.CustomPaint(
                  size: const PdfPoint(728, 320),
                  painter: _CurvePainter(points: points, aqua: aqua).paint,
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 10),
        pw.Row(
          children: [
            pw.SizedBox(width: 40),
            pw.Expanded(
              child: pw.Row(
                children: List.generate(13, (index) {
                  final hour = (config.cycle.startHour + index * 2) % 24;
                  return pw.Expanded(
                    child: pw.Text(
                      '${hour.toString().padLeft(2, '0')}:00',
                      textAlign: index == 0
                          ? pw.TextAlign.left
                          : index == 12
                          ? pw.TextAlign.right
                          : pw.TextAlign.center,
                      style: pw.TextStyle(fontSize: 8, color: muted),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 16),
        pw.Text(
          points.isEmpty
              ? l10n.pdfNoPointsLogged
              : l10n.pdfHourlyPointsLogged(points.length),
          style: pw.TextStyle(fontSize: 10, color: muted),
        ),
        if (analyses.isNotEmpty) ...[
          pw.SizedBox(height: 18),
          pw.Text(
            l10n.pdfDeferredEvaluations,
            style: pw.TextStyle(
              fontSize: 13,
              fontWeight: pw.FontWeight.bold,
              color: teal,
            ),
          ),
          pw.SizedBox(height: 8),
          ...analyses.map(
            (analysis) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey400),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    '${_hourLabel(config, analysis.hour)} - ${analysis.tension}/10',
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      color: teal,
                      fontSize: 10,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    '${l10n.stepSituationTitle}: ${analysis.situation}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    '${l10n.stepThoughtsTitle}: ${analysis.thoughts}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    '${l10n.stepFeelingsTitle}: ${analysis.feelings}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    '${l10n.stepBehaviorTitle}: ${analysis.behavior}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    '${l10n.stepConsequencesTitle}: ${analysis.consequences}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  static String _hourLabel(LogbookConfig config, int slot) =>
      '${((config.cycle.startHour + slot) % 24).toString().padLeft(2, '0')}:00';

  static String _dailyValue(
    DailyProtocolLog? log,
    int? Function(DailyProtocolLog) read,
  ) {
    if (log == null) return '-';
    final val = read(log);
    return val == null ? '-' : '$val';
  }

  static pw.Widget _reportHeader(
    String title,
    String subtitle,
    LogbookConfig config,
    PdfColor teal,
    PdfColor muted,
    AppLocalizations l10n,
  ) => pw.Container(
    padding: const pw.EdgeInsets.only(bottom: 12),
    decoration: pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: teal, width: 2)),
    ),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
                color: teal,
              ),
            ),
            pw.SizedBox(height: 3),
            pw.Text(subtitle, style: pw.TextStyle(color: muted, fontSize: 10)),
          ],
        ),
        pw.Text(
          '${l10n.pdfDayCycle}\n${config.cycle.startLabel} - ${config.cycle.endLabel}',
          textAlign: pw.TextAlign.right,
          style: pw.TextStyle(color: muted, fontSize: 9),
        ),
      ],
    ),
  );

  static pw.TableRow _row(
    List<String> values, {
    bool header = false,
    PdfColor? teal,
  }) => pw.TableRow(
    children: values
        .map(
          (value) => pw.Padding(
            padding: const pw.EdgeInsets.all(5),
            child: pw.Text(
              value,
              style: pw.TextStyle(
                fontSize: header ? 8 : 7.5,
                fontWeight: header ? pw.FontWeight.bold : pw.FontWeight.normal,
                color: header ? teal : PdfColors.black,
              ),
            ),
          ),
        )
        .toList(),
  );
}

class _CurvePainter {
  const _CurvePainter({required this.points, required this.aqua});

  final List<TensionPoint> points;
  final PdfColor aqua;

  void paint(PdfGraphics canvas, PdfPoint size) {
    final width = size.x;
    final height = size.y;
    final grid = PdfColor.fromHex('#D8E3E1');
    final threshold = grid;
    for (var index = 1; index <= 10; index++) {
      final y = height - height * (index - 1) / 9;
      canvas.setStrokeColor(grid);
      canvas.setLineWidth(index == 1 ? 1 : .35);
      canvas.drawLine(0, y, width, y);
      canvas.strokePath();
    }
    final thresholdY = height * (7 - 1) / 9;
    canvas.setStrokeColor(threshold);
    canvas.setLineWidth(2);
    canvas.drawLine(0, thresholdY, width, thresholdY);
    canvas.strokePath();
    for (var hour = 0; hour <= 24; hour++) {
      final x = width * hour / 24;
      canvas.setStrokeColor(grid);
      canvas.setLineWidth(.3);
      canvas.drawLine(x, 0, x, height);
      canvas.strokePath();
    }
    if (points.isEmpty) return;
    final ordered = [...points]..sort((a, b) => a.hour.compareTo(b.hour));
    canvas.setStrokeColor(aqua);
    canvas.setLineWidth(2.5);
    for (var index = 0; index < ordered.length - 1; index++) {
      final first = ordered[index];
      final second = ordered[index + 1];
      canvas.drawLine(
        first.hour / 24 * width,
        (first.tension - 1) / 9 * height,
        second.hour / 24 * width,
        (second.tension - 1) / 9 * height,
      );
      canvas.strokePath();
    }
    canvas.setFillColor(aqua);
    for (final point in ordered) {
      canvas.drawEllipse(
        point.hour / 24 * width - 3,
        (point.tension - 1) / 9 * height - 3,
        6,
        6,
      );
      canvas.fillPath();
    }
  }
}
