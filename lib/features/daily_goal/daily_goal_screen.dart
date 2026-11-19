import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../notifications/local_check_in_service.dart';
import '../shared/tab_notification_card.dart';

/// Weekly goals (*Tagesziel*) screen showing all 7 days of the selected week
/// with an inline goal input per day and a read-only achievement indicator.
class DailyGoalScreen extends StatefulWidget {
  const DailyGoalScreen({
    super.key,
    this.config,
    required this.database,
    required this.date,
    required this.onDateChanged,
    this.isActive = true,
    this.settingsBuilder,
  });

  final LogbookConfig? config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;
  final bool isActive;
  final Widget Function(bool expanded, VoidCallback onClose)? settingsBuilder;

  @override
  State<DailyGoalScreen> createState() => _DailyGoalScreenState();
}

class _DailyGoalScreenState extends State<DailyGoalScreen> {
  final Map<int, DailyProtocolLog> _logsByDayKey = {};
  final Map<int, TextEditingController> _controllers = {};
  final Map<int, Timer> _debounceTimers = {};
  bool _isLoading = true;
  bool _showSettings = false;

  DateTime get _selectedMonday {
    final d = DateTime(widget.date.year, widget.date.month, widget.date.day);
    return d.subtract(Duration(days: d.weekday - 1));
  }

  @override
  void initState() {
    super.initState();
    _loadWeek();
  }

  @override
  void didUpdateWidget(covariant DailyGoalScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldMonday = DateTime(
      oldWidget.date.year,
      oldWidget.date.month,
      oldWidget.date.day,
    ).subtract(Duration(days: oldWidget.date.weekday - 1));
    if (oldWidget.isActive && !widget.isActive && _showSettings) {
      _showSettings = false;
    }
    if (oldMonday != _selectedMonday ||
        (!oldWidget.isActive && widget.isActive)) {
      _loadWeek();
    }
  }

  @override
  void dispose() {
    for (final timer in _debounceTimers.values) {
      timer.cancel();
    }
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _loadWeek() async {
    final monday = _selectedMonday;
    setState(() => _isLoading = true);
    final allLogs = await widget.database.loadDailyLogs();
    if (!mounted || monday != _selectedMonday) return;

    final keys = [
      for (var i = 0; i < 7; i++) dayKeyFromDate(monday.add(Duration(days: i))),
    ];
    for (final k in keys) {
      final log = allLogs[k] ?? DailyProtocolLog(dayKey: k);
      _logsByDayKey[k] = log;
      final controller =
          _controllers.putIfAbsent(k, () => TextEditingController());
      if (controller.text != log.dailyGoal) {
        controller.text = log.dailyGoal;
      }
    }
    setState(() => _isLoading = false);
  }

  void _onGoalChanged(int dayKey, String text) {
    final base = _logsByDayKey[dayKey] ?? DailyProtocolLog(dayKey: dayKey);
    setState(() {
      _logsByDayKey[dayKey] = base.copyWith(dailyGoal: text);
    });
    _debounceTimers[dayKey]?.cancel();
    _debounceTimers[dayKey] = Timer(
      const Duration(milliseconds: 350),
      () async {
        final latest =
            await widget.database.loadDailyLog(dayKey) ??
            DailyProtocolLog(dayKey: dayKey);
        await widget.database.saveDailyLog(latest.copyWith(dailyGoal: text));
      },
    );
  }

  double _measureNeededRowHeight({
    required String text,
    required double fieldWidth,
    required TextDirection textDirection,
  }) {
    const style = TextStyle(fontSize: LogbookFontSizes.textMedium);
    final tp = TextPainter(
      text: TextSpan(text: text.isEmpty ? ' ' : text, style: style),
      textDirection: textDirection,
      maxLines: null,
    )..layout(maxWidth: math.max(60.0, fieldWidth - 24));
    // Text height + vertical input padding + breathing room
    return math.max(48.0, tp.height + 22.0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final monday = _selectedMonday;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final currentMonday = today.subtract(Duration(days: today.weekday - 1));
    final canAdvance = monday.isBefore(currentMonday);
    final sunday = monday.add(const Duration(days: 6));
    final weekdays = l10n.matrixWeekdays;
    final textDir = Directionality.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenPadding = LogbookInsets.screen;
        final cardPadding = LogbookInsets.card;
        final availableWidth = constraints.maxWidth - screenPadding.horizontal;
        final fieldWidth =
            availableWidth - cardPadding.horizontal - 48 - 34 - LogbookGaps.small * 2;

        // Reserve height for screen padding, week selector, gap, card padding + header, and 6 row gaps
        const selectorHeight = 56.0;
        const headerHeight = 28.0;
        final chromeHeight =
            screenPadding.vertical +
            selectorHeight +
            LogbookGaps.section +
            cardPadding.vertical +
            headerHeight +
            LogbookGaps.medium +
            LogbookGaps.small * 6 +
            4.0;
        final availableForRows =
            math.max(0.0, constraints.maxHeight - chromeHeight);

        final neededHeights = List<double>.generate(7, (i) {
          final k = dayKeyFromDate(monday.add(Duration(days: i)));
          final text = _controllers[k]?.text ?? _logsByDayKey[k]?.dailyGoal ?? '';
          return _measureNeededRowHeight(
            text: text,
            fieldWidth: fieldWidth,
            textDirection: textDir,
          );
        });
        final totalNeeded = neededHeights.fold<double>(0, (a, b) => a + b);
        final needsScroll =
            _showSettings ||
            !constraints.hasBoundedHeight ||
            totalNeeded > availableForRows;

        final rowHeights = needsScroll
            ? neededHeights
            : List<double>.generate(7, (i) {
                final extraPerRow = (availableForRows - totalNeeded) / 7;
                return neededHeights[i] + math.max(0.0, extraPerRow);
              });

        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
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
                    onPressed: _showSettings
                        ? null
                        : () => widget.onDateChanged(
                              monday.subtract(const Duration(days: 7)),
                            ),
                    icon: Icon(
                      Icons.chevron_left_rounded,
                      color: _showSettings
                          ? LogbookColors.muted.withValues(alpha: .4)
                          : LogbookColors.mint,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${monday.day}.${monday.month}. - ${sunday.day}.${sunday.month}.${sunday.year}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textMedium,
                      ),
                    ),
                  ),
                  if (canAdvance && !_showSettings)
                    Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          backgroundColor:
                              LogbookColors.aqua.withValues(alpha: .15),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(LogbookRadii.small),
                          ),
                        ),
                        onPressed: () => widget.onDateChanged(today),
                        child: Text(
                          l10n.jumpToToday,
                          style: TextStyle(
                            color: LogbookColors.aqua,
                            fontSize: LogbookFontSizes.textSmall,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  IconButton(
                    onPressed: (!_showSettings && canAdvance)
                        ? () {
                            final next = monday.add(const Duration(days: 7));
                            widget.onDateChanged(
                              next.isAfter(today) ? today : next,
                            );
                          }
                        : null,
                    icon: Icon(
                      Icons.chevron_right_rounded,
                      color: (!_showSettings && canAdvance)
                          ? LogbookColors.mint
                          : LogbookColors.muted.withValues(alpha: .4),
                    ),
                  ),
                  if (widget.config != null || widget.settingsBuilder != null)
                    IconButton(
                      tooltip: l10n.navSetup,
                      onPressed: () =>
                          setState(() => _showSettings = !_showSettings),
                      icon: Icon(
                        Icons.tune_rounded,
                        color: _showSettings
                            ? LogbookColors.aqua
                            : LogbookColors.muted,
                        size: 20,
                      ),
                    ),
                ],
              ),
            ),
            if (widget.config != null)
              TabNotificationCard(
                expanded: _showSettings,
                subtitle: l10n.goalNotificationsSubtitle,
                times: widget.config!.dailyGoalMorningTimes,
                defaultTime: const TimeOfDay(hour: 6, minute: 0),
                onSaveAndSchedule: (updated) async {
                  setState(
                    () => widget.config!.dailyGoalMorningTimes = updated,
                  );
                  await widget.database.saveConfig(widget.config!);
                  await LocalCheckInService.instance.initialize();
                  return LocalCheckInService.instance
                      .scheduleDailyGoalReminders(
                        morningTimes: updated,
                        l10n: l10n,
                      );
                },
              ),
            if (widget.settingsBuilder != null)
              widget.settingsBuilder!(
                _showSettings,
                () => setState(() => _showSettings = false),
              ),
            if (!_showSettings) ...[
              const SizedBox(height: LogbookGaps.section),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              Container(
                padding: LogbookInsets.card,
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
                        Icon(Icons.flag_rounded, color: LogbookColors.aqua),
                        const SizedBox(width: LogbookGaps.small),
                        Text(
                          l10n.dailyGoalHeader,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: LogbookFontSizes.textLarge,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: LogbookGaps.medium),
                    for (var i = 0; i < 7; i++) ...[
                      Builder(
                        builder: (context) {
                          final dayDate = monday.add(Duration(days: i));
                          final k = dayKeyFromDate(dayDate);
                          final isToday = dayDate == today;
                          final achieved = _logsByDayKey[k]?.dailyGoalAchieved;
                          final controller = _controllers.putIfAbsent(
                            k,
                            () => TextEditingController(
                              text: _logsByDayKey[k]?.dailyGoal ?? '',
                            ),
                          );
                          final rowHeight = rowHeights[i];

                          return SizedBox(
                            height: rowHeight,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(
                                  width: 48,
                                  alignment: Alignment.center,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isToday
                                        ? LogbookColors.aqua
                                            .withValues(alpha: .16)
                                        : LogbookColors.panel,
                                    borderRadius: BorderRadius.circular(
                                      LogbookRadii.small,
                                    ),
                                    border: Border.all(
                                      color: isToday
                                          ? LogbookColors.aqua
                                          : LogbookColors.panelLight,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        weekdays[i],
                                        style: TextStyle(
                                          color: isToday
                                              ? LogbookColors.aqua
                                              : LogbookColors.mint,
                                          fontWeight: FontWeight.w700,
                                          fontSize: LogbookFontSizes.textSmall,
                                        ),
                                      ),
                                      Text(
                                        '${dayDate.day.toString().padLeft(2, '0')}.${dayDate.month.toString().padLeft(2, '0')}',
                                        style: TextStyle(
                                          color: LogbookColors.muted,
                                          fontSize: LogbookFontSizes.textTiny,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: LogbookGaps.small),
                                Expanded(
                                  child: TextField(
                                    controller: controller,
                                    expands: true,
                                    maxLines: null,
                                    minLines: null,
                                    textAlignVertical: TextAlignVertical.top,
                                    style: const TextStyle(
                                      fontSize: LogbookFontSizes.textMedium,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: l10n.dailyGoalHint,
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      filled: true,
                                      fillColor: LogbookColors.panel,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          LogbookRadii.small,
                                        ),
                                        borderSide: BorderSide(
                                          color: LogbookColors.panelLight,
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          LogbookRadii.small,
                                        ),
                                        borderSide: BorderSide(
                                          color: LogbookColors.panelLight,
                                        ),
                                      ),
                                    ),
                                    onChanged: (text) => _onGoalChanged(k, text),
                                  ),
                                ),
                                const SizedBox(width: LogbookGaps.small),
                                Center(
                                  child: _GoalStatusBox(achieved: achieved),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      if (i < 6) const SizedBox(height: LogbookGaps.small),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );

        if (needsScroll || _showSettings) {
          return SingleChildScrollView(
            padding: screenPadding,
            child: content,
          );
        }
        return Padding(
          padding: screenPadding,
          child: content,
        );
      },
    );
  }
}

class _GoalStatusBox extends StatelessWidget {
  const _GoalStatusBox({required this.achieved});

  final bool? achieved;

  @override
  Widget build(BuildContext context) {
    final Color? color = achieved == null
        ? null
        : (achieved! ? LogbookColors.positiveGreen : LogbookColors.coral);

    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color != null
            ? color.withValues(alpha: .16)
            : LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.small),
        border: Border.all(
          color: color ?? LogbookColors.panelLight,
        ),
      ),
      child: achieved == null
          ? null
          : Icon(
              achieved! ? Icons.check_rounded : Icons.close_rounded,
              color: color,
              size: 20,
            ),
    );
  }
}
