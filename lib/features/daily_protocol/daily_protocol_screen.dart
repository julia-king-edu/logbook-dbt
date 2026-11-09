import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/slider_polarity.dart';
import '../../l10n/app_localizations.dart';
import '../crisis/crisis_safety_sheet.dart';
import '../shared/day_selector.dart';

class DailyProtocolScreen extends StatefulWidget {
  const DailyProtocolScreen({
    super.key,
    required this.config,
    required this.database,
    required this.date,
    required this.onDateChanged,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;

  @override
  State<DailyProtocolScreen> createState() => _DailyProtocolScreenState();
}

class _DailyProtocolScreenState extends State<DailyProtocolScreen> {
  DailyProtocolLog currentLog = const DailyProtocolLog(dayKey: 0);
  bool isLoading = true;

  // Controllers for free text fields
  final pleasantController = TextEditingController();
  final difficultController = TextEditingController();
  final selfEfficacyController = TextEditingController();
  final fluidController = TextEditingController();
  final mostPleasantWeeklyController = TextEditingController();
  final mostUnpleasantWeeklyController = TextEditingController();

  // Weekly entries for Sunday dropdowns
  List<String> weeklyPleasantEntries = [];
  List<String> weeklyDifficultEntries = [];

  Timer? _debounceSave;

  int get dayKey =>
      widget.date.year * 10000 + widget.date.month * 100 + widget.date.day;

  bool get isSunday => widget.date.weekday == DateTime.sunday;

  @override
  void initState() {
    super.initState();
    _loadLog();
  }

  @override
  void didUpdateWidget(covariant DailyProtocolScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.date != widget.date) {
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
    mostPleasantWeeklyController.dispose();
    mostUnpleasantWeeklyController.dispose();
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
      fluidController.text =
          loaded.fluidIntakeMl > 0 ? '${loaded.fluidIntakeMl}' : '';
      mostPleasantWeeklyController.text = loaded.mostPleasantWeekly;
      mostUnpleasantWeeklyController.text = loaded.mostUnpleasantWeekly;
      isLoading = false;
    });

    if (isSunday) {
      await _loadWeeklyEntries();
    }
  }

  Future<void> _loadWeeklyEntries() async {
    final sundayDate = widget.date;
    final mondayDate = sundayDate.subtract(const Duration(days: 6));
    final allLogs = await widget.database.loadDailyLogs();

    final pleasantList = <String>[];
    final difficultList = <String>[];

    for (var i = 0; i < 7; i++) {
      final date = mondayDate.add(Duration(days: i));
      final k = date.year * 10000 + date.month * 100 + date.day;
      final dayLog = allLogs[k];
      if (dayLog != null) {
        if (dayLog.pleasantEvents.trim().isNotEmpty) {
          pleasantList.add(dayLog.pleasantEvents.trim());
        }
        if (dayLog.difficultEvents.trim().isNotEmpty) {
          difficultList.add(dayLog.difficultEvents.trim());
        }
      }
    }

    if (mounted) {
      setState(() {
        weeklyPleasantEntries = pleasantList.toSet().toList();
        weeklyDifficultEntries = difficultList.toSet().toList();
      });
    }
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

  Future<void> _updateSuicidalIdeation(double value) async {
    final score = value.round();
    _update((prev) => prev.copyWith(suicidalIdeation: score));
    if (!mounted) return;
    if (score >= 4) {
      final l10n = AppLocalizations.of(context);
      await showCrisisSafetySheet(
        context,
        reason: l10n.suicidalIdeationWarning(score),
        showContacts: widget.config.showCrisisContacts,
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

  List<LogItemConfig> _customItemsForSection(String section) {
    return widget.config.layoutItems
        .where(
          (e) =>
              e.enabled &&
              e.section == section &&
              !LogItemConfig.defaultLayout().any((def) => def.id == e.id),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: LogbookColors.aqua),
      );
    }

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        DaySelector(date: widget.date, onChanged: widget.onDateChanged),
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
        const SizedBox(height: LogbookGaps.section),

        // Sunday Weekly Highlights (only on Sundays)
        if (isSunday) ...[
          _buildSundayHighlights(l10n),
          const SizedBox(height: LogbookGaps.section),
        ],
      ],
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
                hintStyle: const TextStyle(fontSize: LogbookFontSizes.textSmall),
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
                hintStyle: const TextStyle(fontSize: LogbookFontSizes.textSmall),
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
                hintStyle: const TextStyle(fontSize: LogbookFontSizes.textSmall),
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
              subtitle: l10n.selfCompassionScale,
              value: currentLog.selfCompassion,
              max: 5,
              polarity: SliderPolarity.positive,
              onChanged: (v) => _update((p) => p.copyWith(selfCompassion: v)),
            ),

          // 2c. Suizidgedanken (0 - 6)
          if (_isItemEnabled('suicidal_ideation')) ...[
            Text(
              l10n.suicidalIdeationLabel,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            Text(
              l10n.suicidalIdeationLevel(currentLog.suicidalIdeation),
              style: TextStyle(
                color: _suicidalIdeationColor(currentLog.suicidalIdeation),
                fontSize: LogbookFontSizes.textSmall,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            Slider(
              value: currentLog.suicidalIdeation.toDouble(),
              min: 0,
              max: 6,
              divisions: 6,
              activeColor:
                  _suicidalIdeationColor(currentLog.suicidalIdeation),
              thumbColor:
                  _suicidalIdeationColor(currentLog.suicidalIdeation),
              inactiveColor: LogbookColors.panelLight,
              onChanged: _updateSuicidalIdeation,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '0',
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
                Text(
                  '${currentLog.suicidalIdeation} / 6',
                  style: TextStyle(
                    color: _suicidalIdeationColor(currentLog.suicidalIdeation),
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const Text(
                  '6',
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
          ],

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dynamic items for each configured skill / new way
          if (showGroup) ...[
            for (final skill in widget.config.skills) ...[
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
                        const Icon(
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
                    const Divider(color: LogbookColors.panelLight, height: LogbookGaps.medium),
                    // 3a. dran gedacht (toggle)
                    _toggleRow(
                      l10n.thoughtOfIt,
                      (currentLog.newWaysData[skill]
                              as Map<String, dynamic>?)?['thought'] ==
                          true,
                      (val) {
                        final map = Map<String, dynamic>.from(
                          currentLog.newWaysData,
                        );
                        final itemMap = Map<String, dynamic>.from(
                          (map[skill] as Map?) ?? {},
                        );
                        itemMap['thought'] = val;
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
                              ?.toInt() ??
                          0,
                      max: 5,
                      polarity: SliderPolarity.positive,
                      onChanged: (val) {
                        final map = Map<String, dynamic>.from(
                          currentLog.newWaysData,
                        );
                        final itemMap = Map<String, dynamic>.from(
                          (map[skill] as Map?) ?? {},
                        );
                        itemMap['tried'] = val;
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
              subtitle: l10n.skillsAppliedScale,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final behavior in widget.config.targetBehaviors) ...[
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
                      const Icon(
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
                  const Divider(color: LogbookColors.panelLight, height: LogbookGaps.medium),
                  // 4a. Drang (0 - 5)
                  _inlineSliderItem(
                    title: l10n.urgeLabel,
                    subtitle: l10n.urgeScale,
                    value: ((currentLog.problemBehaviorsData[behavior]
                                    as Map<String, dynamic>?)?['urge']
                                as num?)
                            ?.toInt() ??
                        0,
                    max: 5,
                    polarity: SliderPolarity.negative,
                    onChanged: (val) {
                      final map = Map<String, dynamic>.from(
                        currentLog.problemBehaviorsData,
                      );
                      final itemMap = Map<String, dynamic>.from(
                        (map[behavior] as Map?) ?? {},
                      );
                      itemMap['urge'] = val;
                      map[behavior] = itemMap;
                      _update((p) => p.copyWith(problemBehaviorsData: map));
                    },
                  ),
                  const SizedBox(height: LogbookGaps.tiny),
                  // 4b. Handlung (toggle)
                  _toggleRow(
                    l10n.actionTakenLabel,
                    (currentLog.problemBehaviorsData[behavior]
                            as Map<String, dynamic>?)?['action'] ==
                        true,
                    (val) {
                      final map = Map<String, dynamic>.from(
                        currentLog.problemBehaviorsData,
                      );
                      final itemMap = Map<String, dynamic>.from(
                        (map[behavior] as Map?) ?? {},
                      );
                      itemMap['action'] = val;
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
    return _sectionCard(
      title: l10n.dailyProtocolSectionHeader,
      icon: Icons.checklist_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 5a. Angenehme Aktivitäten (0 - 5)
          if (_isItemEnabled('pleasant_activities'))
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
          if (_isItemEnabled('exercise'))
            _sliderItem(
              title: l10n.exerciseLabel,
              subtitle: l10n.exerciseScale,
              value: currentLog.exercise,
              max: 6,
              polarity: SliderPolarity.neutral,
              onChanged: (v) => _update((p) => p.copyWith(exercise: v)),
            ),

          // 5c. Therapieaufgaben erledigt? (toggle)
          if (_isItemEnabled('therapy_tasks')) ...[
            _toggleRow(
              l10n.therapyTasksLabel,
              currentLog.therapyTasks,
              (val) => _update((p) => p.copyWith(therapyTasks: val)),
            ),
            const Divider(color: LogbookColors.panelLight, height: LogbookGaps.medium),
          ],

          // 5d. Trinkmenge (number input in ml)
          if (_isItemEnabled('fluid_intake')) ...[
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
                  width: 100,
                  child: TextField(
                    controller: fluidController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: '2000',
                      suffixText: l10n.fluidIntakeUnit,
                      isDense: true,
                      filled: true,
                      fillColor: LogbookColors.panel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(LogbookRadii.small),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (text) {
                      final parsed = int.tryParse(text.trim()) ?? 0;
                      currentLog = currentLog.copyWith(fluidIntakeMl: parsed);
                      _debouncedSave();
                    },
                  ),
                ),
              ],
            ),
            const Divider(color: LogbookColors.panelLight, height: LogbookGaps.medium),
          ],

          // 5e. Menstruation (toggle)
          if (_isItemEnabled('menstruation'))
            _toggleRow(
              l10n.menstruationLabel,
              currentLog.menstruation,
              (val) => _update((p) => p.copyWith(menstruation: val)),
            ),
          for (final item in _customItemsForSection('dailyProtocol')) ...[
            const SizedBox(height: LogbookGaps.medium),
            _buildCustomFieldWidget(item, l10n),
          ],
        ],
      ),
    );
  }

  // ==========================================
  // SUNDAY HIGHLIGHTS: Angenehmstes & Unangenehmstes Ereignis
  // ==========================================
  Widget _buildSundayHighlights(AppLocalizations l10n) {
    return _sectionCard(
      title: l10n.sundayWeeklyHighlights,
      icon: Icons.stars_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Angenehmstes Ereignis der Woche
          Text(
            l10n.mostPleasantWeekLabel,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          if (weeklyPleasantEntries.isNotEmpty)
            DropdownButtonFormField<String>(
              isExpanded: true,
              dropdownColor: LogbookColors.panel,
              hint: Text(l10n.selectFromWeek, style: const TextStyle(fontSize: LogbookFontSizes.textSmall)),
              items: [
                for (final entry in weeklyPleasantEntries)
                  DropdownMenuItem(value: entry, child: Text(entry, style: const TextStyle(fontSize: LogbookFontSizes.textSmall))),
                DropdownMenuItem(
                  value: '__custom__',
                  child: Text(
                    l10n.customEntryOption,
                    style: const TextStyle(color: LogbookColors.aqua, fontSize: LogbookFontSizes.textSmall),
                  ),
                ),
              ],
              onChanged: (val) {
                if (val != null && val != '__custom__') {
                  setState(() {
                    mostPleasantWeeklyController.text = val;
                    currentLog = currentLog.copyWith(mostPleasantWeekly: val);
                  });
                  _saveLog();
                }
              },
            ),
          const SizedBox(height: LogbookGaps.tiny),
          TextField(
            controller: mostPleasantWeeklyController,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: l10n.customEntryOption,
              hintStyle: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              isDense: true,
              filled: true,
              fillColor: LogbookColors.panel,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (text) {
              currentLog = currentLog.copyWith(mostPleasantWeekly: text);
              _debouncedSave();
            },
          ),
          const SizedBox(height: LogbookGaps.medium),

          // Unangenehmstes Ereignis der Woche
          Text(
            l10n.mostUnpleasantWeekLabel,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          if (weeklyDifficultEntries.isNotEmpty)
            DropdownButtonFormField<String>(
              isExpanded: true,
              dropdownColor: LogbookColors.panel,
              hint: Text(l10n.selectFromWeek, style: const TextStyle(fontSize: LogbookFontSizes.textSmall)),
              items: [
                for (final entry in weeklyDifficultEntries)
                  DropdownMenuItem(value: entry, child: Text(entry, style: const TextStyle(fontSize: LogbookFontSizes.textSmall))),
                DropdownMenuItem(
                  value: '__custom__',
                  child: Text(
                    l10n.customEntryOption,
                    style: const TextStyle(color: LogbookColors.coral, fontSize: LogbookFontSizes.textSmall),
                  ),
                ),
              ],
              onChanged: (val) {
                if (val != null && val != '__custom__') {
                  setState(() {
                    mostUnpleasantWeeklyController.text = val;
                    currentLog = currentLog.copyWith(mostUnpleasantWeekly: val);
                  });
                  _saveLog();
                }
              },
            ),
          const SizedBox(height: LogbookGaps.tiny),
          TextField(
            controller: mostUnpleasantWeeklyController,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: l10n.customEntryOption,
              hintStyle: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              isDense: true,
              filled: true,
              fillColor: LogbookColors.panel,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (text) {
              currentLog = currentLog.copyWith(mostUnpleasantWeekly: text);
              _debouncedSave();
            },
          ),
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
        final currentInt = (val as num?)?.toInt() ?? item.min;
        final meaning = item.valueLabels[currentInt];
        final color = item.colorForValue(currentInt);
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
            const SizedBox(height: 2),
            if (meaning != null && meaning.isNotEmpty)
              Text(
                meaning,
                style: TextStyle(
                  color: color,
                  fontSize: LogbookFontSizes.textSmall,
                  fontWeight: FontWeight.w600,
                ),
              ),
            const SizedBox(height: LogbookGaps.tiny),
            Slider(
              value: currentInt.toDouble().clamp(
                    item.min.toDouble(),
                    item.max.toDouble(),
                  ),
              min: item.min.toDouble(),
              max: item.max.toDouble(),
              divisions: (item.max - item.min).clamp(1, 10),
              activeColor: color,
              thumbColor: color,
              inactiveColor: LogbookColors.panelLight,
              onChanged: (newVal) {
                final map = Map<String, dynamic>.from(currentLog.customValues);
                map[item.id] = newVal.round();
                _update((p) => p.copyWith(customValues: map));
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${item.min}${item.valueLabels[item.min] != null ? ' (${item.valueLabels[item.min]})' : ''}',
                  style: const TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
                Text(
                  '$currentInt / ${item.max}',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                Text(
                  '${item.max}${item.valueLabels[item.max] != null ? ' (${item.valueLabels[item.max]})' : ''}',
                  style: const TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ],
            ),
          ],
        );
      case LogItemType.toggle:
        return _toggleRow(
          title,
          val == true,
          (b) {
            final map = Map<String, dynamic>.from(currentLog.customValues);
            map[item.id] = b;
            _update((p) => p.copyWith(customValues: map));
          },
        );
      case LogItemType.number:
        return Row(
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
            SizedBox(
              width: 110,
              child: TextFormField(
                initialValue: val?.toString() ?? '',
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  suffixText: item.unit,
                  isDense: true,
                  filled: true,
                  fillColor: LogbookColors.panel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.medium),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (text) {
                  final parsed = int.tryParse(text.trim()) ?? 0;
                  final map =
                      Map<String, dynamic>.from(currentLog.customValues);
                  map[item.id] = parsed;
                  currentLog = currentLog.copyWith(customValues: map);
                  _debouncedSave();
                },
              ),
            ),
          ],
        );
      case LogItemType.entityGroup:
        return const SizedBox.shrink();
    }
  }

  // ==========================================
  // HELPER WIDGETS
  // ==========================================
  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) =>
      Material(
        color: LogbookColors.deepTeal,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          side: const BorderSide(color: LogbookColors.panelLight),
        ),
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          initiallyExpanded: true,
          tilePadding: LogbookInsets.sectionHeader,
          childrenPadding: LogbookInsets.sectionBody,
          leading: Icon(icon, color: LogbookColors.aqua),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textLarge,
            ),
          ),
          children: [child],
        ),
      );

  Widget _toggleRow(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) =>
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          Switch(
            value: value,
            activeThumbColor: LogbookColors.aqua,
            onChanged: onChanged,
          ),
        ],
      );

  Widget _sliderItem({
    required String title,
    required String subtitle,
    required int value,
    int min = 0,
    required int max,
    required SliderPolarity polarity,
    required ValueChanged<int> onChanged,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: LogbookPaddings.padMedium),
        child: Column(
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
                Text(
                  '$value / $max',
                  style: const TextStyle(
                    color: LogbookColors.mint,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4,
                activeTrackColor: _sliderColor(value, max, polarity),
                inactiveTrackColor: LogbookColors.panelLight,
                thumbColor: _sliderColor(value, max, polarity),
              ),
              child: Slider(
                value: value.toDouble().clamp(min.toDouble(), max.toDouble()),
                min: min.toDouble(),
                max: max.toDouble(),
                divisions: max - min,
                onChanged: (next) => onChanged(next.round()),
              ),
            ),
          ],
        ),
      );

  Widget _inlineSliderItem({
    required String title,
    required String subtitle,
    required int value,
    required int max,
    required SliderPolarity polarity,
    required ValueChanged<int> onChanged,
  }) =>
      Column(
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
              Text(
                '$value / $max',
                style: const TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ],
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
            ),
            child: Slider(
              value: value.toDouble().clamp(0, max.toDouble()),
              min: 0,
              max: max.toDouble(),
              divisions: max,
              activeColor: _sliderColor(value, max, polarity),
              inactiveColor: LogbookColors.panelLight,
              onChanged: (next) => onChanged(next.round()),
            ),
          ),
        ],
      );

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
