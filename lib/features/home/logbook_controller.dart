import 'package:flutter/foundation.dart';

import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../../core/utils/date_key.dart';

/// Central [ChangeNotifier] state controller for [LogbookHome], managing
/// persisted [LogbookConfig], active tab selection, cycle-aware date
/// selection, and tab-reselect signals.
class LogbookController extends ChangeNotifier {
  LogbookController({
    required this.database,
    DateTime? initialDate,
  }) : selectedDate = initialDate ?? DateTime.now();

  final LogbookDatabase database;

  final LogbookConfig config = LogbookConfig();
  int selectedTab = 1;
  DateTime selectedDate;
  bool isLoading = true;
  final ValueNotifier<int> tabReselectSignal = ValueNotifier<int>(0);

  int tabIndexForKey(String? key) {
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

  Future<void> loadConfig({String? pendingPayload}) async {
    final saved = await database.loadConfig();
    _applyConfig(saved);
    selectedDate = currentCycleDate(saved.cycle.startHour);
    selectedTab = tabIndexForKey(pendingPayload ?? saved.defaultTab);
    isLoading = false;
    notifyListeners();
  }

  void _applyConfig(LogbookConfig saved) {
    config.cycle.startHour = saved.cycle.startHour;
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
    config.logSectionOrder
      ..clear()
      ..addAll(saved.logSectionOrder);
    config.setupCompleted = saved.setupCompleted;
    config.weekStartDay = saved.weekStartDay;
    config.curveIntervalMinutes = saved.curveIntervalMinutes;
    config.lastBackupAtMillis = saved.lastBackupAtMillis;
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
    config.showDissociationDiary = saved.showDissociationDiary;
    config.showTensionDotNumbers = saved.showTensionDotNumbers;
    config.showDissociationDotNumbers = saved.showDissociationDotNumbers;
  }

  Future<void> saveConfig() async {
    await database.saveConfig(config);
    notifyListeners();
  }

  void selectTab(int index) {
    if (index == selectedTab) {
      tabReselectSignal.value++;
    } else {
      selectedTab = index;
      notifyListeners();
    }
  }

  void selectTabByKey(String? key) {
    selectedTab = tabIndexForKey(key);
    notifyListeners();
  }

  void setDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  Future<void> setDayCycleStartHour(int startHour) async {
    config.cycle.startHour = startHour;
    final cycleToday = currentCycleDate(startHour);
    if (DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
    ).isAfter(cycleToday)) {
      selectedDate = cycleToday;
    }
    await saveConfig();
  }

  Future<void> setUserName(String name) async {
    config.userName = name.trim();
    config.userNamePrompted = true;
    await saveConfig();
  }

  /// Adds or restores a tracked behavior/skill. Returns `false` if [rawName]
  /// is blank or already exists in active items.
  Future<bool> addTrackedItem({
    required bool behavior,
    required String rawName,
    required bool allowPartial,
  }) async {
    final value = rawName.trim();
    if (value.isEmpty) return false;

    final existingActive = behavior ? config.targetBehaviors : config.skills;
    final existingArchived =
        behavior ? config.archivedTargetBehaviors : config.archivedSkills;

    if (existingActive.any(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    )) {
      return false;
    }

    final archivedIndex = existingArchived.indexWhere(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    );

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
    if (allowPartial) {
      partialSet.add(targetName);
    } else {
      partialSet.remove(targetName);
    }

    await saveConfig();
    return true;
  }

  @override
  void dispose() {
    tabReselectSignal.dispose();
    super.dispose();
  }
}
