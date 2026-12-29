import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/slider_polarity.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_extras.dart';
import '../crisis/emergency_skill_kit.dart';
import '../notifications/local_check_in_service.dart';
import '../shared/day_selector.dart';
import '../shared/goal_status_widgets.dart';
import '../shared/tab_notification_card.dart';
import '../shared/tab_settings_card.dart';
import 'widgets/protocol_controls.dart';
import 'widgets/protocol_custom_field.dart';

/// Daily DBT protocol (*Wochenprotokoll*) form with collapsible progress-badged
/// sections, custom metrics, and suicidal-ideation safety triggers.
class DailyProtocolScreen extends StatefulWidget {
  const DailyProtocolScreen({
    super.key,
    required this.config,
    required this.database,
    required this.date,
    required this.onDateChanged,
    this.isActive = true,
    this.closeSettingsSignal,
    this.settingsBuilder,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;
  final bool isActive;
  final Listenable? closeSettingsSignal;
  final Widget Function(bool expanded, VoidCallback onClose)? settingsBuilder;

  @override
  State<DailyProtocolScreen> createState() => _DailyProtocolScreenState();
}

class _DailyProtocolScreenState extends State<DailyProtocolScreen>
    with TabInlineSettingsMixin<DailyProtocolScreen> {
  DailyProtocolLog currentLog = const DailyProtocolLog(dayKey: 0);
  bool isLoading = true;
  bool _canToggleLock = false;
  bool _isLocked = false;

  @override
  bool get isTabActive => widget.isActive;

  @override
  Listenable? get closeSettingsSignal => widget.closeSettingsSignal;

  bool get _isViewingToday {
    final today = currentCycleDate(widget.config.cycle.startHour);
    return widget.date.year == today.year &&
        widget.date.month == today.month &&
        widget.date.day == today.day;
  }

  void _resetLockState() {
    final defaultLocked = !_isViewingToday &&
        widget.config.logLockMode == LogbookConfig.logLockPastDays;
    _canToggleLock = defaultLocked;
    _isLocked = defaultLocked;
  }

  // Controllers for free text fields
  final pleasantController = TextEditingController();
  final difficultController = TextEditingController();
  final selfEfficacyController = TextEditingController();
  final fluidController = TextEditingController();
  final Map<String, TextEditingController> _customNumberControllers = {};
  Map<int, DailyProtocolLog> _weekLogsForSunday = {};

  Timer? _debounceSave;

  int get _weekStartDay => widget.config.weekStartDay;
  bool get _isLastDayOfWeek =>
      widget.date.weekday == weekEndWeekdayFor(_weekStartDay);

  int get dayKey => dayKeyFromDate(widget.date);

  @override
  void initState() {
    super.initState();
    _loadLog();
  }

  @override
  void didUpdateWidget(covariant DailyProtocolScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.date != widget.date ||
        oldWidget.config.weekStartDay != widget.config.weekStartDay ||
        (!oldWidget.isActive && widget.isActive)) {
      _loadLog();
    } else if (oldWidget.config.logLockMode != widget.config.logLockMode) {
      setState(_resetLockState);
    }
  }

  @override
  void dispose() {
    _debounceSave?.cancel();
    pleasantController.dispose();
    difficultController.dispose();
    selfEfficacyController.dispose();
    fluidController.dispose();
    for (final c in _customNumberControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _loadLog() async {
    final requestedDayKey = dayKey;
    final log = await widget.database.loadDailyLog(
      requestedDayKey,
      weekStartDay: _weekStartDay,
    );
    Map<int, DailyProtocolLog> weekLogs = {};
    if (_isLastDayOfWeek) {
      weekLogs = await widget.database.loadDailyLogs(
        weekStartDay: _weekStartDay,
      );
    }
    if (!mounted || requestedDayKey != dayKey) return;

    final loaded = log ?? DailyProtocolLog(dayKey: requestedDayKey);
    setState(() {
      currentLog = loaded;
      _weekLogsForSunday = weekLogs;
      pleasantController.text = loaded.pleasantEvents;
      difficultController.text = loaded.difficultEvents;
      selfEfficacyController.text = loaded.selfEfficacyMoment;
      fluidController.text = (loaded.fluidIntakeMl > 0 ||
              loaded.customValues['_fluid_set'] == true)
          ? '${loaded.fluidIntakeMl}'
          : '';
      for (final entry in _customNumberControllers.entries) {
        entry.value.text = loaded.customValues[entry.key]?.toString() ?? '';
      }
      _resetLockState();
      isLoading = false;
    });
  }

  Future<void> _saveLog() async {
    _debounceSave?.cancel();
    await widget.database.saveDailyLog(
      currentLog,
      weekStartDay: _weekStartDay,
    );
  }

  void _debouncedSave() {
    _debounceSave?.cancel();
    _debounceSave = Timer(const Duration(milliseconds: 300), () {
      widget.database.saveDailyLog(
        currentLog,
        weekStartDay: _weekStartDay,
      );
    });
  }

  void _update(DailyProtocolLog Function(DailyProtocolLog prev) updateFn) {
    setState(() {
      currentLog = updateFn(currentLog);
    });
    _saveLog();
  }

  Future<void> _updateSuicidalIdeation(int? score) async {
    _update((prev) => prev.copyWith(suicidalIdeation: score));
    if (!mounted) return;
    if (score != null && score >= 4) {
      final l10n = AppLocalizations.of(context);
      await showEmergencySkillKit(
        context,
        showContacts: widget.config.showCrisisContacts,
        config: widget.config,
        database: widget.database,
        reason: l10n.suicidalIdeationWarning(score),
      );
    }
  }

  Color _suicidalIdeationColor(int score) {
    if (score == 0) return LogbookColors.positiveGreen;
    if (score <= 2) return LogbookColors.aqua;
    if (score == 3) return LogbookColors.amber;
    return LogbookColors.coral;
  }

  bool _isItemEnabled(String id) {
    final item = widget.config.layoutItems.where((e) => e.id == id).firstOrNull;
    return item == null || item.enabled;
  }

  Object? _storageValueForGoalStatus(GoalStatus? status) => switch (status) {
    GoalStatus.achieved => true,
    GoalStatus.partial => 'partial',
    GoalStatus.notAchieved => false,
    null => null,
  };

  bool get isPastDay {
    final today = currentCycleDate(widget.config.cycle.startHour);
    final itemDate =
        DateTime(widget.date.year, widget.date.month, widget.date.day);
    return itemDate.isBefore(today);
  }

  List<String> get displayedTargetBehaviors {
    final list = <String>[...widget.config.targetBehaviors];
    if (isPastDay) {
      for (final b in widget.config.archivedTargetBehaviors) {
        final data = currentLog.problemBehaviorsData[b];
        if (data is Map && (data['urge'] != null || data['action'] != null)) {
          if (!list.contains(b)) list.add(b);
        }
      }
    }
    return list;
  }

  List<String> get displayedSkills {
    final list = <String>[...widget.config.skills];
    if (isPastDay) {
      for (final s in widget.config.archivedSkills) {
        final data = currentLog.newWaysData[s];
        if (data is Map && (data['thought'] != null || data['tried'] != null)) {
          if (!list.contains(s)) list.add(s);
        }
      }
    }
    return list;
  }

  List<LogItemConfig> _activeItemsForSection(String section) =>
      widget.config.layoutItems
          .where((e) => e.section == section && !e.archived && e.enabled)
          .toList();

  List<LogItemConfig> _customItemsForSection(String section) {
    return widget.config.layoutItems
        .where((e) {
          if (e.section != section) return false;
          final isDefault =
              LogItemConfig.defaultLayout().any((def) => def.id == e.id);
          if (isDefault) return false;
          if (e.archived) {
            return isPastDay && currentLog.customValues[e.id] != null;
          }
          return e.enabled;
        })
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(color: LogbookColors.aqua),
      );
    }

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        DaySelector(
          date: widget.date,
          onChanged: widget.onDateChanged,
          dayStartHour: widget.config.cycle.startHour,
          onOpenSettings: toggleInlineSettings,
          settingsExpanded: showInlineSettings,
          isLocked: _isLocked,
          canToggleLock: _canToggleLock,
          onToggleLock: () => setState(() => _isLocked = !_isLocked),
        ),
        TabNotificationCard(
          expanded: showInlineSettings,
          subtitle: l10n.logNotificationsSubtitle,
          times: widget.config.checkInTimes,
          defaultTime: const TimeOfDay(hour: 20, minute: 0),
          onSaveAndSchedule: (updated) async {
            setState(() => widget.config.checkInTimes = updated);
            await widget.database.saveConfig(widget.config);
            await LocalCheckInService.instance.initialize();
            return LocalCheckInService.instance
                .scheduleDailyCheckIns(updated, l10n: l10n);
          },
        ),
        if (widget.settingsBuilder != null)
          widget.settingsBuilder!(
            showInlineSettings,
            closeInlineSettings,
          ),
        if (!showInlineSettings) ...[
          const SizedBox(height: LogbookGaps.section),

        // 0. Tagesziel evaluation
        _buildDailyGoalCard(l10n),
        for (final sectionKey in widget.config.logSectionOrder) ...[
          const SizedBox(height: LogbookGaps.section),
          switch (sectionKey) {
            'whatHappened' => _buildSectionOne(l10n),
            'symptoms' => _buildSectionTwo(l10n),
            'newWays' => _buildSectionThree(l10n),
            'problemBehavior' => _buildSectionFour(l10n),
            'dailyProtocol' => _buildSectionFive(l10n),
            _ => const SizedBox.shrink(),
          },
        ],
        ],
      ],
    );
  }

  Widget _buildDailyGoalCard(AppLocalizations l10n) {
    final goalText = currentLog.dailyGoal.trim();
    final hasGoal = goalText.isNotEmpty;
    final isSunday = _isLastDayOfWeek;
    final activeWeeklyGoals = <(int, WeeklyGoal)>[
      if (isSunday)
        for (var i = 0; i < currentLog.weeklyGoals.length && i < 3; i++)
          if (currentLog.weeklyGoals[i].text.trim().isNotEmpty)
            (i, currentLog.weeklyGoals[i]),
    ];

    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                Icons.flag_rounded,
                color: LogbookColors.aqua,
                size: 20,
              ),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: AbsorbPointer(
                  absorbing: _isLocked,
                  child: GoalStatusSelector(
                    title: hasGoal ? goalText : l10n.dailyGoalNotSet,
                    value: hasGoal ? currentLog.effectiveDailyGoalStatus : null,
                    enabled: hasGoal && !_isLocked,
                    titleStyle: hasGoal
                        ? null
                        : TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textMedium,
                            fontStyle: FontStyle.italic,
                          ),
                    onChanged: (status) => _update(
                      (p) => p.copyWith(
                        dailyGoalStatus: status,
                        dailyGoalAchieved: switch (status) {
                          GoalStatus.achieved => true,
                          GoalStatus.notAchieved => false,
                          GoalStatus.partial || null => null,
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (activeWeeklyGoals.isNotEmpty) ...[
            Divider(color: LogbookColors.panelLight, height: 12),
            for (final (index, weeklyGoal) in activeWeeklyGoals)
              Row(
                children: [
                  Icon(
                    Icons.track_changes_rounded,
                    color: LogbookColors.aqua,
                    size: 20,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: AbsorbPointer(
                      absorbing: _isLocked,
                      child: GoalStatusSelector(
                        title: weeklyGoal.text.trim(),
                        value: weeklyGoal.status,
                        enabled: !_isLocked,
                        onChanged: (status) => _update((p) {
                          final updated = List<WeeklyGoal>.generate(
                            3,
                            (i) => i < p.weeklyGoals.length
                                ? p.weeklyGoals[i]
                                : const WeeklyGoal(),
                          );
                          updated[index] =
                              updated[index].copyWith(status: status);
                          return p.copyWith(weeklyGoals: updated);
                        }),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 1: What happened?
  // ==========================================
  Widget _lockedReadOnlyValue(String raw, {TextAlign textAlign = TextAlign.start}) =>
      ProtocolLockedReadOnlyValue(
        dayKey: currentLog.dayKey,
        raw: raw,
        textAlign: textAlign,
      );

  Widget _buildSectionOne(AppLocalizations l10n) {
    final items = _activeItemsForSection('whatHappened');
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget buildItem(LogItemConfig item) {
      switch (item.id) {
        case 'pleasant_events':
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.pleasantEventsLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: LogbookGaps.tiny),
              if (_isLocked)
                _lockedReadOnlyValue(currentLog.pleasantEvents)
              else
                TextField(
                  controller: pleasantController,
                  minLines: 1,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  style: const TextStyle(
                    fontSize: LogbookFontSizes.textMedium,
                    height: 1.35,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.pleasantEventsHint,
                    hintStyle: TextStyle(
                      color: LogbookColors.muted.withValues(
                        alpha: kHintTextOpacity,
                      ),
                      fontSize: LogbookFontSizes.textSmall,
                      fontStyle: FontStyle.italic,
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    filled: true,
                    fillColor: LogbookColors.editableFieldFill,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      borderSide: BorderSide(color: LogbookColors.panelLight),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      borderSide: BorderSide(color: LogbookColors.panelLight),
                    ),
                  ),
                  onChanged: (text) {
                    setState(() {
                      currentLog = currentLog.copyWith(pleasantEvents: text);
                    });
                    _debouncedSave();
                  },
                ),
            ],
          );
        case 'difficult_events':
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.difficultEventsLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: LogbookGaps.tiny),
              if (_isLocked)
                _lockedReadOnlyValue(currentLog.difficultEvents)
              else
                TextField(
                  controller: difficultController,
                  minLines: 1,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  style: const TextStyle(
                    fontSize: LogbookFontSizes.textMedium,
                    height: 1.35,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.difficultEventsHint,
                    hintStyle: TextStyle(
                      color: LogbookColors.muted.withValues(
                        alpha: kHintTextOpacity,
                      ),
                      fontSize: LogbookFontSizes.textSmall,
                      fontStyle: FontStyle.italic,
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    filled: true,
                    fillColor: LogbookColors.editableFieldFill,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      borderSide: BorderSide(color: LogbookColors.panelLight),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      borderSide: BorderSide(color: LogbookColors.panelLight),
                    ),
                  ),
                  onChanged: (text) {
                    setState(() {
                      currentLog = currentLog.copyWith(difficultEvents: text);
                    });
                    _debouncedSave();
                  },
                ),
            ],
          );
        case 'self_efficacy':
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.selfEfficacyLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: LogbookGaps.tiny),
              if (_isLocked)
                _lockedReadOnlyValue(currentLog.selfEfficacyMoment)
              else
                TextField(
                  controller: selfEfficacyController,
                  minLines: 1,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  style: const TextStyle(
                    fontSize: LogbookFontSizes.textMedium,
                    height: 1.35,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.selfEfficacyHint,
                    hintStyle: TextStyle(
                      color: LogbookColors.muted.withValues(
                        alpha: kHintTextOpacity,
                      ),
                      fontSize: LogbookFontSizes.textSmall,
                      fontStyle: FontStyle.italic,
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    filled: true,
                    fillColor: LogbookColors.editableFieldFill,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      borderSide: BorderSide(color: LogbookColors.panelLight),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      borderSide: BorderSide(color: LogbookColors.panelLight),
                    ),
                  ),
                  onChanged: (text) {
                    setState(() {
                      currentLog =
                          currentLog.copyWith(selfEfficacyMoment: text);
                    });
                    _debouncedSave();
                  },
                ),
            ],
          );
        default:
          return _buildCustomFieldWidget(item, l10n);
      }
    }

    return _sectionCard(
      title: l10n.whatHappenedHeader,
      icon: Icons.event_note_outlined,
      badge: _sectionBadge('whatHappened'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            buildItem(items[i]),
            if (_isLastDayOfWeek &&
                items[i].type == LogItemType.text)
              _buildSundayWeeklyHighlightPicker(items[i], l10n),
            if (i < items.length - 1) const SizedBox(height: LogbookGaps.medium),
          ],
        ],
      ),
    );
  }

  Widget _buildSundayWeeklyHighlightPicker(
    LogItemConfig item,
    AppLocalizations l10n,
  ) {
    final label = switch (item.id) {
      'pleasant_events' => l10n.mostPleasantWeekLabel,
      'difficult_events' => l10n.mostUnpleasantWeekLabel,
      'self_efficacy' => l10n.mostSelfEfficaciousWeekLabel,
      _ => item.weeklyTitle.trim().isNotEmpty
          ? item.weeklyTitle.trim()
          : l10n.weeklyHighlightFor(item.localizedTitle(l10n)),
    };

    String dailyTextFor(DailyProtocolLog log) => switch (item.id) {
      'pleasant_events' => log.pleasantEvents.trim(),
      'difficult_events' => log.difficultEvents.trim(),
      'self_efficacy' => log.selfEfficacyMoment.trim(),
      _ => (log.customValues[item.id] as String? ?? '').trim(),
    };

    final weekdays = l10n.matrixWeekdaysFor(weekStartDay: _weekStartDay);
    final monday = weekStartFor(widget.date, weekStartDay: _weekStartDay);
    final options = <(int, String, String)>[];
    for (var d = 0; d < 7; d++) {
      final k = dayKeyFromDate(monday.add(Duration(days: d)));
      final log = k == dayKey ? currentLog : _weekLogsForSunday[k];
      if (log == null) continue;
      final t = dailyTextFor(log);
      if (t.isNotEmpty) {
        options.add((k, weekdays[d], t));
      }
    }

    if (options.isEmpty) {
      return const SizedBox.shrink();
    }

    final storedDayKey =
        (currentLog.customValues['_weekly_day_${item.id}'] as num?)?.toInt();
    int? selectedDayKey;
    if (storedDayKey != null && options.any((o) => o.$1 == storedDayKey)) {
      selectedDayKey = storedDayKey;
    } else {
      final legacyText = switch (item.id) {
        'pleasant_events' => currentLog.mostPleasantWeekly.trim(),
        'difficult_events' => currentLog.mostUnpleasantWeekly.trim(),
        _ =>
          (currentLog.customValues['_weekly_${item.id}'] as String? ?? '').trim(),
      };
      if (legacyText.isNotEmpty) {
        selectedDayKey = options
            .where((o) => o.$3 == legacyText)
            .map((o) => o.$1)
            .firstOrNull;
      }
    }

    final selectedOption = selectedDayKey != null
        ? options.where((o) => o.$1 == selectedDayKey).firstOrNull
        : null;

    return Padding(
      padding: const EdgeInsets.only(top: LogbookGaps.small),
      child: Container(
        padding: const EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: item.id == 'difficult_events'
                  ? LogbookColors.coral.withValues(alpha: 0.6)
                  : LogbookColors.aqua.withValues(alpha: 0.6),
              width: 2,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: LogbookFontSizes.textSmall,
                color: LogbookColors.muted,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            if (_isLocked)
              _lockedReadOnlyValue(
                selectedOption != null
                    ? '(${selectedOption.$2}) ${selectedOption.$3}'
                    : '',
              )
            else
              DropdownButtonFormField<int>(
                isExpanded: true,
                dropdownColor: LogbookColors.panel,
                hint: Text(
                  l10n.selectFromWeek,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
                initialValue: selectedDayKey,
                items: [
                  for (final opt in options)
                    DropdownMenuItem<int>(
                      value: opt.$1,
                      child: Text(
                        '(${opt.$2}) ${opt.$3}',
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ),
                ],
                onChanged: (chosenKey) {
                  if (chosenKey == null) return;
                  final chosenText = options
                      .where((o) => o.$1 == chosenKey)
                      .map((o) => o.$3)
                      .firstOrNull ??
                      '';
                  _update((p) {
                    final map = Map<String, dynamic>.from(p.customValues);
                    map['_weekly_day_${item.id}'] = chosenKey;
                    if (item.id == 'pleasant_events') {
                      return p.copyWith(
                        mostPleasantWeekly: chosenText,
                        customValues: map,
                      );
                    }
                    if (item.id == 'difficult_events') {
                      return p.copyWith(
                        mostUnpleasantWeekly: chosenText,
                        customValues: map,
                      );
                    }
                    map['_weekly_${item.id}'] = chosenText;
                    return p.copyWith(customValues: map);
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // SECTION 2: Symptome
  // ==========================================
  Widget _buildSectionTwo(AppLocalizations l10n) {
    final items = _activeItemsForSection('symptoms');
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget buildItem(LogItemConfig item) {
      switch (item.id) {
        case 'distress':
          return _sliderItem(
            title: l10n.distressLabel,
            subtitle: l10n.distressScale,
            value: currentLog.distress,
            max: 5,
            polarity: SliderPolarity.negative,
            onChanged: (v) => _update((p) => p.copyWith(distress: v)),
          );
        case 'self_compassion':
          return _sliderItem(
            title: l10n.selfCompassionLabel,
            subtitle: l10n.distressScale,
            value: currentLog.selfCompassion,
            max: 5,
            polarity: SliderPolarity.positive,
            onChanged: (v) => _update((p) => p.copyWith(selfCompassion: v)),
          );
        case 'suicidal_ideation':
          return _sliderItem(
            title: l10n.suicidalIdeationLabel,
            subtitle:
                '${l10n.suicidalIdeationLevel(0)} – ${l10n.suicidalIdeationLevel(6)}',
            value: currentLog.suicidalIdeation,
            max: 6,
            polarity: SliderPolarity.negative,
            customColor: currentLog.suicidalIdeation != null
                ? _suicidalIdeationColor(currentLog.suicidalIdeation!)
                : null,
            activeLabel: currentLog.suicidalIdeation != null
                ? l10n
                    .suicidalIdeationLevel(currentLog.suicidalIdeation!)
                    .replaceFirst('${currentLog.suicidalIdeation} = ', '')
                : null,
            onChanged: _updateSuicidalIdeation,
          );
        case 'dissociation':
          return _sliderItem(
            title: l10n.dissociationLabel,
            subtitle: l10n.dissociationScale,
            value: currentLog.dissociation,
            max: 5,
            polarity: SliderPolarity.negative,
            onChanged: (v) => _update((p) => p.copyWith(dissociation: v)),
          );
        case 'sleep_quality':
          return _sliderItem(
            title: l10n.sleepQualityLabel,
            subtitle: l10n.sleepQualityScale,
            value: currentLog.sleepQuality,
            max: 5,
            polarity: SliderPolarity.positive,
            onChanged: (v) => _update((p) => p.copyWith(sleepQuality: v)),
          );
        default:
          return _buildCustomFieldWidget(item, l10n);
      }
    }

    return _sectionCard(
      title: l10n.symptomsHeader,
      icon: Icons.monitor_heart_outlined,
      badge: _sectionBadge('symptoms'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0 && !_isBuiltInSlider(items[i - 1].id))
              const SizedBox(height: LogbookGaps.medium),
            buildItem(items[i]),
          ],
        ],
      ),
    );
  }

  bool _isBuiltInSlider(String id) => const {
    'distress',
    'self_compassion',
    'suicidal_ideation',
    'dissociation',
    'sleep_quality',
    'skills_applied',
    'therapy_trust',
    'pleasant_activities',
    'exercise',
  }.contains(id);

  // ==========================================
  // SECTION 3: Neue Wege
  // ==========================================
  Widget _buildSectionThree(AppLocalizations l10n) {
    final items = _activeItemsForSection('newWays');
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget buildItem(LogItemConfig item) {
      switch (item.id) {
        case 'new_ways_group':
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final skill in displayedSkills) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: LogbookPaddings.padSmall),
                  padding: LogbookInsets.cardTight,
                  decoration: BoxDecoration(
                    color: LogbookColors.panel,
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    border: Border.all(color: LogbookColors.panelLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline_rounded,
                            size: 18,
                            color: LogbookColors.aqua,
                          ),
                          const SizedBox(width: LogbookGaps.small),
                          Expanded(
                            child: Text(
                              skill,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: LogbookFontSizes.textMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: LogbookColors.panelLight,
                        height: LogbookGaps.medium,
                      ),
                      GoalStatusSelector(
                        title: l10n.thoughtOfIt,
                        enabled: !_isLocked,
                        value: GoalStatus.fromValue(
                          (currentLog.newWaysData[skill]
                              as Map<String, dynamic>?)?['thought'],
                        ),
                        allowPartial:
                            widget.config.partialThoughtSkills.contains(skill),
                        interpretation: 'positive',
                        onChanged: (status) {
                          final map = Map<String, dynamic>.from(
                            currentLog.newWaysData,
                          );
                          final itemMap = Map<String, dynamic>.from(
                            (map[skill] as Map?) ?? {},
                          );
                          final stored = _storageValueForGoalStatus(status);
                          if (stored == null) {
                            itemMap.remove('thought');
                          } else {
                            itemMap['thought'] = stored;
                          }
                          map[skill] = itemMap;
                          _update((p) => p.copyWith(newWaysData: map));
                        },
                      ),
                      const SizedBox(height: LogbookGaps.tiny),
                      _inlineSliderItem(
                        title: l10n.triedIt,
                        subtitle: l10n.triedItScale,
                        value: ((currentLog.newWaysData[skill]
                                        as Map<String, dynamic>?)?['tried']
                                    as num?)
                                ?.toInt(),
                        max: 5,
                        polarity: SliderPolarity.positive,
                        onChanged: (val) {
                          final map = Map<String, dynamic>.from(
                            currentLog.newWaysData,
                          );
                          final itemMap = Map<String, dynamic>.from(
                            (map[skill] as Map?) ?? {},
                          );
                          if (val == null) {
                            itemMap.remove('tried');
                          } else {
                            itemMap['tried'] = val;
                          }
                          map[skill] = itemMap;
                          _update((p) => p.copyWith(newWaysData: map));
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        case 'skills_applied':
          return _sliderItem(
            title: l10n.skillsAppliedLabel,
            subtitle: l10n.triedItScale,
            value: currentLog.skillsApplied,
            max: 5,
            polarity: SliderPolarity.positive,
            onChanged: (v) => _update((p) => p.copyWith(skillsApplied: v)),
          );
        case 'therapy_trust':
          return _sliderItem(
            title: l10n.therapyTrustLabel,
            subtitle: l10n.therapyTrustScale,
            value: currentLog.therapyTrust,
            max: 5,
            polarity: SliderPolarity.positive,
            onChanged: (v) => _update((p) => p.copyWith(therapyTrust: v)),
          );
        default:
          return _buildCustomFieldWidget(item, l10n);
      }
    }

    return _sectionCard(
      title: l10n.newWaysHeader,
      icon: Icons.auto_awesome_outlined,
      badge: _sectionBadge('newWays'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0 && !_isBuiltInSlider(items[i - 1].id))
              const SizedBox(height: LogbookGaps.medium),
            buildItem(items[i]),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 4: Problemverhalten
  // ==========================================
  Widget _buildSectionFour(AppLocalizations l10n) {
    final items = _activeItemsForSection('problemBehavior');
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget buildItem(LogItemConfig item) {
      switch (item.id) {
        case 'problem_behaviors_group':
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final behavior in displayedTargetBehaviors) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: LogbookPaddings.padSmall),
                  padding: LogbookInsets.cardTight,
                  decoration: BoxDecoration(
                    color: LogbookColors.panel,
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    border: Border.all(color: LogbookColors.panelLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.flag_outlined,
                            size: 18,
                            color: LogbookColors.coral,
                          ),
                          const SizedBox(width: LogbookGaps.small),
                          Expanded(
                            child: Text(
                              behavior,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: LogbookFontSizes.textMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        color: LogbookColors.panelLight,
                        height: LogbookGaps.medium,
                      ),
                      _inlineSliderItem(
                        title: l10n.urgeLabel,
                        subtitle: l10n.therapyTrustScale,
                        value: ((currentLog.problemBehaviorsData[behavior]
                                        as Map<String, dynamic>?)?['urge']
                                    as num?)
                                ?.toInt(),
                        max: 5,
                        polarity: SliderPolarity.negative,
                        onChanged: (val) {
                          final map = Map<String, dynamic>.from(
                            currentLog.problemBehaviorsData,
                          );
                          final itemMap = Map<String, dynamic>.from(
                            (map[behavior] as Map?) ?? {},
                          );
                          if (val == null) {
                            itemMap.remove('urge');
                          } else {
                            itemMap['urge'] = val;
                          }
                          map[behavior] = itemMap;
                          _update((p) => p.copyWith(problemBehaviorsData: map));
                        },
                      ),
                      const SizedBox(height: LogbookGaps.tiny),
                      GoalStatusSelector(
                        title: l10n.actionTakenLabel,
                        enabled: !_isLocked,
                        value: GoalStatus.fromValue(
                          (currentLog.problemBehaviorsData[behavior]
                              as Map<String, dynamic>?)?['action'],
                        ),
                        allowPartial:
                            widget.config.partialActionBehaviors.contains(
                          behavior,
                        ),
                        interpretation: 'negative',
                        onChanged: (status) {
                          final map = Map<String, dynamic>.from(
                            currentLog.problemBehaviorsData,
                          );
                          final itemMap = Map<String, dynamic>.from(
                            (map[behavior] as Map?) ?? {},
                          );
                          final stored = _storageValueForGoalStatus(status);
                          if (stored == null) {
                            itemMap.remove('action');
                          } else {
                            itemMap['action'] = stored;
                          }
                          map[behavior] = itemMap;
                          _update((p) => p.copyWith(problemBehaviorsData: map));
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        default:
          return _buildCustomFieldWidget(item, l10n);
      }
    }

    return _sectionCard(
      title: l10n.problemBehaviorHeader,
      icon: Icons.shield_outlined,
      badge: _sectionBadge('problemBehavior'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: LogbookGaps.medium),
            buildItem(items[i]),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 5: Tagesprotokoll
  // ==========================================
  Widget _buildSectionFive(AppLocalizations l10n) {
    final items = _activeItemsForSection('dailyProtocol');
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget buildItem(LogItemConfig item) {
      switch (item.id) {
        case 'pleasant_activities':
          return _sliderItem(
            title: l10n.pleasantActivitiesLabel,
            subtitle: l10n.pleasantActivitiesScale,
            value: currentLog.pleasantActivities,
            max: 5,
            polarity: SliderPolarity.positive,
            onChanged: (v) => _update((p) => p.copyWith(pleasantActivities: v)),
          );
        case 'exercise':
          return _sliderItem(
            title: l10n.exerciseLabel,
            subtitle: l10n.exerciseScale,
            value: currentLog.exercise,
            max: 6,
            polarity: SliderPolarity.neutral,
            customColor: currentLog.exercise == 6
                ? LogbookColors.amber
                : LogbookColors.aqua,
            onChanged: (v) => _update((p) => p.copyWith(exercise: v)),
          );
        case 'therapy_tasks':
          return GoalStatusSelector(
            title: l10n.therapyTasksLabel,
            enabled: !_isLocked,
            value: currentLog.effectiveTherapyTasksStatus,
            allowPartial: true,
            interpretation: 'positive',
            onChanged: (status) => _update(
              (p) => p.copyWith(
                therapyTasksStatus: status,
                therapyTasks: switch (status) {
                  GoalStatus.achieved => true,
                  GoalStatus.notAchieved => false,
                  GoalStatus.partial || null => null,
                },
              ),
            ),
          );
        case 'fluid_intake':
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.fluidIntakeLabel,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: LogbookFontSizes.textMedium,
                      ),
                    ),
                  ),
                  if (_isLocked)
                    _lockedReadOnlyValue(
                      fluidController.text,
                      textAlign: TextAlign.right,
                    )
                  else
                    SizedBox(
                      width: 128,
                      child: TextField(
                        controller: fluidController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: '≥ 0',
                          isDense: true,
                          filled: true,
                          fillColor: LogbookColors.editableFieldFill,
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
                        onChanged: (text) {
                          final trimmed = text.trim();
                          final parsed = int.tryParse(trimmed);
                          final map = Map<String, dynamic>.from(
                            currentLog.customValues,
                          );
                          if (trimmed.isEmpty || parsed == null || parsed < 0) {
                            map.remove('_fluid_set');
                            currentLog = currentLog.copyWith(
                              fluidIntakeMl: 0,
                              customValues: map,
                            );
                            if (trimmed.isNotEmpty) {
                              fluidController.clear();
                            }
                          } else {
                            map['_fluid_set'] = true;
                            currentLog = currentLog.copyWith(
                              fluidIntakeMl: parsed,
                              customValues: map,
                            );
                          }
                          _debouncedSave();
                        },
                      ),
                    ),
                  const SizedBox(width: LogbookGaps.small),
                  Text(
                    l10n.fluidIntakeUnit,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textMedium,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              if (!_isLocked) ...[
                const SizedBox(height: LogbookGaps.small),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final delta in [-1000, -250, 250, 1000])
                      ActionChip(
                        visualDensity: VisualDensity.compact,
                        backgroundColor: LogbookColors.panel,
                        side: BorderSide(color: LogbookColors.panelLight),
                        label: Text(
                          '${delta > 0 ? '+' : ''}$delta ${l10n.fluidIntakeUnit}',
                          style: TextStyle(
                            color: delta > 0
                                ? LogbookColors.aqua
                                : LogbookColors.muted,
                            fontSize: LogbookFontSizes.textSmall,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onPressed: () {
                          final hasEntry = currentLog.fluidIntakeMl > 0 ||
                              currentLog.customValues['_fluid_set'] == true;
                          final base = hasEntry ? currentLog.fluidIntakeMl : 0;
                          final next = base + delta;
                          final map = Map<String, dynamic>.from(
                            currentLog.customValues,
                          );
                          setState(() {
                            if (next < 0) {
                              map.remove('_fluid_set');
                              currentLog = currentLog.copyWith(
                                fluidIntakeMl: 0,
                                customValues: map,
                              );
                              fluidController.clear();
                            } else {
                              map['_fluid_set'] = true;
                              currentLog = currentLog.copyWith(
                                fluidIntakeMl: next,
                                customValues: map,
                              );
                              fluidController.text = '$next';
                            }
                          });
                          widget.database.saveDailyLog(
                            currentLog,
                            weekStartDay: _weekStartDay,
                          );
                        },
                      ),
                  ],
                ),
              ],
            ],
          );
        case 'menstruation':
          return _binaryChoiceRow(
            title: l10n.menstruationLabel,
            value: currentLog.menstruation,
            interpretation: 'neutral',
            onChanged: (val) => _update((p) => p.copyWith(menstruation: val)),
          );
        default:
          return _buildCustomFieldWidget(item, l10n);
      }
    }

    return _sectionCard(
      title: l10n.dailyProtocolSectionHeader,
      icon: Icons.checklist_rounded,
      badge: _sectionBadge('dailyProtocol'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) ...[
              if (items[i - 1].id == 'therapy_tasks' ||
                  items[i - 1].id == 'fluid_intake')
                Divider(
                  color: LogbookColors.panelLight,
                  height: LogbookGaps.medium,
                )
              else if (!_isBuiltInSlider(items[i - 1].id))
                const SizedBox(height: LogbookGaps.medium),
            ],
            buildItem(items[i]),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // CUSTOM USER ADDED FIELDS
  // ==========================================
  Widget _buildCustomFieldWidget(
    LogItemConfig item,
    AppLocalizations l10n,
  ) =>
      ProtocolCustomFieldWidget(
        item: item,
        currentLog: currentLog,
        isLocked: _isLocked,
        numberControllerFor: (id, initial) => _customNumberControllers.putIfAbsent(
          id,
          () => TextEditingController(text: initial),
        ),
        onCustomValuesChanged: (map, {bool immediate = false}) {
          setState(() {
            currentLog = currentLog.copyWith(customValues: map);
          });
          if (immediate) {
            widget.database.saveDailyLog(
              currentLog,
              weekStartDay: _weekStartDay,
            );
          } else {
            _debouncedSave();
          }
        },
      );

  // ==========================================
  // HELPER WIDGETS
  // ==========================================
  String? _sectionBadge(String section) {
    var filled = 0;
    var total = 0;

    void countItem(bool enabled, bool hasValue) {
      if (!enabled) return;
      total++;
      if (hasValue) filled++;
    }

    switch (section) {
      case 'whatHappened':
        countItem(
          _isItemEnabled('pleasant_events'),
          currentLog.pleasantEvents.trim().isNotEmpty,
        );
        countItem(
          _isItemEnabled('difficult_events'),
          currentLog.difficultEvents.trim().isNotEmpty,
        );
        countItem(
          _isItemEnabled('self_efficacy'),
          currentLog.selfEfficacyMoment.trim().isNotEmpty,
        );
        break;
      case 'symptoms':
        countItem(_isItemEnabled('distress'), currentLog.distress != null);
        countItem(
          _isItemEnabled('self_compassion'),
          currentLog.selfCompassion != null,
        );
        countItem(
          _isItemEnabled('suicidal_ideation'),
          currentLog.suicidalIdeation != null,
        );
        countItem(
          _isItemEnabled('dissociation'),
          currentLog.dissociation != null,
        );
        countItem(
          _isItemEnabled('sleep_quality'),
          currentLog.sleepQuality != null,
        );
        break;
      case 'newWays':
        if (_isItemEnabled('new_ways_group')) {
          for (final skill in displayedSkills) {
            final entry = currentLog.newWaysData[skill];
            final hasAny = entry is Map &&
                (entry['thought'] != null || entry['tried'] != null);
            countItem(true, hasAny);
          }
        }
        countItem(
          _isItemEnabled('skills_applied'),
          currentLog.skillsApplied != null,
        );
        countItem(
          _isItemEnabled('therapy_trust'),
          currentLog.therapyTrust != null,
        );
        break;
      case 'problemBehavior':
        if (_isItemEnabled('problem_behaviors_group')) {
          for (final behavior in displayedTargetBehaviors) {
            final entry = currentLog.problemBehaviorsData[behavior];
            final hasAny = entry is Map &&
                (entry['urge'] != null || entry['action'] != null);
            countItem(true, hasAny);
          }
        }
        break;
      case 'dailyProtocol':
        countItem(
          _isItemEnabled('pleasant_activities'),
          currentLog.pleasantActivities != null,
        );
        countItem(_isItemEnabled('exercise'), currentLog.exercise != null);
        countItem(
          _isItemEnabled('therapy_tasks'),
          currentLog.effectiveTherapyTasksStatus != null,
        );
        countItem(
          _isItemEnabled('fluid_intake'),
          currentLog.fluidIntakeMl > 0 ||
              currentLog.customValues['_fluid_set'] == true,
        );
        countItem(
          _isItemEnabled('menstruation'),
          currentLog.menstruation != null,
        );
        break;
    }

    for (final custom in _customItemsForSection(section)) {
      final val = currentLog.customValues[custom.id];
      final hasVal = val != null &&
          (val is! String || val.trim().isNotEmpty) &&
          (custom.type != LogItemType.number || (val is num && val > 0));
      countItem(true, hasVal);
    }

    if (total == 0) return null;
    return '$filled/$total';
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
    String? badge,
  }) =>
      ProtocolSectionCard(
        title: title,
        icon: icon,
        isLocked: _isLocked,
        badge: badge,
        child: child,
      );

  Widget _binaryChoiceRow({
    required String title,
    required bool? value,
    required String interpretation,
    required ValueChanged<bool?> onChanged,
    bool enabled = true,
    TextStyle? titleStyle,
  }) =>
      ProtocolBinaryChoiceRow(
        title: title,
        value: value,
        interpretation: interpretation,
        isLocked: _isLocked,
        onChanged: onChanged,
        enabled: enabled,
        titleStyle: titleStyle,
      );

  Widget _sliderItem({
    required String title,
    required String subtitle,
    required int? value,
    int min = 0,
    required int max,
    required SliderPolarity polarity,
    Color? customColor,
    String? activeLabel,
    required ValueChanged<int?> onChanged,
  }) =>
      ProtocolSliderItem(
        title: title,
        subtitle: subtitle,
        value: value,
        min: min,
        max: max,
        polarity: polarity,
        isLocked: _isLocked,
        customColor: customColor,
        activeLabel: activeLabel,
        onChanged: onChanged,
      );

  Widget _inlineSliderItem({
    required String title,
    required String subtitle,
    required int? value,
    required int max,
    required SliderPolarity polarity,
    required ValueChanged<int?> onChanged,
  }) =>
      ProtocolInlineSliderItem(
        title: title,
        subtitle: subtitle,
        value: value,
        max: max,
        polarity: polarity,
        isLocked: _isLocked,
        onChanged: onChanged,
      );
}
