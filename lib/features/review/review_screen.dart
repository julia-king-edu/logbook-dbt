import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../reports/logbook_pdf_report.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key, required this.config, required this.database});

  final LogbookConfig config;
  final LogbookDatabase database;

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  late Future<Map<int, DailyProtocolLog>> logs = widget.database
      .loadDailyLogs();

  Future<void> exportReview() async {
    final dailyLogs = await widget.database.loadDailyLogs();
    final analyses = await widget.database.loadCrisisAnalyses();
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
    for (final log in dailyLogs.values) {
      final date = DateTime(
        log.dayKey ~/ 10000,
        (log.dayKey % 10000) ~/ 100,
        log.dayKey % 100,
      );
      dailyByWeekday[date.weekday] = log;
    }
    final file = await LogbookPdfReport.exportWeeklyReport(
      config: widget.config,
      pointsByWeekday: const <int, List<TensionPoint>>{},
      analysesByWeekday: analysesByWeekday,
      dailyLogsByWeekday: dailyByWeekday,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Review PDF saved to ${file.path}')));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<int, DailyProtocolLog>>(
      future: logs,
      builder: (context, snapshot) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'REVIEW',
                      style: TextStyle(
                        color: LogbookColors.aqua,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'A week at a glance.',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Export vector PDF',
                onPressed: exportReview,
                icon: const Icon(
                  Icons.picture_as_pdf_outlined,
                  color: LogbookColors.mint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'A therapist-facing view of the same familiar worksheet rhythms.',
            style: TextStyle(color: LogbookColors.muted, height: 1.4),
          ),
          const SizedBox(height: 20),
          _section('Weekly matrix', _matrix(snapshot.data ?? const {})),
          const SizedBox(height: 12),
          _section('Tension patterns', _patternCard()),
          const SizedBox(height: 12),
          _section(
            'Offline export',
            Row(
              children: [
                const Icon(Icons.ios_share_rounded, color: LogbookColors.aqua),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Generate the Wochenprotokoll and seven day curve pages locally.',
                  ),
                ),
                TextButton(
                  onPressed: exportReview,
                  child: const Text('Export'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, Widget child) => Container(
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: ExpansionTile(
      initiallyExpanded: true,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      leading: const Icon(Icons.analytics_outlined, color: LogbookColors.aqua),
      childrenPadding: const EdgeInsets.fromLTRB(17, 0, 17, 17),
      children: [child],
    ),
  );

  Widget _matrix(Map<int, DailyProtocolLog> logs) {
    const days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
    final rows = <(String, int Function(DailyProtocolLog))>[
      ('Distress', (log) => log.distress),
      ('Self-compassion', (log) => log.selfCompassion),
      ('Suicidal ideation', (log) => log.suicidalIdeation),
      ('Dissociation', (log) => log.dissociation),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 18,
        headingRowColor: WidgetStatePropertyAll(LogbookColors.panelLight),
        columns: [
          const DataColumn(label: Text('Metric')),
          ...days.map((day) => DataColumn(label: Text(day))),
        ],
        rows: rows
            .map(
              (row) => DataRow(
                cells: [
                  DataCell(Text(row.$1)),
                  ...List.generate(
                    7,
                    (index) => DataCell(
                      Text(
                        logs[index + 1] == null
                            ? '-'
                            : '${row.$2(logs[index + 1]!)}',
                      ),
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _patternCard() => Column(
    children: [
      Container(
        height: 150,
        decoration: BoxDecoration(
          color: LogbookColors.ink,
          borderRadius: BorderRadius.circular(14),
        ),
        child: CustomPaint(
          painter: _PatternPainter(),
          child: const SizedBox.expand(),
        ),
      ),
      const SizedBox(height: 10),
      const Row(
        children: [
          Icon(Icons.layers_outlined, size: 16, color: LogbookColors.muted),
          SizedBox(width: 8),
          Text(
            'Current week',
            style: TextStyle(color: LogbookColors.muted, fontSize: 12),
          ),
          SizedBox(width: 18),
          Icon(Icons.layers_outlined, size: 16, color: LogbookColors.aqua),
          SizedBox(width: 8),
          Text(
            'Previous week',
            style: TextStyle(color: LogbookColors.muted, fontSize: 12),
          ),
        ],
      ),
    ],
  );
}

class _PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = LogbookColors.panelLight.withValues(alpha: .7)
      ..strokeWidth = 1;
    for (var index = 0; index <= 6; index++)
      canvas.drawLine(
        Offset(size.width * index / 6, 0),
        Offset(size.width * index / 6, size.height),
        grid,
      );
    for (var index = 0; index <= 4; index++)
      canvas.drawLine(
        Offset(0, size.height * index / 4),
        Offset(size.width, size.height * index / 4),
        grid,
      );
    final line = Paint()
      ..color = LogbookColors.aqua
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height * .7)
      ..cubicTo(
        size.width * .15,
        size.height * .25,
        size.width * .25,
        size.height * .75,
        size.width * .4,
        size.height * .5,
      )
      ..cubicTo(
        size.width * .6,
        size.height * .2,
        size.width * .75,
        size.height * .8,
        size.width,
        size.height * .35,
      );
    canvas.drawPath(path, line);
  }

  @override
  bool shouldRepaint(covariant _PatternPainter oldDelegate) => false;
}
