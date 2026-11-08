import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/models/logbook_config.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/tension_point.dart';

class LogbookPdfReport {
  const LogbookPdfReport._();

  static Future<File> exportWeeklyReport({
    required LogbookConfig config,
    required Map<int, List<TensionPoint>> pointsByWeekday,
    required Map<int, List<CrisisAnalysis>> analysesByWeekday,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
  }) async {
    final document = pw.Document(title: 'Logbook weekly report');
    final teal = PdfColor.fromHex('#0B3037');
    final aqua = PdfColor.fromHex('#2A9D8F');
    final muted = PdfColor.fromHex('#607D7D');
    final today = DateTime.now();
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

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
            dayName: weekdays[index],
            teal: teal,
            aqua: aqua,
            muted: muted,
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
          'DBT Wochenprotokoll',
          'Woche vom ${monday.day}.${monday.month}.${monday.year}',
          config,
          teal,
          muted,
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
            _row(['Metric', ...headers], header: true, teal: teal),
            _row([
              'Angenehme Ereignisse',
              ...List.generate(
                7,
                (index) =>
                    dailyLogsByWeekday[index + 1]?.pleasantEvents.join(', ') ??
                    '-',
              ),
            ]),
            _row([
              'Unangenehme Ereignisse',
              ...List.generate(
                7,
                (index) =>
                    dailyLogsByWeekday[index + 1]?.difficultEvents.join(', ') ??
                    '-',
              ),
            ]),
            _row(['Selbstwirksamer Moment', ...List.filled(7, '')]),
            _row([
              'Not / Elend (0 - 5)',
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.distress,
                ),
              ),
            ]),
            _row([
              'Selbstmitgefühl (0 - 5)',
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.selfCompassion,
                ),
              ),
            ]),
            _row([
              'Suizidgedanken (0 - 6)',
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.suicidalIdeation,
                ),
              ),
            ]),
            _row([
              'Dissoziative Symptome (0 - 5)',
              ...List.generate(
                7,
                (index) => _dailyValue(
                  dailyLogsByWeekday[index + 1],
                  (log) => log.dissociation,
                ),
              ),
            ]),
            _row(['Neue Wege: dran gedacht?', ...List.filled(7, '-')]),
            _row(['Neue Wege: ausprobiert? (0 - 5)', ...List.filled(7, '-')]),
            _row(['Skills angewendet? (0 - 5)', ...List.filled(7, '-')]),
            _row(['Angenehme Aktivitäten (0 - 5)', ...List.filled(7, '-')]),
            _row(['Problemverhalten: Drang (0 - 5)', ...List.filled(7, '-')]),
            _row(['Problemverhalten: Handlung', ...List.filled(7, '-')]),
            _row(['Ausreichend getrunken?', ...List.filled(7, '-')]),
          ],
        ),
        pw.SizedBox(height: 18),
        pw.Row(
          children: [
            pw.Expanded(
              child: pw.Text(
                'Angenehmstes Ereignis der Woche: ________________________________',
                style: pw.TextStyle(fontSize: 10, color: muted),
              ),
            ),
            pw.Expanded(
              child: pw.Text(
                'Unangenehmstes Ereignis der Woche: ________________________________',
                style: pw.TextStyle(fontSize: 10, color: muted),
              ),
            ),
          ],
        ),
        pw.Spacer(),
        pw.Text(
          'Generated locally by Logbook. No data was uploaded.',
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
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _reportHeader(
          'Spannungskurve',
          '$dayName, ${date.day}.${date.month}.${date.year}',
          config,
          teal,
          muted,
        ),
        pw.SizedBox(height: 20),
        pw.Text(
          'Tension 1 - 10',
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
              ? 'No tension points logged.'
              : '${points.length} hourly point${points.length == 1 ? '' : 's'} logged. Points at 7 or higher are flagged for deferred analysis.',
          style: pw.TextStyle(fontSize: 10, color: muted),
        ),
        if (analyses.isNotEmpty) ...[
          pw.SizedBox(height: 18),
          pw.Text(
            'Deferred crisis evaluations',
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
                    'Situation: ${analysis.situation}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    'Thoughts: ${analysis.thoughts}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    'Feelings: ${analysis.feelings}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    'Behavior: ${analysis.behavior}',
                    style: const pw.TextStyle(fontSize: 8),
                  ),
                  pw.Text(
                    'Consequences: ${analysis.consequences}',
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
    int Function(DailyProtocolLog) read,
  ) => log == null ? '-' : '${read(log)}';

  static pw.Widget _reportHeader(
    String title,
    String subtitle,
    LogbookConfig config,
    PdfColor teal,
    PdfColor muted,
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
          'Day cycle\n${config.cycle.startLabel} - ${config.cycle.endLabel}',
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
