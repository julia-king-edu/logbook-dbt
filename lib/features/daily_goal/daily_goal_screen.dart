import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../notifications/local_check_in_service.dart';
import '../shared/day_selector.dart';
import '../shared/goal_status_widgets.dart';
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
    this.closeSettingsSignal,
    this.settingsBuilder,
  });

  final LogbookConfig? config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;
  final bool isActive;
  final Listenable? closeSettingsSignal;
  final Widget Function(bool expanded, VoidCallback onClose)? settingsBuilder;

  @override
  State<DailyGoalScreen> createState() => _DailyGoalScreenState();
}

class _DailyGoalScreenState extends State<DailyGoalScreen> {
  final Map<int, DailyProtocolLog> _logsByDayKey = {};
  final Map<int, TextEditingController> _controllers = {};
  final Map<int, Timer> _debounceTimers = {};
  final List<TextEditingController> _weeklyControllers = List.generate(
    3,
    (_) => TextEditingController(),
  );
  List<WeeklyGoal> _weeklyGoals = List.generate(3, (_) => const WeeklyGoal());
  List<(int, WeeklyGoal)> _carryOverWeeklyGoals = [];
  int? _carryOverSundayKey;
  Timer? _weeklyDebounceTimer;
  bool _weeklyGoalsExpanded = true;
  bool _isLoading = true;
  bool _showSettings = false;
  final Set<int> _lockedWeeklyIndices = {};
  final Set<int> _lockedDailyDayKeys = {};
  bool _overrideUnlocked = false;

  bool get _hasAnyRuleLock =>
      _lockedWeeklyIndices.isNotEmpty || _lockedDailyDayKeys.isNotEmpty;

  bool get _isLockIconLocked => _hasAnyRuleLock && !_overrideUnlocked;

  bool _isWeeklyLocked(int index) =>
      !_overrideUnlocked && _lockedWeeklyIndices.contains(index);

  bool _isDailyLocked(int dayKey) =>
      !_overrideUnlocked && _lockedDailyDayKeys.contains(dayKey);

  DateTime get _selectedMonday {
    final d = DateTime(widget.date.year, widget.date.month, widget.date.day);
    return d.subtract(Duration(days: d.weekday - 1));
  }

  @override
  void initState() {
    super.initState();
    widget.closeSettingsSignal?.addListener(_handleCloseSettingsSignal);
    _loadWeek();
  }

  void _handleCloseSettingsSignal() {
    if (widget.isActive && _showSettings && mounted) {
      setState(() => _showSettings = false);
    }
  }

  @override
  void didUpdateWidget(covariant DailyGoalScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.closeSettingsSignal != widget.closeSettingsSignal) {
      oldWidget.closeSettingsSignal?.removeListener(_handleCloseSettingsSignal);
      widget.closeSettingsSignal?.addListener(_handleCloseSettingsSignal);
    }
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
    } else if (oldWidget.config?.goalsLockMode != widget.config?.goalsLockMode) {
      setState(_recomputeGoalLocks);
    }
  }

  @override
  void dispose() {
    widget.closeSettingsSignal?.removeListener(_handleCloseSettingsSignal);
    for (final timer in _debounceTimers.values) {
      timer.cancel();
    }
    _weeklyDebounceTimer?.cancel();
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    for (final controller in _weeklyControllers) {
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

    final sundayKey = keys.last;
    final storedWeekly = _logsByDayKey[sundayKey]?.weeklyGoals ?? const [];
    _weeklyGoals = List.generate(
      3,
      (i) => i < storedWeekly.length ? storedWeekly[i] : const WeeklyGoal(),
    );
    for (var i = 0; i < 3; i++) {
      if (_weeklyControllers[i].text != _weeklyGoals[i].text) {
        _weeklyControllers[i].text = _weeklyGoals[i].text;
      }
    }

    final prevSundayKey = dayKeyFromDate(monday.subtract(const Duration(days: 1)));
    final prevWeekly = allLogs[prevSundayKey]?.weeklyGoals ?? const [];
    final carryOver = <(int, WeeklyGoal)>[];
    for (var i = 0; i < prevWeekly.length && i < 3; i++) {
      final goal = prevWeekly[i];
      if (goal.text.trim().isNotEmpty && goal.status == null) {
        carryOver.add((i, goal));
      }
    }

    final today = currentCycleDate(widget.config?.cycle.startHour ?? 0);
    final currentMonday = today.subtract(Duration(days: today.weekday - 1));
    final isCurrentWeek = monday == currentMonday;
    final hasAnyWeeklyGoal = _weeklyGoals.any((g) => g.text.trim().isNotEmpty);

    setState(() {
      _carryOverSundayKey = prevSundayKey;
      _carryOverWeeklyGoals = carryOver;
      _weeklyGoalsExpanded = !(isCurrentWeek &&
          today.weekday != DateTime.monday &&
          hasAnyWeeklyGoal);
      _recomputeGoalLocks();
      _isLoading = false;
    });
  }

  void _recomputeGoalLocks() {
    _lockedWeeklyIndices.clear();
    _lockedDailyDayKeys.clear();
    _overrideUnlocked = false;

    final mode =
        widget.config?.goalsLockMode ?? LogbookConfig.goalsLockEmptyUnlocked;
    if (mode == LogbookConfig.goalsLockAllOff) return;

    final today = currentCycleDate(widget.config?.cycle.startHour ?? 0);
    final currentMonday = today.subtract(Duration(days: today.weekday - 1));
    final monday = _selectedMonday;
    final isCurrentWeek = monday == currentMonday;

    for (var i = 0; i < 3; i++) {
      final isEmpty = _weeklyGoals[i].text.trim().isEmpty;
      final locked = switch (mode) {
        LogbookConfig.goalsLockStrict => !isCurrentWeek,
        LogbookConfig.goalsLockEmptyUnlocked => !isCurrentWeek && !isEmpty,
        LogbookConfig.goalsLockPastWeeksOnly => !isCurrentWeek,
        LogbookConfig.goalsLockPastWeeksEmptyUnlocked =>
          !isCurrentWeek && !isEmpty,
        _ => false,
      };
      if (locked) _lockedWeeklyIndices.add(i);
    }

    for (var i = 0; i < 7; i++) {
      final dayDate = monday.add(Duration(days: i));
      final k = dayKeyFromDate(dayDate);
      final isPastDay = dayDate.isBefore(today);
      final isEmpty = (_logsByDayKey[k]?.dailyGoal ?? '').trim().isEmpty;
      final locked = switch (mode) {
        LogbookConfig.goalsLockStrict => isPastDay,
        LogbookConfig.goalsLockEmptyUnlocked => isPastDay && !isEmpty,
        LogbookConfig.goalsLockPastWeeksOnly => !isCurrentWeek,
        LogbookConfig.goalsLockPastWeeksEmptyUnlocked =>
          !isCurrentWeek && !isEmpty,
        _ => false,
      };
      if (locked) _lockedDailyDayKeys.add(k);
    }
  }

  void _onWeeklyGoalChanged(int index, String text) {
    final sundayKey = dayKeyFromDate(
      _selectedMonday.add(const Duration(days: 6)),
    );
    setState(() {
      _weeklyGoals[index] = _weeklyGoals[index].copyWith(text: text);
    });
    final snapshot = List<WeeklyGoal>.from(_weeklyGoals);
    _weeklyDebounceTimer?.cancel();
    _weeklyDebounceTimer = Timer(
      const Duration(milliseconds: 350),
      () async {
        final latest =
            await widget.database.loadDailyLog(sundayKey) ??
            DailyProtocolLog(dayKey: sundayKey);
        await widget.database.saveDailyLog(
          latest.copyWith(weeklyGoals: snapshot),
        );
      },
    );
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

  Widget _lockedGoalField(String raw) {
    final trimmed = raw.trim();
    final emptyText = AppLocalizations.of(context).notRecorded;
    return wrapLockedTextOpacity(
      enabled: true,
      child: LockedStripedBackground(
        borderRadius: LogbookRadii.small,
        child: TextFormField(
          key: ValueKey(
            'goal_locked_${dayKeyFromDate(_selectedMonday)}_${trimmed.hashCode}',
          ),
          initialValue: trimmed.isNotEmpty ? trimmed : emptyText,
          readOnly: true,
          enabled: false,
          minLines: 1,
          maxLines: null,
          style: TextStyle(
            fontSize: LogbookFontSizes.textMedium,
            color: trimmed.isNotEmpty
                ? Theme.of(context).colorScheme.onSurface
                : LogbookColors.muted,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            filled: true,
            fillColor: Colors.transparent,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              borderSide: BorderSide(color: LogbookColors.panelLight),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              borderSide: BorderSide(color: LogbookColors.panelLight),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final monday = _selectedMonday;
    final dayStartHour = widget.config?.cycle.startHour ?? 0;
    final today = currentCycleDate(dayStartHour);
    final weekdays = l10n.matrixWeekdays;

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        WeekSelector(
          date: widget.date,
          onChanged: widget.onDateChanged,
          dayStartHour: dayStartHour,
          settingsExpanded: _showSettings,
          isLocked: _isLockIconLocked,
          canToggleLock: _hasAnyRuleLock,
          onToggleLock: () =>
              setState(() => _overrideUnlocked = !_overrideUnlocked),
          onOpenSettings: (widget.config != null || widget.settingsBuilder != null)
              ? () => setState(() => _showSettings = !_showSettings)
              : null,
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
            else ...[
              if (_carryOverWeeklyGoals.isNotEmpty) ...[
                Container(
                  padding: LogbookInsets.cardTight,
                  decoration: BoxDecoration(
                    color: LogbookColors.deepTeal,
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    border: Border.all(color: LogbookColors.panelLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.lastWeekGoalsTitle,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textLarge,
                        ),
                      ),
                      const SizedBox(height: LogbookGaps.small),
                      for (var idx = 0;
                          idx < _carryOverWeeklyGoals.length;
                          idx++)
                        Row(
                          children: [
                            Icon(
                              Icons.track_changes_rounded,
                              color: LogbookColors.aqua,
                              size: 20,
                            ),
                            const SizedBox(width: LogbookGaps.small),
                            Expanded(
                              child: GoalStatusSelector(
                                title: _carryOverWeeklyGoals[idx].$2.text.trim(),
                                value: _carryOverWeeklyGoals[idx].$2.status,
                                onChanged: (status) async {
                                  final (goalIndex, goal) =
                                      _carryOverWeeklyGoals[idx];
                                  setState(() {
                                    _carryOverWeeklyGoals[idx] = (
                                      goalIndex,
                                      goal.copyWith(status: status),
                                    );
                                  });
                                  final sundayKey = _carryOverSundayKey;
                                  if (sundayKey == null) return;
                                  final prevLog =
                                      await widget.database.loadDailyLog(
                                            sundayKey,
                                          ) ??
                                          DailyProtocolLog(dayKey: sundayKey);
                                  final updated = List<WeeklyGoal>.generate(
                                    3,
                                    (i) => i < prevLog.weeklyGoals.length
                                        ? prevLog.weeklyGoals[i]
                                        : const WeeklyGoal(),
                                  );
                                  updated[goalIndex] =
                                      updated[goalIndex].copyWith(status: status);
                                  await widget.database.saveDailyLog(
                                    prevLog.copyWith(weeklyGoals: updated),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: LogbookGaps.section),
              ],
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
                    InkWell(
                      onTap: () => setState(
                        () => _weeklyGoalsExpanded = !_weeklyGoalsExpanded,
                      ),
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                      child: Row(
                        children: [
                          Icon(
                            Icons.track_changes_rounded,
                            color: LogbookColors.aqua,
                          ),
                          const SizedBox(width: LogbookGaps.small),
                          Expanded(
                            child: Text(
                              l10n.weeklyGoalHeader,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: LogbookFontSizes.textLarge,
                              ),
                            ),
                          ),
                          Icon(
                            _weeklyGoalsExpanded
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: LogbookColors.muted,
                          ),
                        ],
                      ),
                    ),
                    if (_weeklyGoalsExpanded) ...[
                      const SizedBox(height: LogbookGaps.medium),
                      for (var i = 0; i < 3; i++) ...[
                        Builder(
                          builder: (context) {
                            final locked = _isWeeklyLocked(i);
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 48,
                                  height: 34,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(
                                      LogbookRadii.small,
                                    ),
                                    border: Border.all(
                                      color: Colors.transparent,
                                    ),
                                  ),
                                  child: Text(
                                    '${i + 1}',
                                    style: TextStyle(
                                      color: LogbookColors.mint,
                                      fontWeight: FontWeight.w700,
                                      fontSize: LogbookFontSizes.textMedium,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: LogbookGaps.small),
                                Expanded(
                                  child: locked
                                      ? _lockedGoalField(_weeklyGoals[i].text)
                                      : TextField(
                                          controller: _weeklyControllers[i],
                                          minLines: 1,
                                          maxLines: null,
                                          style: const TextStyle(
                                            fontSize:
                                                LogbookFontSizes.textMedium,
                                          ),
                                          decoration: InputDecoration(
                                            hintText: l10n.weeklyGoalHint(i + 1),
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 10,
                                            ),
                                            filled: true,
                                            fillColor:
                                                LogbookColors.editableFieldFill,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                LogbookRadii.small,
                                              ),
                                              borderSide: BorderSide(
                                                color: LogbookColors.panelLight,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                LogbookRadii.small,
                                              ),
                                              borderSide: BorderSide(
                                                color: LogbookColors.panelLight,
                                              ),
                                            ),
                                          ),
                                          onChanged: (text) =>
                                              _onWeeklyGoalChanged(i, text),
                                        ),
                                ),
                                const SizedBox(width: LogbookGaps.small),
                                GoalStatusBadge(status: _weeklyGoals[i].status),
                              ],
                            );
                          },
                        ),
                        if (i < 2) const SizedBox(height: LogbookGaps.small),
                      ],
                    ],
                  ],
                ),
              ),
              const SizedBox(height: LogbookGaps.section),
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
                          final locked = _isDailyLocked(k);
                          final goalStatus =
                              _logsByDayKey[k]?.effectiveDailyGoalStatus;
                          final controller = _controllers.putIfAbsent(
                            k,
                            () => TextEditingController(
                              text: _logsByDayKey[k]?.dailyGoal ?? '',
                            ),
                          );
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 48,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(
                                    LogbookRadii.small,
                                  ),
                                  border: Border.all(
                                    color: Colors.transparent,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      weekdays[i],
                                      style: TextStyle(
                                        color: isToday
                                            ? LogbookColors.aqua
                                            : LogbookColors.mint,
                                        fontWeight: FontWeight.w700,
                                        fontSize: LogbookFontSizes.textSmall,
                                        height: 1.15,
                                      ),
                                    ),
                                    Text(
                                      '${dayDate.day.toString().padLeft(2, '0')}.${dayDate.month.toString().padLeft(2, '0')}',
                                      style: TextStyle(
                                        color: LogbookColors.muted,
                                        fontSize: LogbookFontSizes.textTiny,
                                        height: 1.15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: LogbookGaps.small),
                                Expanded(
                                  child: locked
                                      ? _lockedGoalField(
                                          _logsByDayKey[k]?.dailyGoal ?? '',
                                        )
                                      : TextField(
                                          controller: controller,
                                          minLines: 1,
                                          maxLines: null,
                                          style: const TextStyle(
                                            fontSize:
                                                LogbookFontSizes.textMedium,
                                          ),
                                          decoration: InputDecoration(
                                            hintText: l10n.dailyGoalHint(
                                              l10n.formatWeekday(
                                                dayDate.weekday,
                                              ),
                                            ),
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 10,
                                            ),
                                            filled: true,
                                            fillColor:
                                                LogbookColors.editableFieldFill,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                LogbookRadii.small,
                                              ),
                                              borderSide: BorderSide(
                                                color: LogbookColors.panelLight,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                LogbookRadii.small,
                                              ),
                                              borderSide: BorderSide(
                                                color: LogbookColors.panelLight,
                                              ),
                                            ),
                                          ),
                                          onChanged: (text) =>
                                              _onGoalChanged(k, text),
                                        ),
                                ),
                              const SizedBox(width: LogbookGaps.small),
                              GoalStatusBadge(status: goalStatus),
                            ],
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
        ],
    );
  }
}
