import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/dissociation_entry.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_extras.dart';

/// Generates the multi-page A4 landscape DBT weekly protocol and daily
/// tension-curve PDF report.
class LogbookPdfReport {
  const LogbookPdfReport._();

  static String _markerForGoalStatus(Object? raw) =>
      switch (GoalStatus.fromValue(raw)) {
        GoalStatus.achieved => _checkMarker,
        GoalStatus.partial => _partialMarker,
        GoalStatus.notAchieved => _crossMarker,
        null => '',
      };

  static const _checkMarker = '__CHECK__';
  static const _partialMarker = '__PARTIAL__';
  static const _crossMarker = '__CROSS__';

  static Future<File> exportWeeklyReport({
    required LogbookConfig config,
    required Map<int, List<TensionPoint>> pointsByWeekday,
    required Map<int, List<CrisisAnalysis>> analysesByWeekday,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
    List<DissociationEntry> dissociationEntries = const [],
    DateTime? weekMonday,
    AppLocalizations? l10n,
  }) async {
    final bytes = await buildWeeklyReportBytes(
      config: config,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: analysesByWeekday,
      dailyLogsByWeekday: dailyLogsByWeekday,
      dissociationEntries: dissociationEntries,
      weekMonday: weekMonday,
      l10n: l10n,
    );
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/logbook-weekly-report.pdf');
    await file.writeAsBytes(bytes);
    return file;
  }

  static pw.ThemeData? _cachedPdfTheme;

  static Future<pw.ThemeData?> _loadUnicodeTheme() async {
    if (_cachedPdfTheme != null) return _cachedPdfTheme;
    try {
      final base = pw.Font.ttf(
        await rootBundle.load('assets/fonts/LiberationSans-Regular.ttf'),
      );
      final bold = pw.Font.ttf(
        await rootBundle.load('assets/fonts/LiberationSans-Bold.ttf'),
      );
      final italic = pw.Font.ttf(
        await rootBundle.load('assets/fonts/LiberationSans-Italic.ttf'),
      );
      _cachedPdfTheme = pw.ThemeData.withFont(
        base: base,
        bold: bold,
        italic: italic,
        boldItalic: bold,
      );
      return _cachedPdfTheme;
    } catch (_) {
      return null;
    }
  }

  static Future<Uint8List> buildWeeklyReportBytes({
    required LogbookConfig config,
    required Map<int, List<TensionPoint>> pointsByWeekday,
    required Map<int, List<CrisisAnalysis>> analysesByWeekday,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
    List<DissociationEntry> dissociationEntries = const [],
    DateTime? weekMonday,
    AppLocalizations? l10n,
  }) async {
    final reportL10n = l10n ??
        lookupAppLocalizations(
          config.languageCode == 'de' ? const Locale('de') : const Locale('en'),
        );
    final pdfTheme = await _loadUnicodeTheme();
    final document = pw.Document(
      title: reportL10n.pdfWeeklyProtocolTitle,
      theme: pdfTheme,
    );
    final teal = PdfColor.fromHex('#0B3037');
    final aqua = PdfColor.fromHex('#2A9D8F');
    final muted = PdfColor.fromHex('#607D7D');
    final headerBg = PdfColor.fromHex('#E8EFEF');
    final today = currentCycleDate(config.cycle.startHour);
    final monday =
        weekMonday ??
        weekStartFor(today, weekStartDay: config.weekStartDay);
    final weekdays = reportL10n.matrixWeekdaysFor(weekStartDay: monday.weekday);

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(22),
        build: (context) => _weeklyMatrixContent(
          config: config,
          monday: monday,
          weekdays: weekdays,
          dailyLogsByWeekday: dailyLogsByWeekday,
          teal: teal,
          muted: muted,
          headerBg: headerBg,
          l10n: reportL10n,
        ),
      ),
    );

    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(22),
        build: (context) => _goalsAndNotesPage(
          config: config,
          monday: monday,
          weekdays: weekdays,
          dailyLogsByWeekday: dailyLogsByWeekday,
          teal: teal,
          muted: muted,
          headerBg: headerBg,
          l10n: reportL10n,
        ),
      ),
    );

    final activeDissociation = config.showDissociationDiary
        ? dissociationEntries.where((e) => e.active).toList()
        : const <DissociationEntry>[];

    for (var index = 0; index < 7; index++) {
      final date = monday.add(Duration(days: index));
      final dayKey = dayKeyFromDate(date);
      final dayPoints = pointsByWeekday[index + 1] ?? const [];
      final highTensionHours = {
        for (final p in dayPoints)
          if (p.tension >= 7) p.hour,
      };
      final filteredAnalyses = (analysesByWeekday[index + 1] ?? const [])
          .where((a) => highTensionHours.contains(a.hour))
          .toList();
      final linkedHours = {
        for (final e in activeDissociation)
          if (e.dayKey == dayKey &&
              e.linkedHighTension &&
              highTensionHours.contains(e.hour))
            e.hour,
      };
      document.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: const pw.EdgeInsets.all(24),
          build: (context) => _dailyCurvePage(
            config: config,
            date: date,
            points: dayPoints,
            analyses: filteredAnalyses,
            linkedDissociationHours: linkedHours,
            dayName: reportL10n.formatWeekday(date.weekday),
            teal: teal,
            aqua: aqua,
            muted: muted,
            headerBg: headerBg,
            l10n: reportL10n,
          ),
        ),
      );
    }

    if (activeDissociation.isNotEmpty) {
      final sortedDissociation = [...activeDissociation]
        ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));
      document.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4.landscape,
          margin: const pw.EdgeInsets.all(22),
          build: (context) => _dissociationDiaryPages(
            config: config,
            monday: monday,
            entries: sortedDissociation,
            teal: teal,
            muted: muted,
            headerBg: headerBg,
            l10n: reportL10n,
          ),
        ),
      );
    }

    return document.save();
  }

  static bool _isItemActive(LogbookConfig config, String id) {
    final item = config.layoutItems.where((e) => e.id == id).firstOrNull;
    return item == null || (!item.archived && item.enabled);
  }

  static List<LogItemConfig> _activeCustomItemsForSection(
    LogbookConfig config,
    String section, {
    required bool textOnly,
  }) {
    return config.layoutItems
        .where(
          (e) =>
              !e.archived &&
              e.enabled &&
              e.section == section &&
              (textOnly
                  ? e.type == LogItemType.text
                  : e.type != LogItemType.text) &&
              !LogItemConfig.defaultLayout().any((def) => def.id == e.id),
        )
        .toList();
  }

  static String _formatCustomItemValue(
    LogItemConfig item,
    DailyProtocolLog? log,
    AppLocalizations l10n,
  ) {
    if (log == null) return '';
    final val = log.customValues[item.id];
    if (val == null) return '';
    switch (item.type) {
      case LogItemType.scale:
        return '$val';
      case LogItemType.toggle:
        return _markerForGoalStatus(val);
      case LogItemType.number:
        return item.formatNumberValue(val);
      case LogItemType.text:
        return val.toString();
      case LogItemType.entityGroup:
        return '';
    }
  }

  static List<pw.Widget> _weeklyMatrixContent({
    required LogbookConfig config,
    required DateTime monday,
    required List<String> weekdays,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
    required PdfColor teal,
    required PdfColor muted,
    required PdfColor headerBg,
    required AppLocalizations l10n,
  }) {
    final fullHeaders = List.generate(7, (index) {
      final d = monday.add(Duration(days: index));
      return '${l10n.formatWeekday(d.weekday)} ${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}';
    });

    final table1Rows = <pw.TableRow>[
      _table1Row(
        ['', ...fullHeaders],
        header: true,
        teal: teal,
        headerBg: headerBg,
      ),
    ];

    for (final section in const [
      'whatHappened',
      'symptoms',
      'newWays',
      'problemBehavior',
      'dailyProtocol',
    ]) {
      for (final item in config.layoutItems.where(
        (e) =>
            e.section == section &&
            !e.archived &&
            e.enabled &&
            e.type == LogItemType.text,
      )) {
        switch (item.id) {
          case 'pleasant_events':
            table1Rows.add(
              _table1Row([
                l10n.pleasantEventsLabel,
                ...List.generate(
                  7,
                  (i) => dailyLogsByWeekday[i + 1]?.pleasantEvents ?? '',
                ),
              ]),
            );
          case 'difficult_events':
            table1Rows.add(
              _table1Row([
                l10n.difficultEventsLabel,
                ...List.generate(
                  7,
                  (i) => dailyLogsByWeekday[i + 1]?.difficultEvents ?? '',
                ),
              ]),
            );
          case 'self_efficacy':
            table1Rows.add(
              _table1Row([
                l10n.selfEfficacyLabel,
                ...List.generate(
                  7,
                  (i) => dailyLogsByWeekday[i + 1]?.selfEfficacyMoment ?? '',
                ),
              ]),
            );
          default:
            table1Rows.add(
              _table1Row([
                item.localizedTitle(l10n),
                ...List.generate(
                  7,
                  (i) => _formatCustomItemValue(
                    item,
                    dailyLogsByWeekday[i + 1],
                    l10n,
                  ),
                ),
              ]),
            );
        }
      }
    }

    final table2Widths = <int, pw.TableColumnWidth>{
      0: const pw.FlexColumnWidth(2.6),
      1: const pw.FlexColumnWidth(3.6),
      for (var i = 2; i <= 8; i++) i: const pw.FlexColumnWidth(0.55),
    };
    final table2UnifiedWidths = <int, pw.TableColumnWidth>{
      0: const pw.FlexColumnWidth(6.2),
      for (var i = 1; i <= 7; i++) i: const pw.FlexColumnWidth(0.55),
    };

    final defaultIds = LogItemConfig.defaultLayout().map((d) => d.id).toSet();

    final symptomRows = <pw.TableRow>[];
    for (final item in config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'symptoms',
    )) {
      switch (item.id) {
        case 'distress':
          symptomRows.add(
            _table2UnifiedRow(
              '${l10n.distressLabel} (${l10n.distressScale})',
              List.generate(
                7,
                (i) => _dailyValue(dailyLogsByWeekday[i + 1], (l) => l.distress),
              ),
            ),
          );
        case 'self_compassion':
          symptomRows.add(
            _table2UnifiedRow(
              '${l10n.selfCompassionLabel} (${l10n.distressScale})',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.selfCompassion,
                ),
              ),
            ),
          );
        case 'suicidal_ideation':
          final suicidalMaxLabel = l10n.yes.toLowerCase() == 'ja'
              ? '6 = aktive Handlung'
              : '6 = concrete action';
          symptomRows.add(
            _table2UnifiedRow(
              '${l10n.suicidalIdeationLabel} (${l10n.suicidalIdeationLevel(0)} - $suicidalMaxLabel)\u00B9',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.suicidalIdeation,
                ),
              ),
            ),
          );
        case 'dissociation':
          symptomRows.add(
            _table2UnifiedRow(
              '${l10n.dissociationLabel} (${l10n.dissociationScale})',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.dissociation,
                ),
              ),
            ),
          );
        case 'sleep_quality':
          symptomRows.add(
            _table2UnifiedRow(
              '${l10n.sleepQualityLabel} (${l10n.sleepQualityScale})',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.sleepQuality,
                ),
              ),
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            symptomRows.add(
              _table2UnifiedRow(
                item.localizedTitle(l10n),
                List.generate(
                  7,
                  (i) => _formatCustomItemValue(
                    item,
                    dailyLogsByWeekday[i + 1],
                    l10n,
                  ),
                ),
              ),
            );
          }
      }
    }

    final newWaysBlocks = <({bool grouped, List<pw.TableRow> rows})>[];
    final pendingNewWaysGrouped = <pw.TableRow>[];
    final pendingNewWaysUnified = <pw.TableRow>[];
    void flushNewWaysGrouped() {
      if (pendingNewWaysGrouped.isNotEmpty) {
        newWaysBlocks.add((
          grouped: true,
          rows: List<pw.TableRow>.from(pendingNewWaysGrouped),
        ));
        pendingNewWaysGrouped.clear();
      }
    }

    void flushNewWaysUnified() {
      if (pendingNewWaysUnified.isNotEmpty) {
        newWaysBlocks.add((
          grouped: false,
          rows: List<pw.TableRow>.from(pendingNewWaysUnified),
        ));
        pendingNewWaysUnified.clear();
      }
    }

    for (final item in config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'newWays',
    )) {
      switch (item.id) {
        case 'new_ways_group':
          flushNewWaysUnified();
          final newWaysPrefix = _stripNumberPrefix(l10n.newWaysHeader);
          for (final skill in config.skills) {
            pendingNewWaysGrouped.addAll([
              _table2Row(
                '$newWaysPrefix: $skill',
                l10n.thoughtOfIt,
                List.generate(7, (i) {
                  final log = dailyLogsByWeekday[i + 1];
                  if (log == null) return '';
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['thought'] == null) return '';
                  return _markerForGoalStatus(data['thought']);
                }),
              ),
              _table2Row(
                '',
                '${l10n.triedIt} (${l10n.triedItScale})',
                List.generate(7, (i) {
                  final log = dailyLogsByWeekday[i + 1];
                  if (log == null) return '';
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['tried'] == null) return '';
                  return '${data['tried']}';
                }),
              ),
            ]);
          }
        case 'skills_applied':
          flushNewWaysGrouped();
          pendingNewWaysUnified.add(
            _table2UnifiedRow(
              '${l10n.skillsAppliedLabel} (${l10n.triedItScale})',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.skillsApplied,
                ),
              ),
            ),
          );
        case 'therapy_trust':
          flushNewWaysGrouped();
          pendingNewWaysUnified.add(
            _table2UnifiedRow(
              '${l10n.therapyTrustLabel} (${l10n.therapyTrustScale})',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.therapyTrust,
                ),
              ),
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            flushNewWaysGrouped();
            pendingNewWaysUnified.add(
              _table2UnifiedRow(
                item.localizedTitle(l10n),
                List.generate(
                  7,
                  (i) => _formatCustomItemValue(
                    item,
                    dailyLogsByWeekday[i + 1],
                    l10n,
                  ),
                ),
              ),
            );
          }
      }
    }
    flushNewWaysGrouped();
    flushNewWaysUnified();

    final problemBlocks = <({bool grouped, List<pw.TableRow> rows})>[];
    final pendingProblemGrouped = <pw.TableRow>[];
    final pendingProblemUnified = <pw.TableRow>[];
    void flushProblemGrouped() {
      if (pendingProblemGrouped.isNotEmpty) {
        problemBlocks.add((
          grouped: true,
          rows: List<pw.TableRow>.from(pendingProblemGrouped),
        ));
        pendingProblemGrouped.clear();
      }
    }

    void flushProblemUnified() {
      if (pendingProblemUnified.isNotEmpty) {
        problemBlocks.add((
          grouped: false,
          rows: List<pw.TableRow>.from(pendingProblemUnified),
        ));
        pendingProblemUnified.clear();
      }
    }

    for (final item in config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'problemBehavior',
    )) {
      if (item.id == 'problem_behaviors_group') {
        flushProblemUnified();
        final problemPrefix = _stripNumberPrefix(l10n.problemBehaviorHeader);
        for (final behavior in config.targetBehaviors) {
          pendingProblemGrouped.addAll([
            _table2Row(
              '$problemPrefix: $behavior',
              '${l10n.urgeLabel} (${l10n.therapyTrustScale})',
              List.generate(7, (i) {
                final log = dailyLogsByWeekday[i + 1];
                if (log == null) return '';
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['urge'] == null) return '';
                return '${data['urge']}';
              }),
            ),
            _table2Row(
              '',
              l10n.actionTakenLabel,
              List.generate(7, (i) {
                final log = dailyLogsByWeekday[i + 1];
                if (log == null) return '';
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['action'] == null) return '';
                return _markerForGoalStatus(data['action']);
              }),
              interpretation: 'negative',
            ),
          ]);
        }
      } else if (item.type != LogItemType.text &&
          !defaultIds.contains(item.id)) {
        flushProblemGrouped();
        pendingProblemUnified.add(
          _table2UnifiedRow(
            item.localizedTitle(l10n),
            List.generate(
              7,
              (i) => _formatCustomItemValue(
                item,
                dailyLogsByWeekday[i + 1],
                l10n,
              ),
            ),
            interpretation: item.interpretation,
          ),
        );
      }
    }
    flushProblemGrouped();
    flushProblemUnified();

    final dailyRows = <pw.TableRow>[];
    for (final custom in _activeCustomItemsForSection(
      config,
      'whatHappened',
      textOnly: false,
    )) {
      dailyRows.add(
        _table2UnifiedRow(
          custom.localizedTitle(l10n),
          List.generate(
            7,
            (i) => _formatCustomItemValue(
              custom,
              dailyLogsByWeekday[i + 1],
              l10n,
            ),
          ),
        ),
      );
    }
    for (final item in config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'dailyProtocol',
    )) {
      switch (item.id) {
        case 'pleasant_activities':
          dailyRows.add(
            _table2UnifiedRow(
              '${l10n.pleasantActivitiesLabel} (${l10n.pleasantActivitiesScale})',
              List.generate(
                7,
                (i) => _dailyValue(
                  dailyLogsByWeekday[i + 1],
                  (l) => l.pleasantActivities,
                ),
              ),
            ),
          );
        case 'exercise':
          dailyRows.add(
            _table2UnifiedRow(
              '${l10n.exerciseLabel} (${l10n.exerciseScale})',
              List.generate(
                7,
                (i) =>
                    _dailyValue(dailyLogsByWeekday[i + 1], (l) => l.exercise),
              ),
            ),
          );
        case 'therapy_tasks':
          dailyRows.add(
            _table2UnifiedRow(
              l10n.therapyTasksLabel,
              List.generate(7, (i) {
                final log = dailyLogsByWeekday[i + 1];
                return _markerForGoalStatus(log?.effectiveTherapyTasksStatus);
              }),
            ),
          );
        case 'fluid_intake':
          dailyRows.add(
            _table2UnifiedRow(
              l10n.fluidIntakeLabel,
              List.generate(7, (i) {
                final log = dailyLogsByWeekday[i + 1];
                return log == null ||
                        (log.fluidIntakeMl <= 0 &&
                            log.customValues['_fluid_set'] != true)
                    ? ''
                    : '${log.fluidIntakeMl} ml';
              }),
            ),
          );
        case 'menstruation':
          dailyRows.add(
            _table2UnifiedRow(
              l10n.menstruationLabel,
              List.generate(7, (i) {
                final log = dailyLogsByWeekday[i + 1];
                if (log == null || log.menstruation == null) return '';
                return log.menstruation! ? _checkMarker : _crossMarker;
              }),
              interpretation: 'neutral',
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            dailyRows.add(
              _table2UnifiedRow(
                item.localizedTitle(l10n),
                List.generate(
                  7,
                  (i) => _formatCustomItemValue(
                    item,
                    dailyLogsByWeekday[i + 1],
                    l10n,
                  ),
                ),
                interpretation: item.interpretation,
              ),
            );
          }
      }
    }

    final tableBorder = pw.TableBorder.all(color: PdfColors.grey500, width: 0.6);
    final trimmedName = config.userName.trim();
    final weekLabel = l10n.pdfWeekOf(monday.day, monday.month, monday.year % 100);
    final weekSubtitle =
        trimmedName.isNotEmpty ? '$trimmedName \u00B7 $weekLabel' : weekLabel;

    final sundayLog = dailyLogsByWeekday[7];
    String weeklyHighlightValue(LogItemConfig item) {
      final storedDayKey =
          (sundayLog?.customValues['_weekly_day_${item.id}'] as num?)?.toInt();
      if (storedDayKey != null) {
        for (var d = 0; d < 7; d++) {
          final dayLog = dailyLogsByWeekday[d + 1];
          if (dayLog != null && dayLog.dayKey == storedDayKey) {
            final resolved = switch (item.id) {
              'pleasant_events' => dayLog.pleasantEvents.trim(),
              'difficult_events' => dayLog.difficultEvents.trim(),
              'self_efficacy' => dayLog.selfEfficacyMoment.trim(),
              _ => (dayLog.customValues[item.id] as String? ?? '').trim(),
            };
            if (resolved.isNotEmpty) {
              return '(${weekdays[d]}) $resolved';
            }
            break;
          }
        }
      }
      return switch (item.id) {
        'pleasant_events' => sundayLog?.mostPleasantWeekly ?? '',
        'difficult_events' => sundayLog?.mostUnpleasantWeekly ?? '',
        _ => (sundayLog?.customValues['_weekly_${item.id}'] as String?) ?? '',
      };
    }

    final weeklyHighlightCells = <String>[
      for (final item in config.layoutItems.where(
        (i) =>
            !i.archived &&
            i.enabled &&
            i.section == 'whatHappened' &&
            i.type == LogItemType.text,
      ))
        switch (item.id) {
          'pleasant_events' =>
            '${l10n.pdfMostPleasantWeek} ${weeklyHighlightValue(item)}',
          'difficult_events' =>
            '${l10n.pdfMostUnpleasantWeek} ${weeklyHighlightValue(item)}',
          'self_efficacy' =>
            '${l10n.pdfMostSelfEfficaciousWeek} ${weeklyHighlightValue(item)}',
          _ =>
            '${item.weeklyTitle.trim().isNotEmpty ? '${item.weeklyTitle.trim()}:' : l10n.pdfWeeklyHighlightFor(item.localizedTitle(l10n))} ${weeklyHighlightValue(item)}',
        },
    ];

    final weeklyHighlightTables = <pw.Widget>[];
    for (var start = 0; start < weeklyHighlightCells.length; start += 2) {
      final end = start + 2 > weeklyHighlightCells.length
          ? weeklyHighlightCells.length
          : start + 2;
      final chunk = weeklyHighlightCells.sublist(start, end);
      weeklyHighlightTables.add(
        pw.Table(
          border: const pw.TableBorder(
            left: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
            right: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
            bottom: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
            verticalInside: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
          ),
          columnWidths: {
            for (var i = 0; i < chunk.length; i++)
              i: const pw.FlexColumnWidth(1),
          },
          children: [
            pw.TableRow(
              children: [
                for (final cellText in chunk)
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 4,
                    ),
                    child: pw.Text(
                      _pdfSafe(cellText),
                      style: const pw.TextStyle(fontSize: 7.5),
                    ),
                  ),
              ],
            ),
          ],
        ),
      );
    }

    return [
      _reportHeader(
        l10n.pdfWeeklyProtocolTitle,
        weekSubtitle,
        config,
        teal,
        muted,
        l10n,
      ),
      if (table1Rows.length > 1) ...[
        pw.SizedBox(height: 8),
        // Table 1: Free text events + Sunday highlights
        pw.Table(
          border: tableBorder,
          columnWidths: {
            for (var i = 0; i <= 7; i++) i: const pw.FlexColumnWidth(1),
          },
          children: table1Rows,
        ),
        ...weeklyHighlightTables,
      ],
      pw.SizedBox(height: 8),
      // Table 2 Header
      pw.Table(
        border: tableBorder,
        columnWidths: table2UnifiedWidths,
        children: [
          _table2HeaderRow(weekdays, teal, headerBg),
        ],
      ),
      if (symptomRows.isNotEmpty) ...[
        pw.SizedBox(height: 4),
        pw.Table(
          border: tableBorder,
          columnWidths: table2UnifiedWidths,
          children: symptomRows,
        ),
      ],
      for (final sectionBlocks in [newWaysBlocks, problemBlocks])
        if (sectionBlocks.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          for (var idx = 0; idx < sectionBlocks.length; idx++)
            pw.Table(
              border: idx == 0
                  ? tableBorder
                  : const pw.TableBorder(
                      left: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
                      right: pw.BorderSide(
                        color: PdfColors.grey500,
                        width: 0.6,
                      ),
                      bottom: pw.BorderSide(
                        color: PdfColors.grey500,
                        width: 0.6,
                      ),
                      horizontalInside: pw.BorderSide(
                        color: PdfColors.grey500,
                        width: 0.6,
                      ),
                      verticalInside: pw.BorderSide(
                        color: PdfColors.grey500,
                        width: 0.6,
                      ),
                    ),
              columnWidths: sectionBlocks[idx].grouped
                  ? table2Widths
                  : table2UnifiedWidths,
              children: sectionBlocks[idx].rows,
            ),
        ],
      if (dailyRows.isNotEmpty) ...[
        pw.SizedBox(height: 4),
        pw.Table(
          border: tableBorder,
          columnWidths: table2UnifiedWidths,
          children: dailyRows,
        ),
      ],
      if (_isItemActive(config, 'suicidal_ideation')) ...[
        pw.SizedBox(height: 6),
        pw.Container(width: 240, height: 0.6, color: PdfColors.grey600),
        pw.SizedBox(height: 3),
        pw.Text(
          '\u00B9 ${List.generate(7, (i) => _pdfSafe(l10n.suicidalIdeationLevel(i))).join(', ')}',
          style: pw.TextStyle(color: muted, fontSize: 7.2),
        ),
      ],
    ];
  }

  static pw.Widget _goalsAndNotesPage({
    required LogbookConfig config,
    required DateTime monday,
    required List<String> weekdays,
    required Map<int, DailyProtocolLog> dailyLogsByWeekday,
    required PdfColor teal,
    required PdfColor muted,
    required PdfColor headerBg,
    required AppLocalizations l10n,
  }) {
    final trimmedName = config.userName.trim();
    final weekLabel = l10n.pdfWeekOf(monday.day, monday.month, monday.year % 100);
    final weekSubtitle =
        trimmedName.isNotEmpty ? '$trimmedName \u00B7 $weekLabel' : weekLabel;
    final tableBorder = pw.TableBorder.all(color: PdfColors.grey500, width: 0.6);

    final storedWeekly = dailyLogsByWeekday[7]?.weeklyGoals ?? const [];
    final weeklySlots = List.generate(
      3,
      (i) => i < storedWeekly.length ? storedWeekly[i] : const WeeklyGoal(),
    );

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _reportHeader(
          l10n.pdfGoalsAndNotesTitle,
          weekSubtitle,
          config,
          teal,
          muted,
          l10n,
        ),
        pw.SizedBox(height: 10),
        pw.Text(
          _pdfSafe(l10n.weeklyGoalHeader),
          style: pw.TextStyle(
            fontSize: 10.5,
            fontWeight: pw.FontWeight.bold,
            color: teal,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Table(
          border: tableBorder,
          columnWidths: const {
            0: pw.FixedColumnWidth(26),
            1: pw.FlexColumnWidth(1),
            2: pw.FixedColumnWidth(46),
          },
          children: [
            _goalsTableHeaderRow(
              '#',
              l10n.pdfGoalColumnLabel,
              l10n.pdfStatusColumnLabel,
              teal,
              headerBg,
            ),
            for (var i = 0; i < 3; i++)
              _goalsTableRow(
                '${i + 1}',
                weeklySlots[i].text.trim(),
                weeklySlots[i].status,
              ),
          ],
        ),
        pw.SizedBox(height: 10),
        pw.Text(
          _pdfSafe(l10n.dailyGoalHeader),
          style: pw.TextStyle(
            fontSize: 10.5,
            fontWeight: pw.FontWeight.bold,
            color: teal,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Table(
          border: tableBorder,
          columnWidths: const {
            0: pw.FixedColumnWidth(68),
            1: pw.FlexColumnWidth(1),
            2: pw.FixedColumnWidth(46),
          },
          children: [
            _goalsTableHeaderRow(
              '',
              l10n.pdfGoalColumnLabel,
              l10n.pdfStatusColumnLabel,
              teal,
              headerBg,
            ),
            for (var i = 0; i < 7; i++)
              () {
                final d = monday.add(Duration(days: i));
                final dateStr =
                    '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.';
                final log = dailyLogsByWeekday[i + 1];
                return _goalsTableRow(
                  '${weekdays[i]} $dateStr',
                  log?.dailyGoal.trim() ?? '',
                  log?.effectiveDailyGoalStatus,
                );
              }(),
          ],
        ),
        pw.SizedBox(height: 12),
        pw.Expanded(
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              pw.Expanded(
                child: _notesBox(
                  l10n.pdfTherapistNotesLabel,
                  teal,
                  headerBg,
                ),
              ),
              pw.SizedBox(width: 12),
              pw.Expanded(
                child: _notesBox(
                  l10n.pdfBezugspflegeNotesLabel,
                  teal,
                  headerBg,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static pw.TableRow _goalsTableHeaderRow(
    String col1,
    String col2,
    String col3,
    PdfColor teal,
    PdfColor headerBg,
  ) => pw.TableRow(
    decoration: pw.BoxDecoration(color: headerBg),
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 3.5),
        child: pw.Text(
          _pdfSafe(col1),
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(
            fontSize: 8.5,
            fontWeight: pw.FontWeight.bold,
            color: teal,
          ),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 3.5),
        child: pw.Text(
          _pdfSafe(col2),
          style: pw.TextStyle(
            fontSize: 8.5,
            fontWeight: pw.FontWeight.bold,
            color: teal,
          ),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3.5),
        child: pw.Text(
          _pdfSafe(col3),
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(
            fontSize: 8.5,
            fontWeight: pw.FontWeight.bold,
            color: teal,
          ),
        ),
      ),
    ],
  );

  static pw.TableRow _goalsTableRow(
    String label,
    String goalText,
    GoalStatus? status,
  ) => pw.TableRow(
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        child: pw.Text(
          _pdfSafe(label),
          style: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        child: pw.Text(
          _pdfSafe(goalText),
          style: const pw.TextStyle(fontSize: 8.5),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: status == null
            ? pw.SizedBox(height: 8)
            : pw.Center(child: _pdfGoalStatusIcon(status)),
      ),
    ],
  );

  static pw.Widget _notesBox(
    String title,
    PdfColor teal,
    PdfColor headerBg,
  ) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey500, width: 0.6),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: pw.BoxDecoration(
              color: headerBg,
              border: const pw.Border(
                bottom: pw.BorderSide(color: PdfColors.grey500, width: 0.6),
              ),
            ),
            child: pw.Text(
              _pdfSafe(title),
              style: pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
                color: teal,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Padding(
              padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  9,
                  (_) => pw.Container(
                    height: 0.4,
                    color: PdfColors.grey300,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _dailyCurvePage({
    required LogbookConfig config,
    required DateTime date,
    required List<TensionPoint> points,
    required List<CrisisAnalysis> analyses,
    Set<int> linkedDissociationHours = const {},
    required String dayName,
    required PdfColor teal,
    required PdfColor aqua,
    required PdfColor muted,
    required PdfColor headerBg,
    required AppLocalizations l10n,
  }) {
    final trimmedName = config.userName.trim();
    final dateLabel =
        '$dayName, ${date.day}.${date.month}.${(date.year % 100).toString().padLeft(2, '0')}';
    final dateSubtitle =
        trimmedName.isNotEmpty ? '$trimmedName \u00B7 $dateLabel' : dateLabel;
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _reportHeader(
          l10n.pdfTensionCurveTitle,
          dateSubtitle,
          config,
          teal,
          muted,
          l10n,
        ),
        pw.SizedBox(height: 10),
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Top 2/3: Tension Curve Plot
              pw.Expanded(
                flex: 2,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          l10n.pdfTensionScaleLabel,
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            color: teal,
                          ),
                        ),
                        pw.Text(
                          points.isEmpty
                              ? l10n.pdfNoPointsLogged
                              : l10n.pdfHourlyPointsLogged(points.length),
                          style: pw.TextStyle(fontSize: 9.5, color: muted),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),
                    pw.Expanded(
                      child: pw.Container(
                        padding: const pw.EdgeInsets.fromLTRB(8, 10, 14, 6),
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(
                            color: PdfColors.grey500,
                            width: 0.8,
                          ),
                        ),
                        child: pw.Column(
                          children: [
                            pw.Expanded(
                              child: pw.Row(
                                crossAxisAlignment:
                                    pw.CrossAxisAlignment.stretch,
                                children: [
                                  pw.SizedBox(
                                    width: 20,
                                    child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.end,
                                      children: List.generate(
                                        10,
                                        (index) => pw.Text(
                                          '${10 - index}',
                                          style: pw.TextStyle(
                                            fontSize: 8.5,
                                            color: muted,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  pw.SizedBox(width: 6),
                                  pw.Expanded(
                                    child: pw.Padding(
                                      padding: const pw.EdgeInsets.symmetric(
                                        vertical: 4,
                                      ),
                                      child: pw.CustomPaint(
                                        size: const PdfPoint(
                                          double.infinity,
                                          double.infinity,
                                        ),
                                        painter: _CurvePainter(
                                          points: points,
                                          aqua: aqua,
                                          dayStartHour: config.cycle.startHour,
                                        ).paint,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            pw.SizedBox(height: 4),
                            // Timestamps directly below the grid inside the box
                            pw.Row(
                              children: [
                                pw.SizedBox(width: 26),
                                pw.Expanded(
                                  child: pw.SizedBox(
                                    height: 11,
                                    child: pw.LayoutBuilder(
                                      builder: (context, constraints) {
                                        final gridWidth =
                                            constraints?.maxWidth ?? 700;
                                        return pw.Stack(
                                          children: List.generate(13, (index) {
                                            final hour =
                                                (config.cycle.startHour +
                                                    index * 2) %
                                                24;
                                            final label =
                                                '${hour.toString().padLeft(2, '0')}:00';
                                            final x = gridWidth * index / 12;
                                            if (index == 0) {
                                              return pw.Positioned(
                                                left: 0,
                                                top: 0,
                                                child: pw.Text(
                                                  label,
                                                  style: pw.TextStyle(
                                                    fontSize: 8.5,
                                                    color: muted,
                                                  ),
                                                ),
                                              );
                                            }
                                            if (index == 12) {
                                              return pw.Positioned(
                                                right: 0,
                                                top: 0,
                                                child: pw.Text(
                                                  label,
                                                  style: pw.TextStyle(
                                                    fontSize: 8.5,
                                                    color: muted,
                                                  ),
                                                ),
                                              );
                                            }
                                            return pw.Positioned(
                                              left: x - 14,
                                              top: 0,
                                              child: pw.SizedBox(
                                                width: 28,
                                                child: pw.Center(
                                                  child: pw.Text(
                                                    label,
                                                    style: pw.TextStyle(
                                                      fontSize: 8.5,
                                                      color: muted,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              // Bottom 1/3: 5 High Tension Analysis Boxes
              pw.Expanded(
                flex: 1,
                child: _analysisBoxes(
                  config: config,
                  analyses: analyses,
                  linkedDissociationHours: linkedDissociationHours,
                  teal: teal,
                  muted: muted,
                  headerBg: headerBg,
                  l10n: l10n,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _analysisBoxes({
    required LogbookConfig config,
    required List<CrisisAnalysis> analyses,
    Set<int> linkedDissociationHours = const {},
    required PdfColor teal,
    required PdfColor muted,
    required PdfColor headerBg,
    required AppLocalizations l10n,
  }) {
    final columns = [
      (l10n.stepSituationTitle, l10n.stepSituationQuestion),
      (l10n.stepThoughtsTitle, l10n.stepThoughtsQuestion),
      (l10n.stepFeelingsTitle, l10n.stepFeelingsQuestion),
      (l10n.stepBehaviorTitle, l10n.stepBehaviorQuestion),
      (l10n.stepConsequencesTitle, l10n.stepConsequencesQuestion),
    ];

    String formatCell(
      CrisisAnalysis analysis,
      String Function(CrisisAnalysis) getter,
    ) {
      final text = _pdfSafe(getter(analysis).trim());
      final timePrefix = _hourLabel(config, analysis.hour);
      return text.isEmpty ? timePrefix : '$timePrefix $text';
    }

    final analysisByHour = {for (final a in analyses) a.hour: a};
    final hours = {...analysisByHour.keys, ...linkedDissociationHours}.toList()
      ..sort();

    final borderSide = pw.BorderSide(color: PdfColors.grey500, width: 0.8);
    final rowDivider = pw.BorderSide(color: PdfColors.grey400, width: 0.6);

    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey500, width: 0.8),
      ),
      child: pw.Column(
        children: [
          // Header row
          pw.Container(
            decoration: pw.BoxDecoration(
              color: headerBg,
              border: pw.Border(bottom: borderSide),
            ),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: List.generate(5, (i) {
                return pw.Expanded(
                  child: pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 4,
                    ),
                    decoration: i < 4
                        ? pw.BoxDecoration(border: pw.Border(right: borderSide))
                        : null,
                    child: pw.Column(
                      children: [
                        pw.Text(
                          _pdfSafe(columns[i].$1),
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(
                            fontSize: 9.5,
                            fontWeight: pw.FontWeight.bold,
                            color: teal,
                          ),
                        ),
                        pw.SizedBox(height: 1),
                        pw.Text(
                          _pdfSafe(columns[i].$2),
                          textAlign: pw.TextAlign.center,
                          style: pw.TextStyle(fontSize: 7.2, color: muted),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          // Body boxes filling remaining 1/3 height, with dividing lines between analyses
          pw.Expanded(
            child: hours.isEmpty
                ? pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                    children: List.generate(5, (i) {
                      return pw.Expanded(
                        child: pw.Container(
                          padding: const pw.EdgeInsets.all(5),
                          decoration: i < 4
                              ? pw.BoxDecoration(
                                  border: pw.Border(right: borderSide),
                                )
                              : null,
                        ),
                      );
                    }),
                  )
                : pw.Column(
                    children: List.generate(hours.length, (idx) {
                      final hour = hours[idx];
                      final isLinked = linkedDissociationHours.contains(hour);
                      final timePrefix = _hourLabel(config, hour);
                      final analysis = analysisByHour[hour];
                      final cellTexts = isLinked
                          ? List<String>.filled(
                              5,
                              _pdfSafe('$timePrefix ${l10n.seeDissociationDiary}'),
                            )
                          : [
                              formatCell(analysis!, (a) => a.situation),
                              formatCell(analysis, (a) => a.thoughts),
                              formatCell(analysis, (a) => a.feelings),
                              formatCell(analysis, (a) => a.behavior),
                              formatCell(analysis, (a) => a.consequences),
                            ];
                      return pw.Expanded(
                        child: pw.Container(
                          decoration: idx < hours.length - 1
                              ? pw.BoxDecoration(
                                  border: pw.Border(bottom: rowDivider),
                                )
                              : null,
                          child: pw.Row(
                            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                            children: List.generate(5, (i) {
                              return pw.Expanded(
                                child: pw.Container(
                                  padding: const pw.EdgeInsets.all(5),
                                  decoration: i < 4
                                      ? pw.BoxDecoration(
                                          border: pw.Border(right: borderSide),
                                        )
                                      : null,
                                  child: pw.Text(
                                    cellTexts[i],
                                    style: isLinked
                                        ? pw.TextStyle(
                                            fontSize: 8.2,
                                            fontStyle: pw.FontStyle.italic,
                                            color: muted,
                                          )
                                        : const pw.TextStyle(fontSize: 8.2),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      );
                    }),
                  ),
          ),
        ],
      ),
    );
  }

  static String _pdfSafe(String text) =>
      text.replaceAll('\u2013', '-').replaceAll('\u2014', '-');

  static String _stripNumberPrefix(String text) =>
      text.replaceFirst(RegExp(r'^\d+\.\s*'), '');

  static String _hourLabel(LogbookConfig config, int slot) =>
      '${((config.cycle.startHour + slot) % 24).toString().padLeft(2, '0')}:00';

  static String _dailyValue(
    DailyProtocolLog? log,
    int? Function(DailyProtocolLog) read,
  ) {
    if (log == null) return '';
    final val = read(log);
    return val == null ? '' : '$val';
  }

  static pw.Widget _reportHeader(
    String title,
    String subtitle,
    LogbookConfig config,
    PdfColor teal,
    PdfColor muted,
    AppLocalizations l10n,
  ) => pw.Container(
    padding: const pw.EdgeInsets.only(bottom: 8),
    decoration: pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: teal, width: 1.5)),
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
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
                color: teal,
              ),
            ),
            pw.SizedBox(height: 2),
            pw.Text(subtitle, style: pw.TextStyle(color: muted, fontSize: 10)),
          ],
        ),
        pw.Text(
          '${l10n.pdfDayCycle}\n${config.cycle.startLabel} - ${config.cycle.endLabel}',
          textAlign: pw.TextAlign.right,
          style: pw.TextStyle(color: muted, fontSize: 9.5),
        ),
      ],
    ),
  );

  static pw.Widget _pdfGoalStatusIcon(
    GoalStatus status, {
    String interpretation = 'positive',
  }) {
    final green = PdfColor.fromHex('#1B7F5C');
    final amber = PdfColor.fromHex('#D97706');
    final red = PdfColor.fromHex('#C0392B');
    final neutral = PdfColor.fromHex('#4A5568');
    final strokeColor = switch (status) {
      GoalStatus.partial => interpretation == 'neutral' ? neutral : amber,
      GoalStatus.achieved => switch (interpretation) {
        'negative' => red,
        'neutral' => neutral,
        _ => green,
      },
      GoalStatus.notAchieved => switch (interpretation) {
        'negative' => green,
        'neutral' => neutral,
        _ => red,
      },
    };
    return pw.CustomPaint(
      size: const PdfPoint(7.5, 7.5),
      painter: (canvas, size) {
        canvas.setLineWidth(1.1);
        canvas.setStrokeColor(strokeColor);
        switch (status) {
          case GoalStatus.achieved:
            canvas.moveTo(1.0, size.y * 0.45);
            canvas.lineTo(size.x * 0.42, 1.2);
            canvas.lineTo(size.x - 1.0, size.y - 1.2);
            canvas.strokePath();
          case GoalStatus.partial:
            canvas.moveTo(0.8, size.y * 0.48);
            canvas.curveTo(
              size.x * 0.28,
              size.y * 0.82,
              size.x * 0.42,
              size.y * 0.50,
              size.x * 0.50,
              size.y * 0.48,
            );
            canvas.curveTo(
              size.x * 0.58,
              size.y * 0.46,
              size.x * 0.72,
              size.y * 0.14,
              size.x - 0.8,
              size.y * 0.52,
            );
            canvas.strokePath();
          case GoalStatus.notAchieved:
            canvas.moveTo(1.5, 1.5);
            canvas.lineTo(size.x - 1.5, size.y - 1.5);
            canvas.moveTo(1.5, size.y - 1.5);
            canvas.lineTo(size.x - 1.5, 1.5);
            canvas.strokePath();
        }
      },
    );
  }

  static pw.TableRow _table1Row(
    List<String> values, {
    bool header = false,
    PdfColor? teal,
    PdfColor? headerBg,
  }) => pw.TableRow(
    decoration: header && headerBg != null
        ? pw.BoxDecoration(color: headerBg)
        : null,
    children: List.generate(values.length, (i) {
      final isLabel = i == 0;
      final raw = values[i];
      final hasCheck = raw.endsWith(_checkMarker);
      final hasPartial = raw.endsWith(_partialMarker);
      final hasCross = raw.endsWith(_crossMarker);
      final GoalStatus? markerStatus = hasCheck
          ? GoalStatus.achieved
          : (hasPartial
              ? GoalStatus.partial
              : (hasCross ? GoalStatus.notAchieved : null));
      final cleanText = hasCheck
          ? raw.substring(0, raw.length - _checkMarker.length).trimRight()
          : (hasPartial
              ? raw.substring(0, raw.length - _partialMarker.length).trimRight()
              : (hasCross
                  ? raw
                      .substring(0, raw.length - _crossMarker.length)
                      .trimRight()
                  : raw));

      return pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        child: markerStatus != null
            ? pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  if (cleanText.isNotEmpty)
                    pw.Expanded(
                      child: pw.Text(
                        _pdfSafe(cleanText),
                        style: const pw.TextStyle(fontSize: 7.5),
                      ),
                    ),
                  if (cleanText.isNotEmpty) pw.SizedBox(width: 3),
                  _pdfGoalStatusIcon(markerStatus),
                ],
              )
            : pw.Text(
                _pdfSafe(cleanText),
                textAlign: header && !isLabel
                    ? pw.TextAlign.center
                    : pw.TextAlign.left,
                style: pw.TextStyle(
                  fontSize: header ? 8 : 7.5,
                  fontWeight: header || isLabel
                      ? pw.FontWeight.bold
                      : pw.FontWeight.normal,
                  color: header ? teal : PdfColors.black,
                ),
              ),
      );
    }),
  );

  static pw.TableRow _table2HeaderRow(
    List<String> weekdays,
    PdfColor teal,
    PdfColor headerBg,
  ) => pw.TableRow(
    decoration: pw.BoxDecoration(color: headerBg),
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        child: pw.Text('', style: const pw.TextStyle(fontSize: 8)),
      ),
      ...weekdays.map(
        (day) => pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 2, vertical: 3),
          child: pw.Text(
            day,
            textAlign: pw.TextAlign.center,
            style: pw.TextStyle(
              fontSize: 8,
              fontWeight: pw.FontWeight.bold,
              color: teal,
            ),
          ),
        ),
      ),
    ],
  );

  static List<pw.Widget> _table2DayCells(
    List<String> dayValues, {
    String interpretation = 'positive',
  }) => dayValues
      .map(
        (val) => pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 2, vertical: 2.5),
          child: val == _checkMarker ||
                  val == _partialMarker ||
                  val == _crossMarker
              ? pw.Center(
                  child: _pdfGoalStatusIcon(
                    val == _checkMarker
                        ? GoalStatus.achieved
                        : (val == _partialMarker
                            ? GoalStatus.partial
                            : GoalStatus.notAchieved),
                    interpretation: interpretation,
                  ),
                )
              : pw.Text(
                  val,
                  textAlign: pw.TextAlign.center,
                  style: const pw.TextStyle(fontSize: 7.5),
                ),
        ),
      )
      .toList();

  static pw.TableRow _table2UnifiedRow(
    String metricLabel,
    List<String> dayValues, {
    String interpretation = 'positive',
  }) => pw.TableRow(
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 2.5),
        child: pw.Text(
          _pdfSafe(metricLabel),
          textAlign: pw.TextAlign.right,
          style: const pw.TextStyle(fontSize: 7.5),
        ),
      ),
      ..._table2DayCells(dayValues, interpretation: interpretation),
    ],
  );

  static pw.TableRow _table2Row(
    String groupTitle,
    String metricLabel,
    List<String> dayValues, {
    String interpretation = 'positive',
  }) => pw.TableRow(
    children: [
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 2.5),
        child: pw.Text(
          _pdfSafe(groupTitle),
          style: pw.TextStyle(fontSize: 7.5, fontWeight: pw.FontWeight.bold),
        ),
      ),
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 2.5),
        child: pw.Text(
          _pdfSafe(metricLabel),
          textAlign: pw.TextAlign.right,
          style: const pw.TextStyle(fontSize: 7.5),
        ),
      ),
      ..._table2DayCells(dayValues, interpretation: interpretation),
    ],
  );

  static List<pw.Widget> _dissociationDiaryPages({
    required LogbookConfig config,
    required DateTime monday,
    required List<DissociationEntry> entries,
    required PdfColor teal,
    required PdfColor muted,
    required PdfColor headerBg,
    required AppLocalizations l10n,
  }) {
    final trimmedName = config.userName.trim();
    final weekLabel = l10n.pdfWeekOf(monday.day, monday.month, monday.year % 100);
    final subtitle =
        trimmedName.isNotEmpty ? '$trimmedName \u00B7 $weekLabel' : weekLabel;
    final border = pw.TableBorder.all(color: PdfColors.grey500, width: 0.6);

    final headers = [
      l10n.pdfColDateTime,
      l10n.pdfColSymptoms,
      l10n.pdfColIntensity,
      l10n.pdfColVulnerability,
      l10n.pdfColTriggers,
      l10n.pdfColEarlyWarnings,
      l10n.pdfColConsequences,
      l10n.pdfColSkillsHelpful,
    ];

    pw.Widget cellText(
      String text, {
      bool bold = false,
      pw.TextAlign align = pw.TextAlign.left,
    }) => pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      child: pw.Text(
        _pdfSafe(text),
        textAlign: align,
        style: pw.TextStyle(
          fontSize: 8,
          fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: bold ? teal : PdfColors.black,
        ),
      ),
    );

    String formatDateTime(DissociationEntry entry) {
      final dt = entry.occurredAt;
      final w = l10n.formatWeekday(dt.weekday);
      final d =
          '${dt.day.toString().padLeft(2, '0')}.${dt.month.toString().padLeft(2, '0')}.${dt.year.toString().padLeft(4, '0')}';
      final h =
          '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
      return '$w,\n$d\n$h';
    }

    return [
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
          pw.Text(
            _pdfSafe(l10n.pdfDissociationTitle),
            style: pw.TextStyle(
              fontSize: 15,
              fontWeight: pw.FontWeight.bold,
              color: teal,
            ),
          ),
          pw.Text(
            _pdfSafe(subtitle),
            style: pw.TextStyle(fontSize: 9.5, color: muted),
          ),
        ],
      ),
      pw.SizedBox(height: 8),
      pw.Table(
        border: border,
        defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
        columnWidths: const {
          0: pw.FlexColumnWidth(1.1),
          1: pw.FlexColumnWidth(1.5),
          2: pw.FlexColumnWidth(0.9),
          3: pw.FlexColumnWidth(1.4),
          4: pw.FlexColumnWidth(1.3),
          5: pw.FlexColumnWidth(1.3),
          6: pw.FlexColumnWidth(1.4),
          7: pw.FlexColumnWidth(1.5),
        },
        children: [
          pw.TableRow(
            repeat: true,
            decoration: pw.BoxDecoration(color: headerBg),
            children: [
              for (final h in headers)
                cellText(h, bold: true, align: pw.TextAlign.center),
            ],
          ),
          for (final entry in entries)
            pw.TableRow(
              children: [
                cellText(formatDateTime(entry), align: pw.TextAlign.center),
                cellText(entry.symptoms.trim()),
                cellText(
                  entry.intensity != null ? '${entry.intensity}' : '',
                  align: pw.TextAlign.center,
                ),
                cellText(entry.vulnerability.trim()),
                cellText(entry.triggers.trim()),
                cellText(entry.earlyWarnings.trim()),
                cellText(entry.consequences.trim()),
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 4,
                  ),
                  child: pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    children: [
                      pw.Expanded(
                        child: pw.Text(
                          _pdfSafe(entry.skillsTried.trim()),
                          style: const pw.TextStyle(fontSize: 8),
                        ),
                      ),
                      if (entry.skillsTried.trim().isNotEmpty &&
                          entry.skillsHelpful != null) ...[
                        pw.SizedBox(width: 4),
                        _pdfGoalStatusIcon(entry.skillsHelpful!),
                      ],
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    ];
  }
}

class _CurvePainter {
  const _CurvePainter({
    required this.points,
    required this.aqua,
    this.dayStartHour = 0,
  });

  final List<TensionPoint> points;
  final PdfColor aqua;
  final int dayStartHour;

  void paint(PdfGraphics canvas, PdfPoint size) {
    final width = size.x;
    final height = size.y;
    final grid = PdfColor.fromHex('#D8E3E1');
    final threshold = grid;
    for (var index = 1; index <= 10; index++) {
      final y = height * (index - 1) / 9;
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
    final ordered = [...points]
      ..sort(
        (a, b) => a
            .cycleMinute(dayStartHour)
            .compareTo(b.cycleMinute(dayStartHour)),
      );
    final highColor = PdfColor.fromHex('#D62828');
    canvas.setLineWidth(2.5);
    for (var index = 0; index < ordered.length - 1; index++) {
      final first = ordered[index];
      final second = ordered[index + 1];
      final x1 = first.cycleHourPosition(dayStartHour) / 24 * width;
      final y1 = (first.tension - 1) / 9 * height;
      final x2 = second.cycleHourPosition(dayStartHour) / 24 * width;
      final y2 = (second.tension - 1) / 9 * height;
      final firstHigh = first.tension >= 7;
      final secondHigh = second.tension >= 7;

      if (firstHigh == secondHigh) {
        canvas.setStrokeColor(firstHigh ? highColor : aqua);
        canvas.drawLine(x1, y1, x2, y2);
        canvas.strokePath();
      } else {
        final t = (7 - first.tension) / (second.tension - first.tension);
        final xm = x1 + t * (x2 - x1);
        final ym = y1 + t * (y2 - y1);
        canvas.setStrokeColor(firstHigh ? highColor : aqua);
        canvas.drawLine(x1, y1, xm, ym);
        canvas.strokePath();
        canvas.setStrokeColor(secondHigh ? highColor : aqua);
        canvas.drawLine(xm, ym, x2, y2);
        canvas.strokePath();
      }
    }
    for (final point in ordered) {
      canvas.setFillColor(point.tension >= 7 ? highColor : aqua);
      canvas.drawEllipse(
        point.cycleHourPosition(dayStartHour) / 24 * width,
        (point.tension - 1) / 9 * height,
        3.5,
        3.5,
      );
      canvas.fillPath();
    }
  }
}
