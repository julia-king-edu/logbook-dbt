import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/dissociation_entry.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../reports/logbook_pdf_report.dart';
import '../shared/app_snackbar.dart';
import '../shared/day_selector.dart';
import '../shared/tab_settings_card.dart';
import 'widgets/pattern_card.dart';
import 'widgets/review_section_shell.dart';
import 'widgets/review_summary_cards.dart';
import 'widgets/weekly_matrix_card.dart';

export 'widgets/pattern_card.dart' show HourlyTensionAverage;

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
    this.closeSettingsSignal,
    this.settingsBuilder,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime? initialWeek;
  final DateTime? date;
  final ValueChanged<DateTime>? onDateChanged;
  final bool isActive;
  final Listenable? closeSettingsSignal;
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

class ReviewScreenState extends State<ReviewScreen>
    with TabInlineSettingsMixin<ReviewScreen> {
  late DateTime selectedWeek =
      widget.initialWeek ?? currentCycleDate(widget.config.cycle.startHour);

  @override
  bool get isTabActive => widget.isActive;

  @override
  Listenable? get closeSettingsSignal => widget.closeSettingsSignal;

  DateTime get _effectiveDate => widget.date ?? selectedWeek;

  int get _weekStartDay => widget.config.weekStartDay;

  DateTime get selectedMonday =>
      weekStartFor(_effectiveDate, weekStartDay: _weekStartDay);

  Future<void> exportReview() async {

    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final dayStartHour = widget.config.cycle.startHour;
    final dailyLogs = await widget.database.loadDailyLogs(
      weekStartDay: _weekStartDay,
    );
    final analyses = await widget.database.loadCrisisAnalyses(
      dayStartHour: dayStartHour,
    );
    final allTension = await widget.database.loadAllTensionPoints(
      dayStartHour: dayStartHour,
    );
    final allDissociation = widget.config.showDissociationDiary
        ? await widget.database.loadAllDissociationEntries(
            dayStartHour: dayStartHour,
          )
        : const <DissociationEntry>[];

    final weekEndExclusive = selectedMonday.add(const Duration(days: 7));
    final weekDissociation = allDissociation.where((entry) {
      final date = dateFromDayKey(entry.dayKey);
      return !date.isBefore(selectedMonday) && date.isBefore(weekEndExclusive);
    }).toList()
      ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));
    final analysesByWeekday = <int, List<CrisisAnalysis>>{};
    for (final analysis in analyses) {
      final date = dateFromDayKey(analysis.dayKey);
      if (!date.isBefore(selectedMonday) && date.isBefore(weekEndExclusive)) {
        final offset = date.difference(selectedMonday).inDays + 1;
        analysesByWeekday.putIfAbsent(offset, () => []).add(analysis);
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
      dissociationEntries: weekDissociation,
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
      (
        Map<int, DailyProtocolLog>,
        Map<int, List<TensionPoint>>,
        List<CrisisAnalysis>,
        List<DissociationEntry>,
      )
    >(
      future: Future.wait([
        widget.database.loadDailyLogs(weekStartDay: _weekStartDay),
        widget.database.loadAllTensionPoints(
          dayStartHour: widget.config.cycle.startHour,
        ),
        widget.database.loadCrisisAnalyses(
          dayStartHour: widget.config.cycle.startHour,
        ),
        widget.database.loadAllDissociationEntries(
          dayStartHour: widget.config.cycle.startHour,
        ),
      ]).then(
        (v) => (
          v[0] as Map<int, DailyProtocolLog>,
          v[1] as Map<int, List<TensionPoint>>,
          v[2] as List<CrisisAnalysis>,
          v[3] as List<DissociationEntry>,
        ),
      ),
      builder: (context, snapshot) {
        final logs = snapshot.data?.$1 ?? const {};
        final tension = snapshot.data?.$2 ?? const {};
        final analyses = snapshot.data?.$3 ?? const [];
        final dissociationEntries = snapshot.data?.$4 ?? const [];

        final today = currentCycleDate(widget.config.cycle.startHour);
        final currentMonday = weekStartFor(today, weekStartDay: _weekStartDay);
        final isIncompleteCurrentWeek =
            selectedMonday == currentMonday &&
            today.weekday != weekEndWeekdayFor(_weekStartDay);

        Widget buildBlock(ReviewBlockConfig block) {
          return switch (block.id) {
            ReviewBlockConfig.weeklyGoals => ReviewSectionCard(
              title: l10n.weeklyGoalHeader,
              key: ValueKey(
                'review_goals_${selectedMonday.millisecondsSinceEpoch}_${widget.config.reviewCollapseIncompleteWeeklyGoals}',
              ),
              icon: Icons.track_changes_rounded,
              initiallyExpanded: !(isIncompleteCurrentWeek &&
                  widget.config.reviewCollapseIncompleteWeeklyGoals),
              child: ReviewWeeklyGoalsCard(
                selectedMonday: selectedMonday,
                config: widget.config,
                logs: logs,
              ),
            ),
            ReviewBlockConfig.weeklyEvents => ReviewSectionCard(
              title: l10n.weeklyEventsSection,
              key: ValueKey(
                'review_events_${selectedMonday.millisecondsSinceEpoch}_${widget.config.reviewCollapseIncompleteWeeklyEvents}',
              ),
              icon: Icons.stars_rounded,
              initiallyExpanded: !(isIncompleteCurrentWeek &&
                  widget.config.reviewCollapseIncompleteWeeklyEvents),
              child: ReviewWeeklyEventsCard(
                selectedMonday: selectedMonday,
                config: widget.config,
                logs: logs,
              ),
            ),
            ReviewBlockConfig.weeklyMatrix => ReviewSectionCard(
              title: l10n.weeklyMatrixSection,
              icon: Icons.grid_on_rounded,
              child: ReviewWeeklyMatrixCard(
                selectedMonday: selectedMonday,
                config: widget.config,
                logs: logs,
              ),
            ),
            ReviewBlockConfig.tensionPatterns => ReviewSectionCard(
              title: l10n.tensionPatternsSection,
              child: ReviewPatternCard(
                selectedMonday: selectedMonday,
                dayStartHour: widget.config.cycle.startHour,
                allTension: tension,
                computeWeeklyHourlyAverages:
                    ReviewScreen.computeWeeklyHourlyAverages,
              ),
            ),
            ReviewBlockConfig.crisisSummary => ReviewSectionCard(
              title: l10n.reviewCrisisSummaryTitle,
              icon: Icons.warning_amber_rounded,
              child: ReviewCrisisSummaryCard(
                selectedMonday: selectedMonday,
                dayStartHour: widget.config.cycle.startHour,
                allAnalyses: analyses,
                allTension: tension,
                allDissociation: dissociationEntries,
                showDissociationDiary: widget.config.showDissociationDiary,
              ),
            ),
            ReviewBlockConfig.dissociationSummary => ReviewSectionCard(
              title: l10n.reviewDissociationSummaryTitle,
              icon: Icons.blur_on_rounded,
              child: ReviewDissociationSummaryCard(
                selectedMonday: selectedMonday,
                dayStartHour: widget.config.cycle.startHour,
                allEntries: dissociationEntries,
              ),
            ),
            ReviewBlockConfig.skillsBehaviorSummary => ReviewSectionCard(
              title: l10n.reviewSkillsBehaviorTitle,
              icon: Icons.insights_rounded,
              child: ReviewSkillsBehaviorSummaryCard(
                selectedMonday: selectedMonday,
                config: widget.config,
                logs: logs,
              ),
            ),
            ReviewBlockConfig.daysSinceBehavior => ReviewSectionCard(
              title: l10n.reviewDaysSinceTitle,
              icon: Icons.event_available_rounded,
              child: ReviewDaysSinceBehaviorCard(
                config: widget.config,
                logs: logs,
              ),
            ),
            ReviewBlockConfig.completenessSummary => ReviewSectionCard(
              title: l10n.reviewCompletenessTitle,
              icon: Icons.fact_check_outlined,
              child: ReviewCompletenessSummaryCard(
                selectedMonday: selectedMonday,
                config: widget.config,
                logs: logs,
                tension: tension,
              ),
            ),
            _ => ReviewSectionCard(
              title: l10n.tensionPatternsSection,
              child: ReviewPatternCard(
                selectedMonday: selectedMonday,
                dayStartHour: widget.config.cycle.startHour,
                allTension: tension,
                computeWeeklyHourlyAverages:
                    ReviewScreen.computeWeeklyHourlyAverages,
              ),
            ),
          };
        }

        final activeBlocks = widget.config.reviewLayout
            .where(
              (b) =>
                  !b.archived &&
                  (widget.config.showDissociationDiary ||
                      b.id != ReviewBlockConfig.dissociationSummary),
            )
            .toList();

        return ListView(
          padding: LogbookInsets.screen,
          children: [
            _weekSelector(l10n),
            if (widget.settingsBuilder != null)
              widget.settingsBuilder!(
                showInlineSettings,
                closeInlineSettings,
              ),
            if (!showInlineSettings) ...[
              for (final block in activeBlocks) ...[
                const SizedBox(height: LogbookGaps.section),
                buildBlock(block),
              ],
            ],
          ],
        );
      },
    );
  }

  Widget _weekSelector(AppLocalizations l10n) {
    return WeekSelector(
      date: _effectiveDate,
      dayStartHour: widget.config.cycle.startHour,
      weekStartDay: _weekStartDay,
      onChanged: (newDate) {
        if (widget.onDateChanged != null) {
          widget.onDateChanged!(newDate);
        } else {
          setState(() {
            selectedWeek = newDate;
          });
        }
      },
      onOpenSettings: widget.settingsBuilder != null
          ? toggleInlineSettings
          : null,
      settingsExpanded: showInlineSettings,
      trailingBoxChild: IconButton(
        tooltip: l10n.exportVectorPdfTooltip,
        onPressed: showInlineSettings ? null : exportReview,
        icon: Icon(
          Icons.picture_as_pdf_outlined,
          color: LogbookColors.mint,
        ),
      ),
    );
  }

}
