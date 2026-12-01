import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../reports/logbook_pdf_report.dart';
import '../shared/app_snackbar.dart';
import '../shared/day_selector.dart';
import '../shared/goal_status_widgets.dart';

class HourlyTensionAverage {
  const HourlyTensionAverage({required this.hour, required this.tension});

  final int hour;
  final double tension;
}

/// Weekly review tab showing highlights, the 7-day protocol matrix, averaged
/// tension pattern comparison, and vector PDF export.
class ReviewScreen extends StatefulWidget {
  const ReviewScreen({
    super.key,
    required this.config,
    required this.database,
    this.initialWeek,
    this.date,
    this.onDateChanged,
    this.isActive = true,
    this.settingsBuilder,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime? initialWeek;
  final DateTime? date;
  final ValueChanged<DateTime>? onDateChanged;
  final bool isActive;
  final Widget Function(bool expanded, VoidCallback onClose)? settingsBuilder;

  /// Computes the average tension for each displayed hour (0..24) across a week.
  ///
  /// For each day, if a value exists at `hour`, that value is used directly;
  /// otherwise, linear interpolation is performed between the nearest logged
  /// point before `hour` and the nearest logged point after `hour`. Days that
  /// cannot provide an exact or interpolated value for `hour` are excluded.
  static List<HourlyTensionAverage> computeWeeklyHourlyAverages(
    List<List<TensionPoint>> weekDays,
  ) {
    final sortedDays = weekDays.map((dayPoints) {
      final byHour = <int, List<int>>{};
      for (final point in dayPoints) {
        byHour.putIfAbsent(point.hour, () => []).add(point.tension);
      }
      final entries = byHour.entries
          .map(
            (e) => MapEntry(
              e.key,
              e.value.reduce((a, b) => a + b) / e.value.length,
            ),
          )
          .toList()
        ..sort((a, b) => a.key.compareTo(b.key));
      return entries;
    }).toList();

    final averages = <HourlyTensionAverage>[];
    for (var hour = 0; hour <= 24; hour++) {
      var sum = 0.0;
      var count = 0;

      for (final dayEntries in sortedDays) {
        if (dayEntries.isEmpty) continue;

        double? dayValue;
        MapEntry<int, double>? before;
        MapEntry<int, double>? after;

        for (final entry in dayEntries) {
          if (entry.key == hour) {
            dayValue = entry.value;
            break;
          }
          if (entry.key < hour) {
            before = entry;
          } else {
            after = entry;
            break;
          }
        }

        if (dayValue == null && before != null && after != null) {
          final t = (hour - before.key) / (after.key - before.key);
          dayValue = before.value + t * (after.value - before.value);
        }

        if (dayValue != null) {
          sum += dayValue;
          count++;
        }
      }

      if (count > 0) {
        averages.add(HourlyTensionAverage(hour: hour, tension: sum / count));
      }
    }
    return averages;
  }

  @override
  State<ReviewScreen> createState() => ReviewScreenState();
}

class ReviewScreenState extends State<ReviewScreen> {
  late DateTime selectedWeek = widget.initialWeek ?? DateTime.now();

  final _patternScrollController = ScrollController();
  final _matrixHeaderHController = ScrollController();
  final _matrixBodyHController = ScrollController();
  bool _syncingMatrixHScroll = false;
  bool _didInitialPatternCenter = false;
  bool _showSettings = false;
  bool _dailyGoalsExpandedInReview = false;
  final Set<String> _expandedWeeklyEventDetails = {};

  @override
  void initState() {
    super.initState();
    _matrixHeaderHController.addListener(() {
      if (_syncingMatrixHScroll || !_matrixBodyHController.hasClients) return;
      _syncingMatrixHScroll = true;
      _matrixBodyHController.jumpTo(_matrixHeaderHController.offset);
      _syncingMatrixHScroll = false;
    });
    _matrixBodyHController.addListener(() {
      if (_syncingMatrixHScroll || !_matrixHeaderHController.hasClients) return;
      _syncingMatrixHScroll = true;
      _matrixHeaderHController.jumpTo(_matrixBodyHController.offset);
      _syncingMatrixHScroll = false;
    });
  }

  @override
  void didUpdateWidget(covariant ReviewScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive && !widget.isActive && _showSettings) {
      _showSettings = false;
    }
  }

  @override
  void dispose() {
    _patternScrollController.dispose();
    _matrixHeaderHController.dispose();
    _matrixBodyHController.dispose();
    super.dispose();
  }

  void _centerPatternPlot() {
    if (!_patternScrollController.hasClients) return;
    final position = _patternScrollController.position;
    final maxScroll = position.maxScrollExtent;
    if (maxScroll > 0) {
      _patternScrollController.jumpTo(maxScroll / 2);
    }
  }

  String _patternHourLabel(int hour) {
    final actualHour = (widget.config.cycle.startHour + hour) % 24;
    return '${actualHour.toString().padLeft(2, '0')}:00';
  }

  DateTime get _effectiveDate => widget.date ?? selectedWeek;

  DateTime get selectedMonday {
    final monday = _effectiveDate.subtract(
      Duration(days: _effectiveDate.weekday - 1),
    );
    return DateTime(monday.year, monday.month, monday.day);
  }

  Future<void> exportReview() async {

    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final dailyLogs = await widget.database.loadDailyLogs();
    final analyses = await widget.database.loadCrisisAnalyses();
    final allTension = await widget.database.loadAllTensionPoints();

    final weekEndExclusive = selectedMonday.add(const Duration(days: 7));
    final analysesByWeekday = <int, List<CrisisAnalysis>>{};
    for (final analysis in analyses) {
      final date = dateFromDayKey(analysis.dayKey);
      if (!date.isBefore(selectedMonday) && date.isBefore(weekEndExclusive)) {
        analysesByWeekday.putIfAbsent(date.weekday, () => []).add(analysis);
      }
    }
    for (final list in analysesByWeekday.values) {
      list.sort((a, b) => a.hour.compareTo(b.hour));
    }

    final dailyByWeekday = <int, DailyProtocolLog>{};
    final pointsByWeekday = <int, List<TensionPoint>>{};
    for (var i = 0; i < 7; i++) {
      final dayDate = selectedMonday.add(Duration(days: i));
      final k = dayKeyFromDate(dayDate);
      if (dailyLogs[k] != null) {
        dailyByWeekday[i + 1] = dailyLogs[k]!;
      }
      pointsByWeekday[i + 1] = allTension[k] ?? [];
    }

    final bytes = await LogbookPdfReport.buildWeeklyReportBytes(
      config: widget.config,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: analysesByWeekday,
      dailyLogsByWeekday: dailyByWeekday,
      weekMonday: selectedMonday,
      l10n: l10n,
    );
    final pdfFileName =
        'logbook-weekly-report-${dayKeyFromDate(selectedMonday)}.pdf';
    final savedPath = await FilePicker.platform.saveFile(
      dialogTitle: l10n.exportVectorPdfTooltip,
      fileName: pdfFileName,
      bytes: bytes,
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (savedPath == null) return;
    if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
      await File(savedPath).writeAsBytes(bytes);
    }
    var displayPath = savedPath;
    if (Platform.isAndroid) {
      const channel = MethodChannel('com.jk.logbook/open_file');
      try {
        final resolved = await channel.invokeMethod<String>(
          'resolvePdfDisplayPath',
          {'path': savedPath, 'fileName': pdfFileName},
        );
        if (resolved != null && resolved.isNotEmpty) {
          displayPath = resolved;
        }
      } catch (_) {
        if (savedPath.startsWith('content://') ||
            savedPath.startsWith('/document/')) {
          displayPath = pdfFileName;
        }
      }
    }
    if (!mounted) return;
    showAppSnackBar(
      context,
      l10n.reviewPdfSaved(displayPath),
      action: SnackBarAction(
        label: l10n.openPdfAction,
        onPressed: () async {
          if (Platform.isLinux) {
            await Process.run('xdg-open', [savedPath]);
          } else if (Platform.isMacOS) {
            await Process.run('open', [savedPath]);
          } else if (Platform.isWindows) {
            await Process.run('cmd', ['/c', 'start', '', savedPath]);
          } else if (Platform.isAndroid) {
            const channel = MethodChannel('com.jk.logbook/open_file');
            final opened = await channel.invokeMethod<bool>(
              'openPdf',
              {
                'path': savedPath,
                'bytes': bytes,
                'fileName': pdfFileName,
              },
            );
            if (opened != true) {
              await Clipboard.setData(ClipboardData(text: displayPath));
            }
          } else {
            await Clipboard.setData(ClipboardData(text: displayPath));
          }
        },
      ),
    );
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
            if (widget.settingsBuilder != null)
              widget.settingsBuilder!(
                _showSettings,
                () => setState(() => _showSettings = false),
              ),
            if (!_showSettings) ...[
              const SizedBox(height: LogbookGaps.section),
              _buildReadOnlyWeeklyGoalsCard(logs, l10n),
              const SizedBox(height: LogbookGaps.section),
              _section(
                l10n.weeklyEventsSection,
                _buildWeeklyEvents(logs, l10n),
                icon: Icons.stars_rounded,
              ),
              const SizedBox(height: LogbookGaps.section),
              _section(
                l10n.weeklyMatrixSection,
                _matrix(logs, l10n),
                icon: Icons.grid_on_rounded,
              ),
              const SizedBox(height: LogbookGaps.section),
              _section(l10n.tensionPatternsSection, _patternCard(tension, l10n)),
            ],
          ],
        );
      },
    );
  }

  Widget _buildReadOnlyWeeklyGoalsCard(
    Map<int, DailyProtocolLog> logs,
    AppLocalizations l10n,
  ) {
    final sundayKey = dayKeyFromDate(selectedMonday.add(const Duration(days: 6)));
    final goals = logs[sundayKey]?.weeklyGoals ?? const <WeeklyGoal>[];
    final activeGoals = goals.where((g) => g.text.trim().isNotEmpty).toList();
    final weekdays = l10n.matrixWeekdays;

    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.track_changes_rounded,
                color: LogbookColors.aqua,
                size: 20,
              ),
              const SizedBox(width: LogbookGaps.small),
              Text(
                l10n.weeklyGoalHeader,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          if (activeGoals.isEmpty)
            Text(
              l10n.weeklyGoalsNotSet,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textMedium,
                fontStyle: FontStyle.italic,
              ),
            )
          else
            for (final goal in activeGoals)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        goal.text.trim(),
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    const SizedBox(width: LogbookGaps.small),
                    GoalStatusBadge(status: goal.status),
                  ],
                ),
              ),
          const SizedBox(height: LogbookGaps.tiny),
          Divider(color: LogbookColors.panelLight, height: 12),
          InkWell(
            onTap: () => setState(
              () => _dailyGoalsExpandedInReview = !_dailyGoalsExpandedInReview,
            ),
            borderRadius: BorderRadius.circular(LogbookRadii.small),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(
                    Icons.flag_rounded,
                    color: LogbookColors.muted,
                    size: 16,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      l10n.dailyGoalHeader,
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontSize: LogbookFontSizes.textSmall,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    _dailyGoalsExpandedInReview
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: LogbookColors.muted,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (_dailyGoalsExpandedInReview) ...[
            const SizedBox(height: LogbookGaps.tiny),
            for (var i = 0; i < 7; i++)
              Builder(
                builder: (context) {
                  final k = dayKeyFromDate(selectedMonday.add(Duration(days: i)));
                  final log = logs[k];
                  final text = log?.dailyGoal.trim() ?? '';
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 30,
                          child: Text(
                            weekdays[i],
                            style: TextStyle(
                              color: LogbookColors.muted,
                              fontSize: LogbookFontSizes.textSmall,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            text.isNotEmpty ? text : l10n.dailyGoalNotSet,
                            style: TextStyle(
                              fontSize: LogbookFontSizes.textSmall,
                              color: text.isNotEmpty
                                  ? null
                                  : LogbookColors.muted,
                              fontStyle: text.isNotEmpty
                                  ? FontStyle.normal
                                  : FontStyle.italic,
                            ),
                          ),
                        ),
                        const SizedBox(width: LogbookGaps.small),
                        GoalStatusBadge(status: log?.effectiveDailyGoalStatus),
                      ],
                    ),
                  );
                },
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildWeeklyEvents(
    Map<int, DailyProtocolLog> logs,
    AppLocalizations l10n,
  ) {
    final sundayDate = selectedMonday.add(const Duration(days: 6));
    final sundayKey = dayKeyFromDate(sundayDate);
    final sundayLog = logs[sundayKey];
    final weekdays = l10n.matrixWeekdays;
    final activeItems = widget.config.layoutItems
        .where(
          (i) =>
              !i.archived &&
              i.enabled &&
              i.section == 'whatHappened' &&
              i.type == LogItemType.text,
        )
        .toList();

    if (activeItems.isEmpty) {
      return Text(
        l10n.notRecorded,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    String dailyText(DailyProtocolLog log, String id) => switch (id) {
      'pleasant_events' => log.pleasantEvents.trim(),
      'difficult_events' => log.difficultEvents.trim(),
      'self_efficacy' => log.selfEfficacyMoment.trim(),
      _ => (log.customValues[id] as String? ?? '').trim(),
    };

    String weeklyLabel(LogItemConfig item) => switch (item.id) {
      'pleasant_events' => l10n.mostPleasantWeekLabel,
      'difficult_events' => l10n.mostUnpleasantWeekLabel,
      'self_efficacy' => l10n.mostSelfEfficaciousWeekLabel,
      _ => item.weeklyTitle.trim().isNotEmpty
          ? item.weeklyTitle.trim()
          : l10n.weeklyHighlightFor(item.localizedTitle(l10n)),
    };

    String weeklyText(String id) {
      final storedDayKey =
          (sundayLog?.customValues['_weekly_day_$id'] as num?)?.toInt();
      if (storedDayKey != null) {
        for (var i = 0; i < 7; i++) {
          final k = dayKeyFromDate(selectedMonday.add(Duration(days: i)));
          if (k == storedDayKey) {
            final dayLog = logs[k];
            final resolved = dayLog != null ? dailyText(dayLog, id) : '';
            if (resolved.isNotEmpty) {
              return '(${weekdays[i]}) $resolved';
            }
            break;
          }
        }
      }
      return switch (id) {
        'pleasant_events' => sundayLog?.mostPleasantWeekly.trim() ?? '',
        'difficult_events' => sundayLog?.mostUnpleasantWeekly.trim() ?? '',
        _ => (sundayLog?.customValues['_weekly_$id'] as String? ?? '').trim(),
      };
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var idx = 0; idx < activeItems.length; idx++) ...[
          if (idx > 0) const SizedBox(height: LogbookGaps.medium),
          Builder(
            builder: (context) {
              final item = activeItems[idx];
              final highlight = weeklyText(item.id);
              final isExpanded = _expandedWeeklyEventDetails.contains(item.id);
              final dailyEntries = <(String, String)>[];
              for (var i = 0; i < 7; i++) {
                final dayLog = logs[dayKeyFromDate(
                  selectedMonday.add(Duration(days: i)),
                )];
                if (dayLog == null) continue;
                final text = dailyText(dayLog, item.id);
                if (text.isNotEmpty) {
                  dailyEntries.add((weekdays[i], text));
                }
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    weeklyLabel(item),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    highlight.isNotEmpty ? highlight : l10n.notRecorded,
                    style: TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                      color: highlight.isNotEmpty ? null : LogbookColors.muted,
                      fontStyle: highlight.isNotEmpty
                          ? FontStyle.normal
                          : FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () => setState(() {
                      if (!_expandedWeeklyEventDetails.add(item.id)) {
                        _expandedWeeklyEventDetails.remove(item.id);
                      }
                    }),
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Text(
                            '${l10n.dailyEntriesLabel} (${dailyEntries.length})',
                            style: TextStyle(
                              color: LogbookColors.muted,
                              fontSize: LogbookFontSizes.textSmall,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            isExpanded
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: LogbookColors.muted,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isExpanded) ...[
                    const SizedBox(height: 4),
                    if (dailyEntries.isEmpty)
                      Text(
                        l10n.notRecorded,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontStyle: FontStyle.italic,
                        ),
                      )
                    else
                      for (final (day, entry) in dailyEntries)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 30,
                                child: Text(
                                  day,
                                  style: TextStyle(
                                    color: LogbookColors.muted,
                                    fontSize: LogbookFontSizes.textSmall,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  entry,
                                  style: const TextStyle(
                                    fontSize: LogbookFontSizes.textSmall,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  ],
                ],
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _weekSelector(AppLocalizations l10n) {
    return WeekSelector(
      date: _effectiveDate,
      onChanged: (newDate) {
        if (widget.onDateChanged != null) {
          widget.onDateChanged!(newDate);
        } else {
          setState(() {
            selectedWeek = newDate;
          });
        }
      },
      trailingBoxChild: IconButton(
        tooltip: l10n.exportVectorPdfTooltip,
        onPressed: exportReview,
        icon: Icon(
          Icons.picture_as_pdf_outlined,
          color: LogbookColors.mint,
        ),
      ),
    );
  }

  Widget _section(
    String title,
    Widget child, {
    IconData icon = Icons.analytics_outlined,
  }) => Material(
    color: LogbookColors.deepTeal,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      side: BorderSide(color: LogbookColors.panelLight),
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
      leading: Icon(icon, color: LogbookColors.aqua),
      children: [child],
    ),
  );

  List<LogItemConfig> _activeCustomItemsForSection(String section) {
    return widget.config.layoutItems
        .where(
          (e) =>
              !e.archived &&
              e.enabled &&
              e.section == section &&
              e.type != LogItemType.text &&
              !LogItemConfig.defaultLayout().any((def) => def.id == e.id),
        )
        .toList();
  }

  String _symbolForGoalStatus(Object? raw) => switch (GoalStatus.fromValue(raw)) {
    GoalStatus.achieved => '✓',
    GoalStatus.partial => '~',
    GoalStatus.notAchieved => '✗',
    null => '',
  };

  Color? _colorForGoalStatus(Object? raw, {String interpretation = 'positive'}) {
    return switch (GoalStatus.fromValue(raw)) {
      GoalStatus.partial => interpretation == 'neutral'
          ? LogbookColors.aqua
          : LogbookColors.amber,
      GoalStatus.achieved => switch (interpretation) {
        'negative' => LogbookColors.coral,
        'neutral' => LogbookColors.aqua,
        _ => LogbookColors.positiveGreen,
      },
      GoalStatus.notAchieved => switch (interpretation) {
        'negative' => LogbookColors.positiveGreen,
        'neutral' => LogbookColors.aqua,
        _ => LogbookColors.coral,
      },
      null => null,
    };
  }

  String _formatCustomItemValue(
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
        return _symbolForGoalStatus(val);
      case LogItemType.number:
        return item.formatNumberValue(val);
      case LogItemType.text:
        return '';
      case LogItemType.entityGroup:
        return '';
    }
  }

  _MatrixMetricRow _customMatrixRow(
    LogItemConfig custom,
    AppLocalizations l10n,
  ) => _MatrixMetricRow(
    title: custom.localizedTitle(l10n),
    valueForLog: (log) => _formatCustomItemValue(custom, log, l10n),
    colorForLog: custom.type == LogItemType.toggle
        ? (log) => _colorForGoalStatus(
            log?.customValues[custom.id],
            interpretation: custom.interpretation,
          )
        : null,
  );

  Widget _matrix(Map<int, DailyProtocolLog> logs, AppLocalizations l10n) {
    final days = l10n.matrixWeekdays;
    final monday = selectedMonday;
    final defaultIds = LogItemConfig.defaultLayout().map((d) => d.id).toSet();

    // 0. Tagesziel
    final goalRows = <_MatrixMetricRow>[
      _MatrixMetricRow(
        title: l10n.dailyGoalAchievedLabel,
        valueForLog: (log) => switch (log?.effectiveDailyGoalStatus) {
          GoalStatus.achieved => '✓',
          GoalStatus.partial => '~',
          GoalStatus.notAchieved => '✗',
          null => '',
        },
        colorForLog: (log) => switch (log?.effectiveDailyGoalStatus) {
          GoalStatus.achieved => LogbookColors.positiveGreen,
          GoalStatus.partial => LogbookColors.amber,
          GoalStatus.notAchieved => LogbookColors.coral,
          null => null,
        },
      ),
    ];

    // 1. What happened? (Free text fields are omitted from weekly matrix)
    final whatHappenedRows = <_MatrixMetricRow>[
      for (final custom in _activeCustomItemsForSection('whatHappened'))
        _customMatrixRow(custom, l10n),
    ];

    // 2. Symptome
    final symptomRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'symptoms',
    )) {
      switch (item.id) {
        case 'distress':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.distressLabel,
              valueForLog: (log) =>
                  log?.distress == null ? '' : '${log!.distress}',
            ),
          );
        case 'self_compassion':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.selfCompassionLabel,
              valueForLog: (log) =>
                  log?.selfCompassion == null ? '' : '${log!.selfCompassion}',
            ),
          );
        case 'suicidal_ideation':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.suicidalIdeationLabel,
              valueForLog: (log) => log?.suicidalIdeation == null
                  ? ''
                  : '${log!.suicidalIdeation}',
            ),
          );
        case 'dissociation':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.dissociationLabel,
              valueForLog: (log) =>
                  log?.dissociation == null ? '' : '${log!.dissociation}',
            ),
          );
        case 'sleep_quality':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.sleepQualityLabel,
              valueForLog: (log) =>
                  log?.sleepQuality == null ? '' : '${log!.sleepQuality}',
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            symptomRows.add(_customMatrixRow(item, l10n));
          }
      }
    }

    // 3. Neue Wege
    final newWaysRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'newWays',
    )) {
      switch (item.id) {
        case 'new_ways_group':
          for (final skill in widget.config.skills) {
            newWaysRows.add(
              _MatrixMetricRow(
                title: '$skill: ${l10n.thoughtOfIt}',
                valueForLog: (log) {
                  if (log == null) return '';
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['thought'] == null) return '';
                  return _symbolForGoalStatus(data['thought']);
                },
                colorForLog: (log) {
                  if (log == null) return null;
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['thought'] == null) return null;
                  return _colorForGoalStatus(data['thought']);
                },
              ),
            );
            newWaysRows.add(
              _MatrixMetricRow(
                title: '$skill: ${l10n.triedIt}',
                valueForLog: (log) {
                  if (log == null) return '';
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['tried'] == null) return '';
                  return '${data['tried']}';
                },
              ),
            );
          }
        case 'skills_applied':
          newWaysRows.add(
            _MatrixMetricRow(
              title: l10n.skillsAppliedLabel,
              valueForLog: (log) =>
                  log?.skillsApplied == null ? '' : '${log!.skillsApplied}',
            ),
          );
        case 'therapy_trust':
          newWaysRows.add(
            _MatrixMetricRow(
              title: l10n.therapyTrustLabel,
              valueForLog: (log) =>
                  log?.therapyTrust == null ? '' : '${log!.therapyTrust}',
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            newWaysRows.add(_customMatrixRow(item, l10n));
          }
      }
    }

    // 4. Problemverhalten
    final problemRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'problemBehavior',
    )) {
      if (item.id == 'problem_behaviors_group') {
        for (final behavior in widget.config.targetBehaviors) {
          problemRows.add(
            _MatrixMetricRow(
              title: '$behavior: ${l10n.urgeLabel}',
              valueForLog: (log) {
                if (log == null) return '';
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['urge'] == null) return '';
                return '${data['urge']}';
              },
            ),
          );
          problemRows.add(
            _MatrixMetricRow(
              title: '$behavior: ${l10n.actionTakenLabel}',
              valueForLog: (log) {
                if (log == null) return '';
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['action'] == null) return '';
                return _symbolForGoalStatus(data['action']);
              },
              colorForLog: (log) {
                if (log == null) return null;
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['action'] == null) return null;
                return _colorForGoalStatus(
                  data['action'],
                  interpretation: 'negative',
                );
              },
            ),
          );
        }
      } else if (item.type != LogItemType.text &&
          !defaultIds.contains(item.id)) {
        problemRows.add(_customMatrixRow(item, l10n));
      }
    }

    // 5. Tagesprotokoll
    final dailyRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'dailyProtocol',
    )) {
      switch (item.id) {
        case 'pleasant_activities':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.pleasantActivitiesLabel,
              valueForLog: (log) => log?.pleasantActivities == null
                  ? ''
                  : '${log!.pleasantActivities}',
            ),
          );
        case 'exercise':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.exerciseLabel,
              valueForLog: (log) =>
                  log?.exercise == null ? '' : '${log!.exercise}',
              colorForLog: (log) =>
                  log != null && log.exercise == 6 ? LogbookColors.amber : null,
            ),
          );
        case 'therapy_tasks':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.therapyTasksLabel,
              valueForLog: (log) =>
                  _symbolForGoalStatus(log?.effectiveTherapyTasksStatus),
              colorForLog: (log) =>
                  _colorForGoalStatus(log?.effectiveTherapyTasksStatus),
            ),
          );
        case 'fluid_intake':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.fluidIntakeLabel,
              valueForLog: (log) =>
                  log == null ||
                      (log.fluidIntakeMl <= 0 &&
                          log.customValues['_fluid_set'] != true)
                  ? ''
                  : '${log.fluidIntakeMl} ml',
            ),
          );
        case 'menstruation':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.menstruationLabel,
              valueForLog: (log) => log?.menstruation == null
                  ? ''
                  : (log!.menstruation! ? '✓' : '✗'),
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            dailyRows.add(_customMatrixRow(item, l10n));
          }
      }
    }

    final nonEmptySections = [
      goalRows,
      whatHappenedRows,
      symptomRows,
      newWaysRows,
      problemRows,
      dailyRows,
    ].where((s) => s.isNotEmpty).toList();

    final rows = <_MatrixMetricRow>[];
    for (var s = 0; s < nonEmptySections.length; s++) {
      if (s > 0) rows.add(const _MatrixMetricRow.gap());
      rows.addAll(nonEmptySections[s]);
    }

    return LayoutBuilder(
      key: const Key('review_weekly_matrix'),
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 360.0;
        final leftColWidth = (availableWidth * 0.46).clamp(110.0, 220.0);
        const minDayColWidth = 52.0;
        final daysTotalWidth = math.max(
          availableWidth - leftColWidth,
          minDayColWidth * 7,
        );
        final dayColWidth = daysTotalWidth / 7;
        const headerHeight = 40.0;
        const rowHeight = 40.0;
        const gapHeight = 14.0;

        final dividerBorder = BorderSide(
          color: LogbookColors.panelLight.withValues(alpha: 0.45),
          width: 0.7,
        );
        final columnDividerBorder = BorderSide(
          color: LogbookColors.panelLight.withValues(alpha: 0.7),
          width: 0.9,
        );

        Widget buildDayHeaderCell(int index) {
          final dayDate = monday.add(Duration(days: index));
          return SizedBox(
            width: dayColWidth,
            height: headerHeight,
            child: Center(
              child: Text(
                '${days[index]}\n${dayDate.day.toString().padLeft(2, '0')}.${dayDate.month.toString().padLeft(2, '0')}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textTiny,
                ),
              ),
            ),
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: leftColWidth,
                  height: headerHeight,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: LogbookColors.panelLight,
                    border: Border(right: columnDividerBorder),
                  ),
                  child: Text(
                    l10n.matrixMetric,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _matrixHeaderHController,
                    scrollDirection: Axis.horizontal,
                    physics: const ClampingScrollPhysics(),
                    child: Container(
                      width: daysTotalWidth,
                      height: headerHeight,
                      color: LogbookColors.panelLight,
                      child: Row(
                        children: List.generate(7, buildDayHeaderCell),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: SingleChildScrollView(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: leftColWidth,
                      child: Column(
                        children: rows.map((row) {
                          if (row.isGap) {
                            return Container(
                              width: leftColWidth,
                              height: gapHeight,
                              color: LogbookColors.panel.withValues(alpha: 0.55),
                            );
                          }
                          return Container(
                            width: leftColWidth,
                            height: rowHeight,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: dividerBorder,
                                right: columnDividerBorder,
                              ),
                            ),
                            child: Text(
                              row.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: LogbookFontSizes.textSmall,
                                height: 1.15,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _matrixBodyHController,
                        scrollDirection: Axis.horizontal,
                        physics: const ClampingScrollPhysics(),
                        child: SizedBox(
                          width: daysTotalWidth,
                          child: Column(
                            children: rows.map((row) {
                              if (row.isGap) {
                                return Container(
                                  width: daysTotalWidth,
                                  height: gapHeight,
                                  color: LogbookColors.panel.withValues(
                                    alpha: 0.55,
                                  ),
                                );
                              }
                              return Container(
                                width: daysTotalWidth,
                                height: rowHeight,
                                decoration: BoxDecoration(
                                  border: Border(bottom: dividerBorder),
                                ),
                                child: Row(
                                  children: List.generate(7, (index) {
                                    final dayDate = monday.add(
                                      Duration(days: index),
                                    );
                                    final k = dayKeyFromDate(dayDate);
                                    final log = logs[k];
                                    final val = row.valueForLog(log);
                                    final color = row.colorForLog?.call(log);
                                    return SizedBox(
                                      width: dayColWidth,
                                      height: rowHeight,
                                      child: Center(
                                        child: Text(
                                          val,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize:
                                                LogbookFontSizes.textSmall,
                                            color: color ?? LogbookColors.mint,
                                            fontWeight: color != null
                                                ? FontWeight.w700
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              );
                            }).toList(),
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
    );
  }

  Widget _patternCard(
    Map<int, List<TensionPoint>> allTension,
    AppLocalizations l10n,
  ) {
    final currentWeekDays = <List<TensionPoint>>[];
    final prevWeekDays = <List<TensionPoint>>[];

    final curMonday = selectedMonday;
    final prevMonday = curMonday.subtract(const Duration(days: 7));

    for (var i = 0; i < 7; i++) {
      final curDate = curMonday.add(Duration(days: i));
      currentWeekDays.add(allTension[dayKeyFromDate(curDate)] ?? const []);

      final prevDate = prevMonday.add(Duration(days: i));
      prevWeekDays.add(allTension[dayKeyFromDate(prevDate)] ?? const []);
    }

    final currentAverages =
        ReviewScreen.computeWeeklyHourlyAverages(currentWeekDays);
    final prevAverages =
        ReviewScreen.computeWeeklyHourlyAverages(prevWeekDays);

    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final chartWidth = math.max(
              constraints.maxWidth - 32,
              24 * 26.0,
            );
            final hourWidth = chartWidth / 24;

            if (!_didInitialPatternCenter) {
              _didInitialPatternCenter = true;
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
                    controller: _patternScrollController,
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
              l10n.groundingThreshold,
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

    // 24-hour vertical grid lines
    for (var index = 0; index <= 24; index++) {
      final x = size.width * index / 24;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        grid,
      );
    }

    // 10 tension horizontal grid lines
    for (var index = 1; index <= 10; index++) {
      final y = _yForTension(index, size.height);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        grid,
      );
    }

    // Critical cutoff threshold line at tension 7
    final thresholdY = _yForTension(7, size.height);
    canvas.drawLine(
      Offset(0, thresholdY),
      Offset(size.width, thresholdY),
      thresholdPaint,
    );

    // Draw previous week average curve (translucent)
    if (previousAverages.isNotEmpty) {
      final prevPaint = Paint()
        ..color = LogbookColors.aqua.withValues(alpha: .3)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      _drawAveragesCurve(canvas, size, previousAverages, prevPaint);
    }

    // Draw current week average curve (solid) + dots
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
    if (sorted.length == 1) {
      final pos = Offset(
        _xForHour(sorted.first.hour, size.width),
        _yForTension(sorted.first.tension, size.height),
      );
      canvas.drawCircle(pos, 3, linePaint);
      return;
    }
    final path = Path();
    for (var i = 0; i < sorted.length; i++) {
      final x = _xForHour(sorted[i].hour, size.width);
      final y = _yForTension(sorted[i].tension, size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, linePaint);
  }

  double _xForHour(num hour, double width) => width * hour / 24;

  double _yForTension(num tension, double height) =>
      height - (height * (tension - 1) / 9);

  @override
  bool shouldRepaint(covariant _PatternPainter oldDelegate) => true;
}

class _MatrixMetricRow {
  const _MatrixMetricRow({
    required this.title,
    required this.valueForLog,
    this.colorForLog,
  }) : isGap = false;

  const _MatrixMetricRow.gap()
    : isGap = true,
      title = '',
      valueForLog = _emptyValue,
      colorForLog = null;

  static String _emptyValue(DailyProtocolLog? _) => '';

  final bool isGap;
  final String title;
  final String Function(DailyProtocolLog? log) valueForLog;
  final Color? Function(DailyProtocolLog? log)? colorForLog;
}
