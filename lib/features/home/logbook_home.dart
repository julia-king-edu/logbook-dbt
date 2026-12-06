import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../backup/logbook_backup_service.dart';
import '../crisis/emergency_skill_kit.dart';
import '../daily_goal/daily_goal_screen.dart';
import '../daily_protocol/daily_protocol_screen.dart';
import '../notifications/local_check_in_service.dart';
import '../review/review_screen.dart';
import '../shared/app_snackbar.dart';
import '../shared/tab_settings_card.dart';
import '../skills/skills_screen.dart';
import '../tension_curve/tension_curve_screen.dart';
import 'widgets/add_custom_item_wizard_dialog.dart';

part 'widgets/logbook_setup_panel.dart';

class LogbookHome extends StatefulWidget {
  const LogbookHome({
    super.key,
    required this.database,
    this.onLanguageChanged,
    this.onThemeChanged,
  });

  final LogbookDatabase database;
  final ValueChanged<String?>? onLanguageChanged;
  final ValueChanged<String>? onThemeChanged;

  @override
  State<LogbookHome> createState() => _LogbookHomeState();
}

class _LogbookHomeState extends State<LogbookHome> {
  final LogbookConfig config = LogbookConfig();
  int selectedTab = 1; // Default to Curve (Spannungskurve)
  DateTime selectedDate = DateTime.now();
  bool isLoading = true;
  bool isAddingBehavior = false;
  bool isAddingSkill = false;
  bool isAddingBehaviorPartial = false;
  bool isAddingSkillPartial = false;
  final behaviorController = TextEditingController();
  final skillController = TextEditingController();
  final ValueNotifier<int> _tabReselectSignal = ValueNotifier<int>(0);
  bool _hideArchivedBehaviors = false;
  bool _hideArchivedSkills = false;
  final Set<String> _expandedArchivedLayoutSections = {};
  bool _showArchivedReviewLayout = false;

  int _tabIndexForKey(String? key) {
    switch (key) {
      case 'goal':
        return 0;
      case 'curve':
        return 1;
      case 'log':
        return 2;
      case 'review':
        return 3;
      case 'skills':
        return 4;
      default:
        return 1;
    }
  }

  void _handleNotificationPayload() {
    final payload = LocalCheckInService.instance.pendingTabPayload.value;
    if (payload == null || !mounted) return;
    LocalCheckInService.instance.pendingTabPayload.value = null;
    setState(() {
      selectedTab = _tabIndexForKey(payload);
    });
  }

  @override
  void initState() {
    super.initState();
    LocalCheckInService.instance.pendingTabPayload
        .addListener(_handleNotificationPayload);
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final saved = await widget.database.loadConfig();
    if (!mounted) return;
    final pendingPayload = LocalCheckInService.instance.pendingTabPayload.value;
    if (pendingPayload != null) {
      LocalCheckInService.instance.pendingTabPayload.value = null;
    }
    setState(() {
      config.cycle.startHour = saved.cycle.startHour;
      selectedDate = currentCycleDate(saved.cycle.startHour);
      config.targetBehaviors
        ..clear()
        ..addAll(saved.targetBehaviors);
      config.archivedTargetBehaviors
        ..clear()
        ..addAll(saved.archivedTargetBehaviors);
      config.skills
        ..clear()
        ..addAll(saved.skills);
      config.archivedSkills
        ..clear()
        ..addAll(saved.archivedSkills);
      config.layoutItems
        ..clear()
        ..addAll(saved.layoutItems);
      config.crisisPopupWindowMinutes = saved.crisisPopupWindowMinutes;
      config.checkInTimes = saved.checkInTimes;
      config.showCrisisContacts = saved.showCrisisContacts;
      config.trustedContactNumber = saved.trustedContactNumber;
      config.crisisHotlineNumber = saved.crisisHotlineNumber;
      config.languageCode = saved.languageCode;
      config.themeMode = saved.themeMode;
      config.skillsLibrary = saved.skillsLibrary;
      config.dailyGoalMorningTimes = List<String>.from(
        saved.dailyGoalMorningTimes,
      );
      config.dailyGoalEveningTimes = List<String>.from(
        saved.dailyGoalEveningTimes,
      );
      config.curveReminderTimes = List<String>.from(
        saved.curveReminderTimes,
      );
      config.defaultTab = saved.defaultTab;
      config.userName = saved.userName;
      config.userNamePrompted = saved.userNamePrompted;
      config.curveLockMode = saved.curveLockMode;
      config.goalsLockMode = saved.goalsLockMode;
      config.logLockMode = saved.logLockMode;
      config.partialActionBehaviors
        ..clear()
        ..addAll(saved.partialActionBehaviors);
      config.partialThoughtSkills
        ..clear()
        ..addAll(saved.partialThoughtSkills);
      config.reviewLayout
        ..clear()
        ..addAll(saved.reviewLayout);
      config.reviewCollapseIncompleteWeeklyGoals =
          saved.reviewCollapseIncompleteWeeklyGoals;
      config.reviewCollapseIncompleteWeeklyEvents =
          saved.reviewCollapseIncompleteWeeklyEvents;
      config.reviewShowDailyGoalsInWeeklyGoals =
          saved.reviewShowDailyGoalsInWeeklyGoals;
      config.reviewShowDailyEntriesInWeeklyEvents =
          saved.reviewShowDailyEntriesInWeeklyEvents;
      config.reviewDaysSinceBehavior = saved.reviewDaysSinceBehavior;
      selectedTab = _tabIndexForKey(pendingPayload ?? saved.defaultTab);
      isLoading = false;
    });
  }

  Future<void> _editUserName(AppLocalizations l10n) async {
    final controller = TextEditingController(text: config.userName);
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: LogbookColors.deepTeal,
        title: Text(l10n.userNameLabel),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: l10n.userNameHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          if (config.userName.trim().isNotEmpty)
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, ''),
              child: Text(l10n.clearAction),
            ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null || !mounted) return;
    setState(() {
      config.userName = result.trim();
      config.userNamePrompted = true;
    });
    await _saveConfig();
  }

  Widget _userNameCard(AppLocalizations l10n) {
    final trimmed = config.userName.trim();
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: LogbookColors.aqua.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(LogbookRadii.medium),
            ),
            child: Icon(
              Icons.person_outline_rounded,
              color: LogbookColors.aqua,
              size: 20,
            ),
          ),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.userNameLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  trimmed.isNotEmpty ? trimmed : l10n.notSetLabel,
                  style: TextStyle(
                    color: trimmed.isNotEmpty
                        ? LogbookColors.mint
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _editUserName(l10n),
            child: Text(
              l10n.edit,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveConfig() async {
    await widget.database.saveConfig(config);
  }

  @override
  void dispose() {
    LocalCheckInService.instance.pendingTabPayload
        .removeListener(_handleNotificationPayload);
    behaviorController.dispose();
    skillController.dispose();
    _tabReselectSignal.dispose();
    super.dispose();
  }

  Future<void> showCycleEditor(AppLocalizations l10n) async {
    var selectedHour = config.cycle.startHour;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: LogbookColors.deepTeal,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: LogbookInsets.dialog,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textTitle,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.dayCycleSubtitle,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: LogbookGaps.large),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${selectedHour.toString().padLeft(2, '0')}:00 - ${selectedHour.toString().padLeft(2, '0')}:00',
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textHuge,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
                ],
              ),
              Slider(
                value: selectedHour.toDouble(),
                min: 0,
                max: 12,
                divisions: 12,
                activeColor: LogbookColors.aqua,
                inactiveColor: LogbookColors.panelLight,
                onChanged: (value) =>
                    setSheetState(() => selectedHour = value.round()),
              ),
              const SizedBox(height: LogbookGaps.small),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    config.cycle.startHour = selectedHour;
                    final cycleToday = currentCycleDate(selectedHour);
                    if (DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      selectedDate.day,
                    ).isAfter(cycleToday)) {
                      selectedDate = cycleToday;
                    }
                    await _saveConfig();
                    if (context.mounted) Navigator.pop(context);
                    if (mounted) setState(() {});
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: LogbookColors.aqua,
                    foregroundColor: LogbookColors.ink,
                    padding: LogbookInsets.cardTight,
                  ),
                  child: Text(
                    l10n.saveDayCycle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> addItem({required bool behavior}) async {
    final l10n = AppLocalizations.of(context);
    final controller = behavior ? behaviorController : skillController;
    final value = controller.text.trim();
    if (value.isEmpty) {
      showAppSnackBar(context, l10n.nameCannotBeBlankOrDuplicate);
      return;
    }

    final existingActive = behavior ? config.targetBehaviors : config.skills;
    final existingArchived =
        behavior ? config.archivedTargetBehaviors : config.archivedSkills;

    if (existingActive.any(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    )) {
      showAppSnackBar(context, l10n.nameCannotBeBlankOrDuplicate);
      return;
    }

    final archivedIndex = existingArchived.indexWhere(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    );

    setState(() {
      final String targetName;
      if (archivedIndex != -1) {
        final restored = existingArchived.removeAt(archivedIndex);
        existingActive.add(restored);
        targetName = restored;
      } else {
        existingActive.add(value);
        targetName = value;
      }
      final partialSet = behavior
          ? config.partialActionBehaviors
          : config.partialThoughtSkills;
      final allowPartial =
          behavior ? isAddingBehaviorPartial : isAddingSkillPartial;
      if (allowPartial) {
        partialSet.add(targetName);
      } else {
        partialSet.remove(targetName);
      }
      controller.clear();
      if (behavior) {
        isAddingBehavior = false;
        isAddingBehaviorPartial = false;
      } else {
        isAddingSkill = false;
        isAddingSkillPartial = false;
      }
    });
    await _saveConfig();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              )
            : IndexedStack(
                index: selectedTab,
                children: [
                  DailyGoalScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 0,
                    closeSettingsSignal: _tabReselectSignal,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'goal', expanded, onClose),
                  ),
                  TensionCurveScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 1,
                    closeSettingsSignal: _tabReselectSignal,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'curve', expanded, onClose),
                  ),
                  DailyProtocolScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 2,
                    closeSettingsSignal: _tabReselectSignal,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'log', expanded, onClose),
                  ),
                  ReviewScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 3,
                    closeSettingsSignal: _tabReselectSignal,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'review', expanded, onClose),
                  ),
                  SkillsScreen(
                    config: config,
                    database: widget.database,
                  ),
                ],
              ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (index) {
            if (index == selectedTab) {
              _tabReselectSignal.value++;
            } else {
              setState(() => selectedTab = index);
            }
          },
          backgroundColor: LogbookColors.deepTeal,
          indicatorColor: LogbookColors.panelLight,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.flag_outlined),
              selectedIcon: Icon(
                Icons.flag_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.dailyGoalTab,
            ),
            NavigationDestination(
              icon: const Icon(Icons.show_chart_rounded),
              selectedIcon: Icon(
                Icons.show_chart_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navCurve,
            ),
            NavigationDestination(
              icon: const Icon(Icons.waves_rounded),
              selectedIcon: Icon(
                Icons.waves_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navLog,
            ),
            NavigationDestination(
              icon: const Icon(Icons.analytics_outlined),
              selectedIcon: Icon(
                Icons.analytics_outlined,
                color: LogbookColors.aqua,
              ),
              label: l10n.navReview,
            ),
            NavigationDestination(
              icon: const Icon(Icons.psychology_alt_outlined),
              selectedIcon: Icon(
                Icons.psychology_alt_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navSkills,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'emergency_kit_fab',
        onPressed: () => showEmergencySkillKit(
          context,
          showContacts: config.showCrisisContacts,
          config: config,
          database: widget.database,
        ),
        backgroundColor: LogbookColors.coral,
        foregroundColor: LogbookColors.ink,
        tooltip: l10n.openEmergencyKit,
        child: const Icon(Icons.favorite_rounded),
      ),
    );
  }


  void _updateState(VoidCallback fn) => setState(fn);
}
