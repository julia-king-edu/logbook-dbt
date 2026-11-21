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
import '../crisis/emergency_skill_kit.dart';
import '../notifications/local_check_in_service.dart';
import '../shared/day_selector.dart';
import '../shared/goal_status_widgets.dart';
import '../shared/tab_notification_card.dart';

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
    this.settingsBuilder,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;
  final bool isActive;
  final Widget Function(bool expanded, VoidCallback onClose)? settingsBuilder;

  @override
  State<DailyProtocolScreen> createState() => _DailyProtocolScreenState();
}

class _DailyProtocolScreenState extends State<DailyProtocolScreen> {
  DailyProtocolLog currentLog = const DailyProtocolLog(dayKey: 0);
  bool isLoading = true;
  bool _showSettings = false;

  // Controllers for free text fields
  final pleasantController = TextEditingController();
  final difficultController = TextEditingController();
  final selfEfficacyController = TextEditingController();
  final fluidController = TextEditingController();
  final Map<String, TextEditingController> _customNumberControllers = {};

  Timer? _debounceSave;

  int get dayKey => dayKeyFromDate(widget.date);

  @override
  void initState() {
    super.initState();
    _loadLog();
  }

  @override
  void didUpdateWidget(covariant DailyProtocolScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive && !widget.isActive && _showSettings) {
      _showSettings = false;
    }
    if (oldWidget.date != widget.date ||
        (!oldWidget.isActive && widget.isActive)) {
      _loadLog();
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
    final log = await widget.database.loadDailyLog(requestedDayKey);
    if (!mounted || requestedDayKey != dayKey) return;

    final loaded = log ?? DailyProtocolLog(dayKey: requestedDayKey);
    setState(() {
      currentLog = loaded;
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
      isLoading = false;
    });
  }

  Future<void> _saveLog() async {
    _debounceSave?.cancel();
    await widget.database.saveDailyLog(currentLog);
  }

  void _debouncedSave() {
    _debounceSave?.cancel();
    _debounceSave = Timer(const Duration(milliseconds: 300), () {
      widget.database.saveDailyLog(currentLog);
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
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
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
          onOpenSettings: () => setState(() => _showSettings = !_showSettings),
          settingsExpanded: _showSettings,
        ),
        TabNotificationCard(
          expanded: _showSettings,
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
            _showSettings,
            () => setState(() => _showSettings = false),
          ),
        if (!_showSettings) ...[
          const SizedBox(height: LogbookGaps.section),

        // 0. Tagesziel evaluation
        _buildDailyGoalCard(l10n),
        const SizedBox(height: LogbookGaps.section),

        // 1. What happened?
        _buildSectionOne(l10n),
        const SizedBox(height: LogbookGaps.section),

        // 2. Symptome
        _buildSectionTwo(l10n),
        const SizedBox(height: LogbookGaps.section),

        // 3. Neue Wege
        _buildSectionThree(l10n),
        const SizedBox(height: LogbookGaps.section),

        // 4. Problemverhalten
        _buildSectionFour(l10n),
        const SizedBox(height: LogbookGaps.section),

        // 5. Tagesprotokoll
        _buildSectionFive(l10n),
        ],
      ],
    );
  }

  Widget _buildDailyGoalCard(AppLocalizations l10n) {
    final goalText = currentLog.dailyGoal.trim();
    final hasGoal = goalText.isNotEmpty;
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          Icon(
            Icons.flag_rounded,
            color: LogbookColors.aqua,
            size: 20,
          ),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: GoalStatusSelector(
              title: hasGoal ? goalText : l10n.dailyGoalNotSet,
              value: hasGoal ? currentLog.effectiveDailyGoalStatus : null,
              enabled: hasGoal,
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
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 1: What happened?
  // ==========================================
  Widget _buildSectionOne(AppLocalizations l10n) {
    final showPleasant = _isItemEnabled('pleasant_events');
    final showDifficult = _isItemEnabled('difficult_events');
    final showSelfEfficacy = _isItemEnabled('self_efficacy');
    final customItems = _customItemsForSection('whatHappened');

    if (!showPleasant && !showDifficult && !showSelfEfficacy && customItems.isEmpty) {
      return const SizedBox.shrink();
    }

    return _sectionCard(
      title: l10n.whatHappenedHeader,
      icon: Icons.event_note_outlined,
      badge: _sectionBadge('whatHappened'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showPleasant) ...[
            Text(
              l10n.pleasantEventsLabel,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            TextField(
              controller: pleasantController,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.pleasantEventsHint,
                hintStyle: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                  fontStyle: FontStyle.italic,
                ),
                isDense: true,
                filled: true,
                fillColor: LogbookColors.panel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (text) {
                currentLog = currentLog.copyWith(pleasantEvents: text);
                _debouncedSave();
              },
            ),
            const SizedBox(height: LogbookGaps.medium),
          ],
          if (showDifficult) ...[
            Text(
              l10n.difficultEventsLabel,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            TextField(
              controller: difficultController,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.difficultEventsHint,
                hintStyle: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                  fontStyle: FontStyle.italic,
                ),
                isDense: true,
                filled: true,
                fillColor: LogbookColors.panel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (text) {
                currentLog = currentLog.copyWith(difficultEvents: text);
                _debouncedSave();
              },
            ),
            const SizedBox(height: LogbookGaps.medium),
          ],
          if (showSelfEfficacy) ...[
            Text(
              l10n.selfEfficacyLabel,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            TextField(
              controller: selfEfficacyController,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.selfEfficacyHint,
                hintStyle: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                  fontStyle: FontStyle.italic,
                ),
                isDense: true,
                filled: true,
                fillColor: LogbookColors.panel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (text) {
                currentLog = currentLog.copyWith(selfEfficacyMoment: text);
                _debouncedSave();
              },
            ),
          ],
          for (final item in customItems) ...[
            const SizedBox(height: LogbookGaps.medium),
            _buildCustomFieldWidget(item, l10n),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 2: Symptome
  // ==========================================
  Widget _buildSectionTwo(AppLocalizations l10n) {
    return _sectionCard(
      title: l10n.symptomsHeader,
      icon: Icons.monitor_heart_outlined,
      badge: _sectionBadge('symptoms'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 2a. Not / Elend
          if (_isItemEnabled('distress'))
            _sliderItem(
              title: l10n.distressLabel,
              subtitle: l10n.distressScale,
              value: currentLog.distress,
              max: 5,
              polarity: SliderPolarity.negative,
              onChanged: (v) => _update((p) => p.copyWith(distress: v)),
            ),

          // 2b. Selbstmitgefühl
          if (_isItemEnabled('self_compassion'))
            _sliderItem(
              title: l10n.selfCompassionLabel,
              subtitle: l10n.distressScale,
              value: currentLog.selfCompassion,
              max: 5,
              polarity: SliderPolarity.positive,
              onChanged: (v) => _update((p) => p.copyWith(selfCompassion: v)),
            ),

          // 2c. Suizidgedanken (0 - 6)
          if (_isItemEnabled('suicidal_ideation'))
            _sliderItem(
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
            ),

          // 2d. Dissoziative Symptome
          if (_isItemEnabled('dissociation'))
            _sliderItem(
              title: l10n.dissociationLabel,
              subtitle: l10n.dissociationScale,
              value: currentLog.dissociation,
              max: 5,
              polarity: SliderPolarity.negative,
              onChanged: (v) => _update((p) => p.copyWith(dissociation: v)),
            ),

          // 2e. Erholsamkeit des Schlafs
          if (_isItemEnabled('sleep_quality'))
            _sliderItem(
              title: l10n.sleepQualityLabel,
              subtitle: l10n.sleepQualityScale,
              value: currentLog.sleepQuality,
              max: 5,
              polarity: SliderPolarity.positive,
              onChanged: (v) => _update((p) => p.copyWith(sleepQuality: v)),
            ),
          for (final item in _customItemsForSection('symptoms')) ...[
            const SizedBox(height: LogbookGaps.medium),
            _buildCustomFieldWidget(item, l10n),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 3: Neue Wege
  // ==========================================
  Widget _buildSectionThree(AppLocalizations l10n) {
    final showGroup = _isItemEnabled('new_ways_group');
    final showApplied = _isItemEnabled('skills_applied');
    final showTrust = _isItemEnabled('therapy_trust');

    return _sectionCard(
      title: l10n.newWaysHeader,
      icon: Icons.auto_awesome_outlined,
      badge: _sectionBadge('newWays'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dynamic items for each configured skill / new way
          if (showGroup) ...[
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
                    Divider(color: LogbookColors.panelLight, height: LogbookGaps.medium),
                    // 3a. dran gedacht
                    GoalStatusSelector(
                      title: l10n.thoughtOfIt,
                      value: GoalStatus.fromValue(
                        (currentLog.newWaysData[skill]
                            as Map<String, dynamic>?)?['thought'],
                      ),
                      allowPartial: widget.config.partialThoughtSkills.contains(
                        skill,
                      ),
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
                    // 3b. ausprobiert (0 - 5)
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

          // 3c. Skills angewendet? (0 - 5)
          if (showApplied)
            _sliderItem(
              title: l10n.skillsAppliedLabel,
              subtitle: l10n.triedItScale,
              value: currentLog.skillsApplied,
              max: 5,
              polarity: SliderPolarity.positive,
              onChanged: (v) => _update((p) => p.copyWith(skillsApplied: v)),
            ),

          // 3d. Vertrauen in die Therapie (0 - 5)
          if (showTrust)
            _sliderItem(
              title: l10n.therapyTrustLabel,
              subtitle: l10n.therapyTrustScale,
              value: currentLog.therapyTrust,
              max: 5,
              polarity: SliderPolarity.positive,
              onChanged: (v) => _update((p) => p.copyWith(therapyTrust: v)),
            ),
          for (final item in _customItemsForSection('newWays')) ...[
            const SizedBox(height: LogbookGaps.medium),
            _buildCustomFieldWidget(item, l10n),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 4: Problemverhalten
  // ==========================================
  Widget _buildSectionFour(AppLocalizations l10n) {
    final customItems = _customItemsForSection('problemBehavior');
    if (!_isItemEnabled('problem_behaviors_group') && customItems.isEmpty) {
      return const SizedBox.shrink();
    }

    return _sectionCard(
      title: l10n.problemBehaviorHeader,
      icon: Icons.shield_outlined,
      badge: _sectionBadge('problemBehavior'),
      child: Column(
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
                  Divider(color: LogbookColors.panelLight, height: LogbookGaps.medium),
                  // 4a. Drang (0 - 5)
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
                  // 4b. Handlung
                  GoalStatusSelector(
                    title: l10n.actionTakenLabel,
                    value: GoalStatus.fromValue(
                      (currentLog.problemBehaviorsData[behavior]
                          as Map<String, dynamic>?)?['action'],
                    ),
                    allowPartial: widget.config.partialActionBehaviors.contains(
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
          for (final item in customItems) ...[
            const SizedBox(height: LogbookGaps.medium),
            _buildCustomFieldWidget(item, l10n),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SECTION 5: Tagesprotokoll
  // ==========================================
  Widget _buildSectionFive(AppLocalizations l10n) {
    final showPleasant = _isItemEnabled('pleasant_activities');
    final showExercise = _isItemEnabled('exercise');
    final showTherapyTasks = _isItemEnabled('therapy_tasks');
    final showFluid = _isItemEnabled('fluid_intake');
    final showMenstruation = _isItemEnabled('menstruation');
    final customItems = _customItemsForSection('dailyProtocol');

    if (!showPleasant &&
        !showExercise &&
        !showTherapyTasks &&
        !showFluid &&
        !showMenstruation &&
        customItems.isEmpty) {
      return const SizedBox.shrink();
    }

    final hasAfterTherapyTasks =
        showFluid || showMenstruation || customItems.isNotEmpty;
    final hasAfterFluid = showMenstruation || customItems.isNotEmpty;

    return _sectionCard(
      title: l10n.dailyProtocolSectionHeader,
      icon: Icons.checklist_rounded,
      badge: _sectionBadge('dailyProtocol'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 5a. Angenehme Aktivitäten (0 - 5)
          if (showPleasant)
            _sliderItem(
              title: l10n.pleasantActivitiesLabel,
              subtitle: l10n.pleasantActivitiesScale,
              value: currentLog.pleasantActivities,
              max: 5,
              polarity: SliderPolarity.positive,
              onChanged: (v) =>
                  _update((p) => p.copyWith(pleasantActivities: v)),
            ),

          // 5b. Sport gemacht? (0 - 6)
          if (showExercise)
            _sliderItem(
              title: l10n.exerciseLabel,
              subtitle: l10n.exerciseScale,
              value: currentLog.exercise,
              max: 6,
              polarity: SliderPolarity.neutral,
              customColor: currentLog.exercise == 6
                  ? LogbookColors.amber
                  : LogbookColors.aqua,
              onChanged: (v) => _update((p) => p.copyWith(exercise: v)),
            ),

          // 5c. Therapieaufgaben erledigt?
          if (showTherapyTasks) ...[
            GoalStatusSelector(
              title: l10n.therapyTasksLabel,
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
            ),
            if (hasAfterTherapyTasks)
              Divider(
                color: LogbookColors.panelLight,
                height: LogbookGaps.medium,
              ),
          ],

          // 5d. Trinkmenge (number input in ml)
          if (showFluid) ...[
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
                SizedBox(
                  width: 128,
                  child: TextField(
                    controller: fluidController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      hintText: '≥ 0',
                      isDense: true,
                      filled: true,
                      fillColor: LogbookColors.panel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(LogbookRadii.small),
                        borderSide: BorderSide.none,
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
                      widget.database.saveDailyLog(currentLog);
                    },
                  ),
              ],
            ),
            if (hasAfterFluid)
              Divider(
                color: LogbookColors.panelLight,
                height: LogbookGaps.medium,
              ),
          ],

          // 5e. Menstruation (binary choice)
          if (showMenstruation)
            _binaryChoiceRow(
              title: l10n.menstruationLabel,
              value: currentLog.menstruation,
              interpretation: 'neutral',
              onChanged: (val) =>
                  _update((p) => p.copyWith(menstruation: val)),
            ),
          for (final item in customItems) ...[
            const SizedBox(height: LogbookGaps.medium),
            _buildCustomFieldWidget(item, l10n),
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
  ) {
    final title = item.customTitle ?? item.id;
    final val = currentLog.customValues[item.id];

    switch (item.type) {
      case LogItemType.text:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            TextFormField(
              initialValue: val?.toString() ?? '',
              decoration: InputDecoration(
                hintText: item.hintText.trim().isNotEmpty
                    ? item.hintText.trim()
                    : null,
                filled: true,
                isDense: true,
                fillColor: LogbookColors.panel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (text) {
                final map = Map<String, dynamic>.from(currentLog.customValues);
                map[item.id] = text;
                currentLog = currentLog.copyWith(customValues: map);
                _debouncedSave();
              },
            ),
          ],
        );
      case LogItemType.scale:
        final currentInt = (val as num?)?.toInt();
        final hasIntermediateLabels = item.valueLabels.keys.any(
          (k) => k != item.min && k != item.max,
        );
        final minLabel = item.valueLabels[item.min];
        final maxLabel = item.valueLabels[item.max];
        final rangeSubtitle =
            '${item.min}${minLabel != null ? ' = $minLabel' : ''} – ${item.max}${maxLabel != null ? ' = $maxLabel' : ''}';
        final polarity = switch (item.interpretation) {
          'positive' => SliderPolarity.positive,
          'neutral' => SliderPolarity.neutral,
          _ => SliderPolarity.negative,
        };
        return _sliderItem(
          title: title,
          subtitle: rangeSubtitle,
          value: currentInt,
          min: item.min,
          max: item.max,
          polarity: polarity,
          customColor: currentInt != null ? item.colorForValue(currentInt) : null,
          activeLabel: (currentInt != null && hasIntermediateLabels)
              ? item.valueLabels[currentInt]
              : null,
          onChanged: (newVal) {
            final map = Map<String, dynamic>.from(currentLog.customValues);
            if (newVal == null) {
              map.remove(item.id);
            } else {
              map[item.id] = newVal;
            }
            _update((p) => p.copyWith(customValues: map));
          },
        );
      case LogItemType.toggle:
        return GoalStatusSelector(
          title: title,
          value: GoalStatus.fromValue(val),
          allowPartial: item.allowPartial,
          interpretation: item.interpretation,
          onChanged: (status) {
            final map = Map<String, dynamic>.from(currentLog.customValues);
            final stored = _storageValueForGoalStatus(status);
            if (stored == null) {
              map.remove(item.id);
            } else {
              map[item.id] = stored;
            }
            _update((p) => p.copyWith(customValues: map));
          },
        );
      case LogItemType.number:
        final trimmedUnit = item.unit.trim();
        final rangeHint = switch ((item.numberMin, item.numberMax)) {
          (final min?, final max?) => '($min - $max)',
          (final min?, null) => '≥ $min',
          (null, final max?) => '≤ $max',
          (null, null) => null,
        };
        final controller = _customNumberControllers.putIfAbsent(
          item.id,
          () => TextEditingController(text: val?.toString() ?? ''),
        );
        final unitLabel = trimmedUnit.isNotEmpty
            ? Text(
                trimmedUnit,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w600,
                ),
              )
            : null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
                if (unitLabel != null && item.unitPrefix) ...[
                  unitLabel,
                  const SizedBox(width: LogbookGaps.small),
                ],
                SizedBox(
                  width: 116,
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.numberWithOptions(
                      signed: item.numberMin == null || item.numberMin! < 0,
                    ),
                    inputFormatters: [
                      if (item.numberMin != null && item.numberMin! >= 0)
                        FilteringTextInputFormatter.digitsOnly
                      else
                        FilteringTextInputFormatter.allow(RegExp(r'[-\d]')),
                    ],
                    decoration: InputDecoration(
                      hintText: rangeHint,
                      isDense: true,
                      filled: true,
                      fillColor: LogbookColors.panel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(LogbookRadii.medium),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (text) {
                      final trimmed = text.trim();
                      if (trimmed == '-' &&
                          (item.numberMin == null || item.numberMin! < 0)) {
                        return;
                      }
                      final parsed = int.tryParse(trimmed);
                      final map =
                          Map<String, dynamic>.from(currentLog.customValues);
                      final aboveMax = parsed != null &&
                          item.numberMax != null &&
                          parsed > item.numberMax!;
                      final belowMinImmediate = parsed != null &&
                          item.numberMin != null &&
                          item.numberMin! <= 0 &&
                          parsed < item.numberMin!;
                      if (trimmed.isEmpty ||
                          parsed == null ||
                          aboveMax ||
                          belowMinImmediate) {
                        map.remove(item.id);
                        if (trimmed.isNotEmpty) {
                          controller.clear();
                        }
                      } else if (item.numberMin == null ||
                          parsed >= item.numberMin!) {
                        map[item.id] = parsed;
                      } else {
                        // Still typing toward a positive minimum; don't save below min.
                        map.remove(item.id);
                      }
                      currentLog = currentLog.copyWith(customValues: map);
                      _debouncedSave();
                    },
                    onEditingComplete: () {
                      final parsed = int.tryParse(controller.text.trim());
                      if (controller.text.trim().isNotEmpty &&
                          (parsed == null ||
                              (item.numberMin != null &&
                                  parsed < item.numberMin!) ||
                              (item.numberMax != null &&
                                  parsed > item.numberMax!))) {
                        final map =
                            Map<String, dynamic>.from(currentLog.customValues)
                              ..remove(item.id);
                        controller.clear();
                        currentLog = currentLog.copyWith(customValues: map);
                        _debouncedSave();
                      }
                      FocusScope.of(context).unfocus();
                    },
                    onTapOutside: (_) {
                      final parsed = int.tryParse(controller.text.trim());
                      if (controller.text.trim().isNotEmpty &&
                          (parsed == null ||
                              (item.numberMin != null &&
                                  parsed < item.numberMin!) ||
                              (item.numberMax != null &&
                                  parsed > item.numberMax!))) {
                        final map =
                            Map<String, dynamic>.from(currentLog.customValues)
                              ..remove(item.id);
                        controller.clear();
                        currentLog = currentLog.copyWith(customValues: map);
                        _debouncedSave();
                      }
                    },
                  ),
                ),
                if (unitLabel != null && !item.unitPrefix) ...[
                  const SizedBox(width: LogbookGaps.small),
                  unitLabel,
                ],
              ],
            ),
            if (item.numberSteps.isNotEmpty) ...[
              const SizedBox(height: LogbookGaps.small),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final delta in item.numberSteps)
                    ActionChip(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: LogbookColors.panel,
                      side: BorderSide(color: LogbookColors.panelLight),
                      label: Text(
                        '${delta > 0 ? '+' : ''}$delta${trimmedUnit.isNotEmpty ? ' $trimmedUnit' : ''}',
                        style: TextStyle(
                          color: delta > 0
                              ? LogbookColors.aqua
                              : LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        final base = (currentLog.customValues[item.id] as num?)
                                ?.toInt() ??
                            0;
                        final next = base + delta;
                        final map =
                            Map<String, dynamic>.from(currentLog.customValues);
                        final outOfRange = (item.numberMin != null &&
                                next < item.numberMin!) ||
                            (item.numberMax != null && next > item.numberMax!);
                        setState(() {
                          if (outOfRange) {
                            map.remove(item.id);
                            controller.clear();
                          } else {
                            map[item.id] = next;
                            controller.text = '$next';
                          }
                          currentLog = currentLog.copyWith(customValues: map);
                        });
                        widget.database.saveDailyLog(currentLog);
                      },
                    ),
                ],
              ),
            ],
          ],
        );
      case LogItemType.entityGroup:
        return const SizedBox.shrink();
    }
  }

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
      Material(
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
          leading: Icon(icon, color: LogbookColors.aqua),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
              ),
              if (badge != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: LogbookColors.panel,
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                    border: Border.all(color: LogbookColors.panelLight),
                  ),
                  child: Text(
                    badge,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textTiny,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          children: [child],
        ),
      );

  Widget _binaryChoiceRow({
    required String title,
    required bool? value,
    required String interpretation, // 'positive', 'negative', 'neutral'
    required ValueChanged<bool?> onChanged,
    bool enabled = true,
    TextStyle? titleStyle,
  }) {
    Color checkColor;
    Color crossColor;
    switch (interpretation) {
      case 'negative':
        checkColor = LogbookColors.coral;
        crossColor = LogbookColors.positiveGreen;
        break;
      case 'neutral':
        checkColor = LogbookColors.aqua;
        crossColor = LogbookColors.aqua;
        break;
      case 'positive':
      default:
        checkColor = LogbookColors.positiveGreen;
        crossColor = LogbookColors.coral;
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: LogbookPaddings.padTiny,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: titleStyle ??
                  const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _binaryButton(
                isSelected: value == false,
                activeColor: crossColor,
                icon: Icons.close_rounded,
                enabled: enabled,
                onTap: enabled
                    ? () => onChanged(value == false ? null : false)
                    : null,
              ),
              const SizedBox(width: LogbookGaps.small),
              _binaryButton(
                isSelected: value == true,
                activeColor: checkColor,
                icon: Icons.check_rounded,
                enabled: enabled,
                onTap: enabled
                    ? () => onChanged(value == true ? null : true)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _binaryButton({
    required bool isSelected,
    required Color activeColor,
    required IconData icon,
    required VoidCallback? onTap,
    bool enabled = true,
  }) {
    final effectiveColor =
        enabled ? activeColor : LogbookColors.muted.withValues(alpha: 0.45);
    return Material(
      color: (enabled && isSelected)
          ? activeColor.withValues(alpha: 0.22)
          : LogbookColors.panel,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LogbookRadii.small),
        side: BorderSide(
          color: (enabled && isSelected)
              ? activeColor
              : LogbookColors.panelLight,
          width: (enabled && isSelected) ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(LogbookRadii.small),
        child: Container(
          width: 44,
          height: 36,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 20,
            color: effectiveColor,
          ),
        ),
      ),
    );
  }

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
  }) {
    final effectiveColor = value != null
        ? (customColor ?? _sliderColor(value, max, polarity))
        : LogbookColors.aqua;
    final hasActiveLabel = activeLabel != null && activeLabel.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: LogbookPaddings.padMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(width: LogbookGaps.small),
              if (value != null) ...[
                Expanded(
                  child: hasActiveLabel
                      ? Text(
                          '${activeLabel.trim()} · ',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: effectiveColor,
                            fontWeight: FontWeight.w600,
                            fontSize: LogbookFontSizes.textMedium,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                Text(
                  '$value / $max',
                  style: TextStyle(
                    color: effectiveColor,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: () => onChanged(null),
                  borderRadius: BorderRadius.circular(LogbookRadii.pill),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: LogbookColors.muted,
                    ),
                  ),
                ),
              ] else ...[
                const Spacer(),
                Text(
                  '—',
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              return Listener(
                behavior: HitTestBehavior.translucent,
                onPointerDown: (event) {
                  if (value == null) {
                    final dx = (event.localPosition.dx - 24)
                        .clamp(0.0, constraints.maxWidth - 48);
                    final frac = dx / (constraints.maxWidth - 48);
                    final next = (min + frac * (max - min)).round();
                    onChanged(next);
                  }
                },
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    activeTrackColor: value != null
                        ? effectiveColor
                        : LogbookColors.panelLight,
                    inactiveTrackColor: LogbookColors.panelLight,
                    thumbColor: effectiveColor,
                    thumbShape: value == null
                        ? const _EmptyThumbShape()
                        : const RoundSliderThumbShape(enabledThumbRadius: 10),
                  ),
                  child: Slider(
                    value: (value ?? min)
                        .toDouble()
                        .clamp(min.toDouble(), max.toDouble()),
                    min: min.toDouble(),
                    max: max.toDouble(),
                    divisions: max - min,
                    onChanged: (next) => onChanged(next.round()),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _inlineSliderItem({
    required String title,
    required String subtitle,
    required int? value,
    required int max,
    required SliderPolarity polarity,
    required ValueChanged<int?> onChanged,
  }) {
    final effectiveColor = value != null
        ? _sliderColor(value, max, polarity)
        : LogbookColors.mint;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
            if (value != null) ...[
              Text(
                '$value / $max',
                style: TextStyle(
                  color: effectiveColor,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(width: 4),
              InkWell(
                onTap: () => onChanged(null),
                borderRadius: BorderRadius.circular(LogbookRadii.pill),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Icon(
                    Icons.close,
                    size: 16,
                    color: LogbookColors.muted,
                  ),
                ),
              ),
            ] else ...[
              Text(
                '—',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ],
          ],
        ),
        Text(
          subtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: (event) {
                if (value == null) {
                  final dx = (event.localPosition.dx - 24)
                      .clamp(0.0, constraints.maxWidth - 48);
                  final frac = dx / (constraints.maxWidth - 48);
                  final next = (frac * max).round();
                  onChanged(next);
                }
              },
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 4,
                  activeTrackColor: value != null
                      ? effectiveColor
                      : LogbookColors.panelLight,
                  inactiveTrackColor: LogbookColors.panelLight,
                  thumbColor: effectiveColor,
                  thumbShape: value == null
                      ? const _EmptyThumbShape()
                      : const RoundSliderThumbShape(enabledThumbRadius: 10),
                ),
                child: Slider(
                  value: (value ?? 0).toDouble().clamp(0, max.toDouble()),
                  min: 0,
                  max: max.toDouble(),
                  divisions: max,
                  onChanged: (next) => onChanged(next.round()),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Color _sliderColor(int value, int max, SliderPolarity polarity) {
    if (max <= 0) return LogbookColors.aqua;
    final progress = value / max;
    if (polarity == SliderPolarity.neutral) return LogbookColors.aqua;
    final semanticProgress = polarity == SliderPolarity.positive
        ? 1 - progress
        : progress;
    if (semanticProgress <= .65) {
      return Color.lerp(
        LogbookColors.positiveGreen,
        LogbookColors.amber,
        semanticProgress / .65,
      )!;
    }
    return Color.lerp(
      LogbookColors.amber,
      LogbookColors.coral,
      (semanticProgress - .65) / .35,
    )!;
  }
}

class _EmptyThumbShape extends SliderComponentShape {
  const _EmptyThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.zero;

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    TextDirection textDirection = TextDirection.ltr,
    double value = 0.0,
    double textScaleFactor = 1.0,
    Size sizeWithOverflow = Size.zero,
  }) {}
}
