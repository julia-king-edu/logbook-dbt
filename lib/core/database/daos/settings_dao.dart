import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/log_item_config.dart';
import '../../models/logbook_config.dart';
import '../../../features/skills/models/skill_models.dart';
import '../db_json_helpers.dart';
import '../logbook_database.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [LogbookSettings])
class SettingsDao extends DatabaseAccessor<LogbookDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Future<LogbookConfig> loadConfig() async {
    final row = await select(logbookSettings).getSingleOrNull();
    if (row == null) {
      final config = LogbookConfig();
      await saveConfig(config);
      return config;
    }

    final fallbackLang = row.languageCode ?? 'de';
    final (behaviors, archivedBehaviors, partialBehaviors) =
        _decodeListWithArchived(
          row.targetBehaviors,
          LogbookConfig.defaultTargetBehaviorsForLanguage(fallbackLang).first,
        );
    final (skills, archivedSkills, partialSkills) =
        _decodeListWithArchived(
          row.skills,
          LogbookConfig.defaultSkillsForLanguage(fallbackLang).first,
        );

    final skillsLibrary = SkillLibraryState.decodeJson(row.skillsLibraryJson);
    final checkInTimes = row.checkInTimesJson != null
        ? decodeDbStringList(row.checkInTimesJson!)
        : (SkillLibraryState.extractLegacyCheckInTimes(
                decodeDbMap(row.skillsLibraryJson),
              ) ??
              const ['20:00']);

    final config =
        LogbookConfig(cycle: DayCycleConfig(startHour: row.dayStartHour))
          ..targetBehaviors.clear()
          ..targetBehaviors.addAll(behaviors)
          ..archivedTargetBehaviors.clear()
          ..archivedTargetBehaviors.addAll(archivedBehaviors)
          ..partialActionBehaviors.clear()
          ..partialActionBehaviors.addAll(partialBehaviors)
          ..skills.clear()
          ..skills.addAll(skills)
          ..archivedSkills.clear()
          ..archivedSkills.addAll(archivedSkills)
          ..partialThoughtSkills.clear()
          ..partialThoughtSkills.addAll(partialSkills)
          ..crisisPopupWindowMinutes = row.crisisPopupWindowMinutes
          ..showCrisisContacts = row.showCrisisContacts
          ..trustedContactNumber = row.trustedContactNumber
          ..crisisHotlineNumber = row.crisisHotlineNumber
          ..languageCode = row.languageCode
          ..themeMode = row.themeMode
          ..skillsLibrary = skillsLibrary
          ..checkInTimes = checkInTimes
          ..dailyGoalMorningTimes = decodeDbStringList(
            row.dailyGoalMorningTimes,
          )
          ..dailyGoalEveningTimes = decodeDbStringList(
            row.dailyGoalEveningTimes,
          )
          ..curveReminderTimes = decodeDbStringList(row.curveReminderTimes)
          ..defaultTab = row.defaultTab
          ..userName = row.userName
          ..userNamePrompted = row.userNamePrompted
          ..curveLockMode = row.curveLockMode
          ..goalsLockMode = row.goalsLockMode
          ..logLockMode = row.logLockMode
          ..showDissociationDiary = row.showDissociationDiary
          ..showTensionDotNumbers = row.showTensionDotNumbers
          ..showDissociationDotNumbers = row.showDissociationDotNumbers;

    final layout = _decodeLayout(row.logLayoutJson);
    config.layoutItems
      ..clear()
      ..addAll(layout);
    _applyReviewSettingsJson(config, row.reviewSettingsJson);

    return config;
  }

  Future<void> saveConfig(LogbookConfig config) async {
    await into(logbookSettings).insertOnConflictUpdate(
      LogbookSettingsCompanion.insert(
        id: const Value(1),
        dayStartHour: Value(config.cycle.startHour),
        targetBehaviors: Value(
          jsonEncode({
            'active': config.targetBehaviors,
            'archived': config.archivedTargetBehaviors,
            if (config.partialActionBehaviors.isNotEmpty)
              'partial': config.partialActionBehaviors.toList(),
          }),
        ),
        skills: Value(
          jsonEncode({
            'active': config.skills,
            'archived': config.archivedSkills,
            if (config.partialThoughtSkills.isNotEmpty)
              'partial': config.partialThoughtSkills.toList(),
          }),
        ),
        crisisPopupWindowMinutes: Value(config.crisisPopupWindowMinutes),
        showCrisisContacts: Value(config.showCrisisContacts),
        trustedContactNumber: Value(config.trustedContactNumber),
        crisisHotlineNumber: Value(config.crisisHotlineNumber),
        languageCode: Value(config.languageCode),
        themeMode: Value(config.themeMode),
        logLayoutJson: Value(
          jsonEncode(config.layoutItems.map((e) => e.toJson()).toList()),
        ),
        skillsLibraryJson: Value(config.skillsLibrary.encodeJson()),
        checkInTimesJson: Value(jsonEncode(config.checkInTimes)),
        dailyGoalMorningTimes: Value(jsonEncode(config.dailyGoalMorningTimes)),
        dailyGoalEveningTimes: Value(jsonEncode(config.dailyGoalEveningTimes)),
        curveReminderTimes: Value(jsonEncode(config.curveReminderTimes)),
        defaultTab: Value(config.defaultTab),
        userName: Value(config.userName),
        userNamePrompted: Value(config.userNamePrompted),
        curveLockMode: Value(config.curveLockMode),
        goalsLockMode: Value(config.goalsLockMode),
        logLockMode: Value(config.logLockMode),
        reviewSettingsJson: Value(jsonEncode(encodeReviewSettings(config))),
        showDissociationDiary: Value(config.showDissociationDiary),
        showTensionDotNumbers: Value(config.showTensionDotNumbers),
        showDissociationDotNumbers: Value(config.showDissociationDotNumbers),
      ),
    );
  }

  static Map<String, dynamic> encodeReviewSettings(LogbookConfig config) => {
    'layout': config.reviewLayout.map((e) => e.toJson()).toList(),
    'collapseIncompleteWeeklyGoals': config.reviewCollapseIncompleteWeeklyGoals,
    'collapseIncompleteWeeklyEvents':
        config.reviewCollapseIncompleteWeeklyEvents,
    'showDailyGoalsInWeeklyGoals': config.reviewShowDailyGoalsInWeeklyGoals,
    'showDailyEntriesInWeeklyEvents':
        config.reviewShowDailyEntriesInWeeklyEvents,
    'daysSinceBehavior': config.reviewDaysSinceBehavior,
    'logSectionOrder': config.logSectionOrder,
    'setupCompleted': config.setupCompleted,
    'weekStartDay': config.weekStartDay,
    'curveIntervalMinutes': config.curveIntervalMinutes,
    if (config.lastBackupAtMillis != null)
      'lastBackupAtMillis': config.lastBackupAtMillis,
  };

  void _applyReviewSettingsJson(LogbookConfig config, String raw) {
    if (raw.isEmpty || raw == '{}') return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        applyReviewSettingsMap(config, Map<String, dynamic>.from(decoded));
      }
    } catch (_) {}
  }

  static void applyReviewSettingsMap(
    LogbookConfig config,
    Map<String, dynamic> map,
  ) {
    if (map['layout'] is List) {
      final parsed = (map['layout'] as List)
          .whereType<Map>()
          .map((e) => ReviewBlockConfig.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      final knownIds = parsed.map((e) => e.id).toSet();
      for (final def in ReviewBlockConfig.defaultLayout()) {
        if (!knownIds.contains(def.id)) {
          parsed.add(def);
        }
      }
      if (parsed.isNotEmpty) {
        config.reviewLayout
          ..clear()
          ..addAll(parsed);
      }
    }
    if (map['collapseIncompleteWeeklyGoals'] is bool) {
      config.reviewCollapseIncompleteWeeklyGoals =
          map['collapseIncompleteWeeklyGoals'] as bool;
    }
    if (map['collapseIncompleteWeeklyEvents'] is bool) {
      config.reviewCollapseIncompleteWeeklyEvents =
          map['collapseIncompleteWeeklyEvents'] as bool;
    }
    if (map['showDailyGoalsInWeeklyGoals'] is bool) {
      config.reviewShowDailyGoalsInWeeklyGoals =
          map['showDailyGoalsInWeeklyGoals'] as bool;
    }
    if (map['showDailyEntriesInWeeklyEvents'] is bool) {
      config.reviewShowDailyEntriesInWeeklyEvents =
          map['showDailyEntriesInWeeklyEvents'] as bool;
    }
    if (map['daysSinceBehavior'] is String) {
      config.reviewDaysSinceBehavior = map['daysSinceBehavior'] as String;
    }
    if (map['logSectionOrder'] is List) {
      final valid = LogbookConfig.defaultLogSectionOrder.toSet();
      final parsed = (map['logSectionOrder'] as List)
          .map((e) => e.toString())
          .where((id) => valid.contains(id))
          .toList();
      final seen = parsed.toSet();
      for (final def in LogbookConfig.defaultLogSectionOrder) {
        if (!seen.contains(def)) parsed.add(def);
      }
      config.logSectionOrder
        ..clear()
        ..addAll(parsed);
    }
    if (map['setupCompleted'] is bool) {
      config.setupCompleted = map['setupCompleted'] as bool;
    }
    if (map['weekStartDay'] is int) {
      final w = map['weekStartDay'] as int;
      if (w >= DateTime.monday && w <= DateTime.sunday) {
        config.weekStartDay = w;
      }
    }
    if (map['curveIntervalMinutes'] is int) {
      final v = map['curveIntervalMinutes'] as int;
      if (v == 30 || v == 60 || v == 120) {
        config.curveIntervalMinutes = v;
      }
    }
    if (map['lastBackupAtMillis'] is int) {
      config.lastBackupAtMillis = map['lastBackupAtMillis'] as int;
    }
  }

  List<LogItemConfig> _decodeLayout(String raw) {
    if (raw.isEmpty || raw == '[]') return LogItemConfig.defaultLayout();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map>()
            .map(
              (item) => LogItemConfig.fromJson(Map<String, dynamic>.from(item)),
            )
            .where(
              (item) =>
                  !(item.section == 'whatHappened' &&
                      item.type != LogItemType.text),
            )
            .toList();
      }
    } catch (_) {}
    return LogItemConfig.defaultLayout();
  }

  (List<String>, List<String>, Set<String>) _decodeListWithArchived(
    String value,
    String fallback,
  ) {
    try {
      final decoded = jsonDecode(value);
      if (decoded is Map) {
        final active =
            (decoded['active'] as List?)
                ?.whereType<String>()
                .where((item) => item.isNotEmpty)
                .toList() ??
            [];
        final archived =
            (decoded['archived'] as List?)
                ?.whereType<String>()
                .where((item) => item.isNotEmpty)
                .toList() ??
            [];
        final partial =
            (decoded['partial'] as List?)
                ?.whereType<String>()
                .where((item) => item.isNotEmpty)
                .toSet() ??
            <String>{};
        return (
          active.isNotEmpty
              ? active
              : (fallback.isEmpty ? <String>[] : [fallback]),
          archived,
          partial,
        );
      }
      if (decoded is List) {
        final active = decoded
            .whereType<String>()
            .where((item) => item.isNotEmpty)
            .toList();
        return (
          active.isNotEmpty
              ? active
              : (fallback.isEmpty ? <String>[] : [fallback]),
          <String>[],
          <String>{},
        );
      }
    } catch (_) {}
    return (
      fallback.isEmpty ? <String>[] : [fallback],
      <String>[],
      <String>{},
    );
  }
}
