import 'dart:io';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

import '../../features/skills/models/skill_models.dart';
import '../models/log_item_config.dart';
import '../models/logbook_config.dart';
import '../models/crisis_analysis.dart';
import '../models/daily_log.dart';
import '../models/tension_point.dart';

part 'logbook_database.g.dart';

class LogbookSettings extends Table {
  IntColumn get id => integer()();
  IntColumn get dayStartHour => integer().withDefault(const Constant(4))();
  TextColumn get targetBehaviors =>
      text().withDefault(const Constant('["Selbstverletzung"]'))();
  TextColumn get skills =>
      text().withDefault(const Constant('["Gedankenstopp"]'))();
  IntColumn get crisisPopupWindowMinutes =>
      integer().withDefault(const Constant(90))();
  BoolColumn get showCrisisContacts =>
      boolean().withDefault(const Constant(true))();
  TextColumn get trustedContactNumber =>
      text().withDefault(const Constant(''))();
  TextColumn get crisisHotlineNumber =>
      text().withDefault(const Constant(''))();
  TextColumn get languageCode => text().nullable()();
  TextColumn get themeMode =>
      text().withDefault(const Constant('system_material_you'))();
  TextColumn get logLayoutJson => text().withDefault(const Constant('[]'))();
  TextColumn get skillsLibraryJson =>
      text().withDefault(const Constant('{}'))();
  TextColumn get checkInTimesJson => text().nullable()();
  TextColumn get dailyGoalMorningTimes =>
      text().withDefault(const Constant('["06:00"]'))();
  TextColumn get dailyGoalEveningTimes =>
      text().withDefault(const Constant('[]'))();
  TextColumn get curveReminderTimes =>
      text().withDefault(const Constant('["10:00","17:00"]'))();
  TextColumn get defaultTab =>
      text().withDefault(const Constant('curve'))();
  TextColumn get userName => text().withDefault(const Constant(''))();
  BoolColumn get userNamePrompted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get curveLockMode =>
      text().withDefault(const Constant('on_if_entry'))();
  TextColumn get goalsLockMode =>
      text().withDefault(const Constant('empty_unlocked'))();
  TextColumn get logLockMode =>
      text().withDefault(const Constant('past_days'))();
  TextColumn get reviewSettingsJson =>
      text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CrisisAnalyses extends Table {
  TextColumn get crisisKey => text()();
  IntColumn get dayKey => integer()();
  IntColumn get hour => integer()();
  IntColumn get tension => integer()();
  TextColumn get situation => text().withDefault(const Constant(''))();
  TextColumn get thoughts => text().withDefault(const Constant(''))();
  TextColumn get feelings => text().withDefault(const Constant(''))();
  TextColumn get behavior => text().withDefault(const Constant(''))();
  TextColumn get consequences => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {crisisKey};
}

class DailyLogs extends Table {
  IntColumn get dayKey => integer()();
  TextColumn get dailyGoal => text().withDefault(const Constant(''))();
  BoolColumn get dailyGoalAchieved => boolean().nullable()();
  TextColumn get pleasantEvents => text().withDefault(const Constant(''))();
  TextColumn get difficultEvents => text().withDefault(const Constant(''))();
  TextColumn get selfEfficacyMoment => text().withDefault(const Constant(''))();
  IntColumn get distress => integer().withDefault(const Constant(0))();
  IntColumn get selfCompassion => integer().withDefault(const Constant(0))();
  IntColumn get suicidalIdeation => integer().withDefault(const Constant(0))();
  IntColumn get dissociation => integer().withDefault(const Constant(0))();
  IntColumn get sleepQuality => integer().withDefault(const Constant(0))();
  TextColumn get newWaysJson => text().withDefault(const Constant('{}'))();
  IntColumn get skillsApplied => integer().withDefault(const Constant(0))();
  IntColumn get therapyTrust => integer().withDefault(const Constant(0))();
  TextColumn get problemBehaviorsJson =>
      text().withDefault(const Constant('{}'))();
  IntColumn get pleasantActivities => integer().withDefault(const Constant(0))();
  IntColumn get exerciseLevel => integer().withDefault(const Constant(0))();
  BoolColumn get therapyTasksDone =>
      boolean().withDefault(const Constant(false))();
  IntColumn get fluidIntakeMl => integer().withDefault(const Constant(0))();
  BoolColumn get menstruation =>
      boolean().withDefault(const Constant(false))();
  TextColumn get mostPleasantWeekly => text().withDefault(const Constant(''))();
  TextColumn get mostUnpleasantWeekly =>
      text().withDefault(const Constant(''))();
  TextColumn get customValuesJson =>
      text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {dayKey};
}

class TensionLogs extends Table {
  IntColumn get dayKey => integer()();
  IntColumn get hour => integer()();
  IntColumn get tension => integer()();
  IntColumn get loggedAtMillis => integer()();

  @override
  Set<Column<Object>> get primaryKey => {dayKey, hour};
}

@DriftDatabase(
  tables: [LogbookSettings, CrisisAnalyses, DailyLogs, TensionLogs],
)
class LogbookDatabase extends _$LogbookDatabase {
  LogbookDatabase(super.e);

  @override
  int get schemaVersion => 16;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(
          logbookSettings,
          logbookSettings.crisisPopupWindowMinutes,
        );
        await m.addColumn(logbookSettings, logbookSettings.showCrisisContacts);
        await m.createTable(crisisAnalyses);
      }
      if (from < 3) {
        await m.createTable(dailyLogs);
      }
      if (from < 4) {
        await m.createTable(tensionLogs);
      }
      if (from < 5) {
        await m.addColumn(logbookSettings, logbookSettings.languageCode);
      }
      if (from < 6) {
        await m.addColumn(logbookSettings, logbookSettings.logLayoutJson);
        await m.addColumn(dailyLogs, dailyLogs.selfEfficacyMoment);
        await m.addColumn(dailyLogs, dailyLogs.sleepQuality);
        await m.addColumn(dailyLogs, dailyLogs.newWaysJson);
        await m.addColumn(dailyLogs, dailyLogs.skillsApplied);
        await m.addColumn(dailyLogs, dailyLogs.therapyTrust);
        await m.addColumn(dailyLogs, dailyLogs.problemBehaviorsJson);
        await m.addColumn(dailyLogs, dailyLogs.pleasantActivities);
        await m.addColumn(dailyLogs, dailyLogs.exerciseLevel);
        await m.addColumn(dailyLogs, dailyLogs.therapyTasksDone);
        await m.addColumn(dailyLogs, dailyLogs.fluidIntakeMl);
        await m.addColumn(dailyLogs, dailyLogs.menstruation);
        await m.addColumn(dailyLogs, dailyLogs.mostPleasantWeekly);
        await m.addColumn(dailyLogs, dailyLogs.mostUnpleasantWeekly);
        await m.addColumn(dailyLogs, dailyLogs.customValuesJson);
      }
      if (from < 7) {
        await m.addColumn(logbookSettings, logbookSettings.themeMode);
      }
      if (from < 8) {
        await m.addColumn(logbookSettings, logbookSettings.skillsLibraryJson);
      }
      if (from < 9) {
        await m.addColumn(
          logbookSettings,
          logbookSettings.trustedContactNumber,
        );
        await m.addColumn(
          logbookSettings,
          logbookSettings.crisisHotlineNumber,
        );
      }
      if (from < 10) {
        await m.addColumn(
          logbookSettings,
          logbookSettings.dailyGoalMorningTimes,
        );
        await m.addColumn(
          logbookSettings,
          logbookSettings.dailyGoalEveningTimes,
        );
        await m.addColumn(dailyLogs, dailyLogs.dailyGoal);
        await m.addColumn(dailyLogs, dailyLogs.dailyGoalAchieved);
      }
      if (from < 11) {
        await m.addColumn(
          logbookSettings,
          logbookSettings.curveReminderTimes,
        );
        await m.addColumn(
          logbookSettings,
          logbookSettings.defaultTab,
        );
      }
      if (from < 12) {
        await m.addColumn(logbookSettings, logbookSettings.userName);
        await m.addColumn(logbookSettings, logbookSettings.userNamePrompted);
      }
      if (from < 13) {
        await m.addColumn(logbookSettings, logbookSettings.checkInTimesJson);
        await m.dropColumn(logbookSettings, 'hydration_tracked');
        await m.dropColumn(logbookSettings, 'sleep_hours');
      }
      if (from < 15) {
        final cols = await customSelect(
          'PRAGMA table_info(logbook_settings)',
        ).get();
        final colNames = cols.map((row) => row.data['name'] as String).toSet();
        if (!colNames.contains('check_in_times_json')) {
          await m.addColumn(logbookSettings, logbookSettings.checkInTimesJson);
        }
        if (!colNames.contains('curve_lock_mode')) {
          await m.addColumn(logbookSettings, logbookSettings.curveLockMode);
        }
        if (!colNames.contains('goals_lock_mode')) {
          await m.addColumn(logbookSettings, logbookSettings.goalsLockMode);
        }
        if (!colNames.contains('log_lock_mode')) {
          await m.addColumn(logbookSettings, logbookSettings.logLockMode);
        }
        if (colNames.contains('hydration_tracked')) {
          await m.dropColumn(logbookSettings, 'hydration_tracked');
        }
        if (colNames.contains('sleep_hours')) {
          await m.dropColumn(logbookSettings, 'sleep_hours');
        }
      }
      if (from < 16) {
        final cols = await customSelect(
          'PRAGMA table_info("logbook_settings")',
        ).get();
        final colNames = cols.map((row) => row.data['name'] as String).toSet();
        if (!colNames.contains('review_settings_json')) {
          await m.addColumn(logbookSettings, logbookSettings.reviewSettingsJson);
        }
      }
    },
    beforeOpen: (details) async {
      final tableCheck = await customSelect(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='logbook_settings'",
      ).get();
      if (tableCheck.isEmpty) {
        await createMigrator().createAll();
      }
    },
  );

  Future<LogbookConfig> loadConfig() async {
    final row = await select(logbookSettings).getSingleOrNull();
    if (row == null) {
      final config = LogbookConfig();
      await saveConfig(config);
      return config;
    }

    final (behaviors, archivedBehaviors, partialBehaviors) =
        _decodeListWithArchived(row.targetBehaviors, 'Selbstverletzung');
    final (skills, archivedSkills, partialSkills) =
        _decodeListWithArchived(row.skills, 'Gedankenstopp');

    final skillsLibrary = SkillLibraryState.decodeJson(row.skillsLibraryJson);
    final checkInTimes = row.checkInTimesJson != null
        ? _decodeStringList(row.checkInTimesJson!)
        : List<String>.from(skillsLibrary.checkInTimes);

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
          ..dailyGoalMorningTimes = _decodeStringList(row.dailyGoalMorningTimes)
          ..dailyGoalEveningTimes = _decodeStringList(row.dailyGoalEveningTimes)
          ..curveReminderTimes = _decodeStringList(row.curveReminderTimes)
          ..defaultTab = row.defaultTab
          ..userName = row.userName
          ..userNamePrompted = row.userNamePrompted
          ..curveLockMode = row.curveLockMode
          ..goalsLockMode = row.goalsLockMode
          ..logLockMode = row.logLockMode;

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
        reviewSettingsJson: Value(jsonEncode(_encodeReviewSettings(config))),
      ),
    );
  }

  Future<CrisisAnalysis?> loadCrisisAnalysis(String crisisKey) async {
    final row = await (select(
      crisisAnalyses,
    )..where((table) => table.crisisKey.equals(crisisKey))).getSingleOrNull();
    if (row == null) return null;
    return CrisisAnalysis(
      crisisKey: row.crisisKey,
      dayKey: row.dayKey,
      hour: row.hour,
      tension: row.tension,
      situation: row.situation,
      thoughts: row.thoughts,
      feelings: row.feelings,
      behavior: row.behavior,
      consequences: row.consequences,
    );
  }

  Future<List<CrisisAnalysis>> loadCrisisAnalyses() async {
    final rows = await select(crisisAnalyses).get();
    return rows
        .map(
          (row) => CrisisAnalysis(
            crisisKey: row.crisisKey,
            dayKey: row.dayKey,
            hour: row.hour,
            tension: row.tension,
            situation: row.situation,
            thoughts: row.thoughts,
            feelings: row.feelings,
            behavior: row.behavior,
            consequences: row.consequences,
          ),
        )
        .toList();
  }

  Future<void> saveCrisisAnalysis(CrisisAnalysis analysis) async {
    await into(crisisAnalyses).insertOnConflictUpdate(
      CrisisAnalysesCompanion.insert(
        crisisKey: analysis.crisisKey,
        dayKey: analysis.dayKey,
        hour: analysis.hour,
        tension: analysis.tension,
        situation: Value(analysis.situation),
        thoughts: Value(analysis.thoughts),
        feelings: Value(analysis.feelings),
        behavior: Value(analysis.behavior),
        consequences: Value(analysis.consequences),
      ),
    );
  }

  Future<DailyProtocolLog?> loadDailyLog(int dayKey) async {
    final row = await (select(
      dailyLogs,
    )..where((table) => table.dayKey.equals(dayKey))).getSingleOrNull();
    if (row == null) return null;
    return _rowToDailyLog(row);
  }

  Future<Map<int, DailyProtocolLog>> loadDailyLogs() async {
    final rows = await select(dailyLogs).get();
    return {
      for (final row in rows) row.dayKey: _rowToDailyLog(row),
    };
  }

  DailyProtocolLog _rowToDailyLog(DailyLog row) {
    final customMap = _decodeMap(row.customValuesJson);
    final recordedRaw = customMap.remove('_recorded');
    final dailyGoalStatusRaw = customMap.remove('_dailyGoalStatus');
    final weeklyGoalsRaw = customMap.remove('_weeklyGoals');
    final therapyTasksStatusRaw = customMap.remove('_therapyTasksStatus');
    final Set<String>? recorded =
        recordedRaw is List ? recordedRaw.cast<String>().toSet() : null;

    bool wasRecorded(String key) =>
        recorded == null ? true : recorded.contains(key);

    final dailyGoalStatus =
        GoalStatus.fromValue(dailyGoalStatusRaw) ??
        GoalStatus.fromValue(row.dailyGoalAchieved);
    final therapyTasksStatus =
        GoalStatus.fromValue(therapyTasksStatusRaw) ??
        (wasRecorded('therapyTasks')
            ? GoalStatus.fromValue(row.therapyTasksDone)
            : null);
    final weeklyGoals = weeklyGoalsRaw is List
        ? weeklyGoalsRaw
              .whereType<Map>()
              .map((e) => WeeklyGoal.fromJson(Map<String, dynamic>.from(e)))
              .toList()
        : const <WeeklyGoal>[];

    return DailyProtocolLog(
      dayKey: row.dayKey,
      dailyGoal: row.dailyGoal,
      dailyGoalAchieved: row.dailyGoalAchieved,
      dailyGoalStatus: dailyGoalStatus,
      weeklyGoals: weeklyGoals,
      pleasantEvents: _decodeText(row.pleasantEvents),
      difficultEvents: _decodeText(row.difficultEvents),
      selfEfficacyMoment: row.selfEfficacyMoment,
      distress: wasRecorded('distress') ? row.distress : null,
      selfCompassion: wasRecorded('selfCompassion') ? row.selfCompassion : null,
      suicidalIdeation:
          wasRecorded('suicidalIdeation') ? row.suicidalIdeation : null,
      dissociation: wasRecorded('dissociation') ? row.dissociation : null,
      sleepQuality: wasRecorded('sleepQuality') ? row.sleepQuality : null,
      newWaysData: _decodeMap(row.newWaysJson),
      skillsApplied: wasRecorded('skillsApplied') ? row.skillsApplied : null,
      therapyTrust: wasRecorded('therapyTrust') ? row.therapyTrust : null,
      problemBehaviorsData: _decodeMap(row.problemBehaviorsJson),
      pleasantActivities:
          wasRecorded('pleasantActivities') ? row.pleasantActivities : null,
      exercise: wasRecorded('exercise') ? row.exerciseLevel : null,
      therapyTasks: wasRecorded('therapyTasks') ? row.therapyTasksDone : null,
      therapyTasksStatus: therapyTasksStatus,
      fluidIntakeMl: row.fluidIntakeMl,
      menstruation: wasRecorded('menstruation') ? row.menstruation : null,
      mostPleasantWeekly: row.mostPleasantWeekly,
      mostUnpleasantWeekly: row.mostUnpleasantWeekly,
      customValues: customMap,
    );
  }

  Future<void> saveDailyLog(DailyProtocolLog log) async {
    final recorded = <String>[];
    if (log.distress != null) recorded.add('distress');
    if (log.selfCompassion != null) recorded.add('selfCompassion');
    if (log.suicidalIdeation != null) recorded.add('suicidalIdeation');
    if (log.dissociation != null) recorded.add('dissociation');
    if (log.sleepQuality != null) recorded.add('sleepQuality');
    if (log.skillsApplied != null) recorded.add('skillsApplied');
    if (log.therapyTrust != null) recorded.add('therapyTrust');
    if (log.pleasantActivities != null) recorded.add('pleasantActivities');
    if (log.exercise != null) recorded.add('exercise');
    final effectiveTherapyTasks = log.effectiveTherapyTasksStatus;
    if (effectiveTherapyTasks != null) recorded.add('therapyTasks');
    if (log.menstruation != null) recorded.add('menstruation');

    final effectiveStatus = log.effectiveDailyGoalStatus;
    final bool? legacyAchieved = switch (effectiveStatus) {
      GoalStatus.achieved => true,
      GoalStatus.notAchieved => false,
      GoalStatus.partial || null => null,
    };
    final bool? legacyTherapyTasks = switch (effectiveTherapyTasks) {
      GoalStatus.achieved => true,
      GoalStatus.notAchieved => false,
      GoalStatus.partial || null => null,
    };

    final customValuesToSave = Map<String, dynamic>.from(log.customValues);
    customValuesToSave['_recorded'] = recorded;
    if (effectiveStatus != null) {
      customValuesToSave['_dailyGoalStatus'] = effectiveStatus.storageValue;
    } else {
      customValuesToSave.remove('_dailyGoalStatus');
    }
    if (effectiveTherapyTasks != null) {
      customValuesToSave['_therapyTasksStatus'] =
          effectiveTherapyTasks.storageValue;
    } else {
      customValuesToSave.remove('_therapyTasksStatus');
    }
    if (log.weeklyGoals.isNotEmpty) {
      customValuesToSave['_weeklyGoals'] =
          log.weeklyGoals.map((g) => g.toJson()).toList();
    } else {
      customValuesToSave.remove('_weeklyGoals');
    }

    await into(dailyLogs).insertOnConflictUpdate(
      DailyLogsCompanion.insert(
        dayKey: Value(log.dayKey),
        dailyGoal: Value(log.dailyGoal),
        dailyGoalAchieved: Value(legacyAchieved),
        pleasantEvents: Value(log.pleasantEvents),
        difficultEvents: Value(log.difficultEvents),
        selfEfficacyMoment: Value(log.selfEfficacyMoment),
        distress: Value(log.distress ?? 0),
        selfCompassion: Value(log.selfCompassion ?? 0),
        suicidalIdeation: Value(log.suicidalIdeation ?? 0),
        dissociation: Value(log.dissociation ?? 0),
        sleepQuality: Value(log.sleepQuality ?? 0),
        newWaysJson: Value(jsonEncode(log.newWaysData)),
        skillsApplied: Value(log.skillsApplied ?? 0),
        therapyTrust: Value(log.therapyTrust ?? 0),
        problemBehaviorsJson: Value(jsonEncode(log.problemBehaviorsData)),
        pleasantActivities: Value(log.pleasantActivities ?? 0),
        exerciseLevel: Value(log.exercise ?? 0),
        therapyTasksDone: Value(legacyTherapyTasks ?? false),
        fluidIntakeMl: Value(log.fluidIntakeMl),
        menstruation: Value(log.menstruation ?? false),
        mostPleasantWeekly: Value(log.mostPleasantWeekly),
        mostUnpleasantWeekly: Value(log.mostUnpleasantWeekly),
        customValuesJson: Value(jsonEncode(customValuesToSave)),
      ),
    );
  }

  Future<List<TensionPoint>> loadTensionPoints(int dayKey) async {
    final rows =
        await (select(tensionLogs)
              ..where((table) => table.dayKey.equals(dayKey))
              ..orderBy([(table) => OrderingTerm.asc(table.hour)]))
            .get();
    return rows
        .map(
          (row) => TensionPoint(
            hour: row.hour,
            tension: row.tension,
            loggedAt: DateTime.fromMillisecondsSinceEpoch(row.loggedAtMillis),
          ),
        )
        .toList();
  }

  Future<Map<int, List<TensionPoint>>> loadAllTensionPoints() async {
    final rows = await (select(
      tensionLogs,
    )..orderBy([(table) => OrderingTerm.asc(table.hour)])).get();
    final result = <int, List<TensionPoint>>{};
    for (final row in rows) {
      result
          .putIfAbsent(row.dayKey, () => [])
          .add(
            TensionPoint(
              hour: row.hour,
              tension: row.tension,
              loggedAt: DateTime.fromMillisecondsSinceEpoch(row.loggedAtMillis),
            ),
          );
    }
    return result;
  }

  Future<void> saveTensionPoint(int dayKey, TensionPoint point) async {
    await into(tensionLogs).insertOnConflictUpdate(
      TensionLogsCompanion.insert(
        dayKey: dayKey,
        hour: point.hour,
        tension: point.tension,
        loggedAtMillis: point.loggedAt.millisecondsSinceEpoch,
      ),
    );
  }

  Future<void> deleteTensionPoint(int dayKey, int hour) async {
    await (delete(tensionLogs)..where(
          (table) => table.dayKey.equals(dayKey) & table.hour.equals(hour),
        ))
        .go();
  }

  Future<Map<String, dynamic>> exportSnapshot() async {
    final config = await loadConfig();
    final dailyLogs = await loadDailyLogs();
    final analyses = await loadCrisisAnalyses();
    final tensionLogs = await loadAllTensionPoints();
    return {
      'version': 2,
      'config': {
        'dayStartHour': config.cycle.startHour,
        'targetBehaviors': config.targetBehaviors,
        'archivedTargetBehaviors': config.archivedTargetBehaviors,
        'partialActionBehaviors': config.partialActionBehaviors.toList(),
        'skills': config.skills,
        'archivedSkills': config.archivedSkills,
        'partialThoughtSkills': config.partialThoughtSkills.toList(),
        'crisisPopupWindowMinutes': config.crisisPopupWindowMinutes,
        'showCrisisContacts': config.showCrisisContacts,
        'trustedContactNumber': config.trustedContactNumber,
        'crisisHotlineNumber': config.crisisHotlineNumber,
        'languageCode': config.languageCode,
        'themeMode': config.themeMode,
        'skillsLibrary': config.skillsLibrary.toJson(),
        'checkInTimes': config.checkInTimes,
        'dailyGoalMorningTimes': config.dailyGoalMorningTimes,
        'dailyGoalEveningTimes': config.dailyGoalEveningTimes,
        'curveReminderTimes': config.curveReminderTimes,
        'defaultTab': config.defaultTab,
        'userName': config.userName,
        'userNamePrompted': config.userNamePrompted,
        'curveLockMode': config.curveLockMode,
        'goalsLockMode': config.goalsLockMode,
        'logLockMode': config.logLockMode,
        'layoutItems': config.layoutItems.map((e) => e.toJson()).toList(),
        'reviewSettings': _encodeReviewSettings(config),
      },
      'dailyLogs': dailyLogs.values
          .map(
            (log) => {
              'dayKey': log.dayKey,
              'dailyGoal': log.dailyGoal,
              'dailyGoalAchieved': log.dailyGoalAchieved,
              'dailyGoalStatus': log.effectiveDailyGoalStatus?.storageValue,
              'weeklyGoals': log.weeklyGoals.map((g) => g.toJson()).toList(),
              'pleasantEvents': log.pleasantEvents,
              'difficultEvents': log.difficultEvents,
              'selfEfficacyMoment': log.selfEfficacyMoment,
              'distress': log.distress,
              'selfCompassion': log.selfCompassion,
              'suicidalIdeation': log.suicidalIdeation,
              'dissociation': log.dissociation,
              'sleepQuality': log.sleepQuality,
              'newWaysData': log.newWaysData,
              'skillsApplied': log.skillsApplied,
              'therapyTrust': log.therapyTrust,
              'problemBehaviorsData': log.problemBehaviorsData,
              'pleasantActivities': log.pleasantActivities,
              'exercise': log.exercise,
              'therapyTasks': log.therapyTasks,
              'therapyTasksStatus':
                  log.effectiveTherapyTasksStatus?.storageValue,
              'fluidIntakeMl': log.fluidIntakeMl,
              'menstruation': log.menstruation,
              'mostPleasantWeekly': log.mostPleasantWeekly,
              'mostUnpleasantWeekly': log.mostUnpleasantWeekly,
              'customValues': log.customValues,
            },
          )
          .toList(),
      'crisisAnalyses': analyses
          .map(
            (analysis) => {
              'crisisKey': analysis.crisisKey,
              'dayKey': analysis.dayKey,
              'hour': analysis.hour,
              'tension': analysis.tension,
              'situation': analysis.situation,
              'thoughts': analysis.thoughts,
              'feelings': analysis.feelings,
              'behavior': analysis.behavior,
              'consequences': analysis.consequences,
            },
          )
          .toList(),
      'tensionPoints': tensionLogs.entries
          .expand(
            (entry) => entry.value.map(
              (point) => {
                'dayKey': entry.key,
                'hour': point.hour,
                'tension': point.tension,
                'loggedAtMillis': point.loggedAt.millisecondsSinceEpoch,
              },
            ),
          )
          .toList(),
    };
  }

  Future<void> restoreSnapshot(Map<String, dynamic> snapshot) async {
    final rawConfig = Map<String, dynamic>.from(snapshot['config'] as Map);
    final config =
        LogbookConfig(
            cycle: DayCycleConfig(startHour: rawConfig['dayStartHour'] as int),
          )
          ..targetBehaviors.replaceRange(
            0,
            1,
            List<String>.from(rawConfig['targetBehaviors'] as List),
          )
          ..skills.replaceRange(
            0,
            1,
            List<String>.from(rawConfig['skills'] as List),
          );

    if (rawConfig['archivedTargetBehaviors'] is List) {
      config.archivedTargetBehaviors
        ..clear()
        ..addAll(
          List<String>.from(rawConfig['archivedTargetBehaviors'] as List),
        );
    }
    if (rawConfig['archivedSkills'] is List) {
      config.archivedSkills
        ..clear()
        ..addAll(List<String>.from(rawConfig['archivedSkills'] as List));
    }
    if (rawConfig['partialActionBehaviors'] is List) {
      config.partialActionBehaviors
        ..clear()
        ..addAll(
          List<String>.from(rawConfig['partialActionBehaviors'] as List),
        );
    }
    if (rawConfig['partialThoughtSkills'] is List) {
      config.partialThoughtSkills
        ..clear()
        ..addAll(List<String>.from(rawConfig['partialThoughtSkills'] as List));
    }

    config
      ..crisisPopupWindowMinutes =
          rawConfig['crisisPopupWindowMinutes'] as int
          ..showCrisisContacts = rawConfig['showCrisisContacts'] as bool
          ..trustedContactNumber =
              (rawConfig['trustedContactNumber'] as String?) ?? ''
          ..crisisHotlineNumber =
              (rawConfig['crisisHotlineNumber'] as String?) ?? ''
          ..languageCode = rawConfig['languageCode'] as String?
          ..themeMode = (rawConfig['themeMode'] as String?) ?? 'system_material_you'
          ..curveLockMode =
              (rawConfig['curveLockMode'] as String?) ??
              LogbookConfig.curveLockOnIfEntry
          ..goalsLockMode =
              (rawConfig['goalsLockMode'] as String?) ??
              LogbookConfig.goalsLockEmptyUnlocked
          ..logLockMode =
              (rawConfig['logLockMode'] as String?) ??
              LogbookConfig.logLockPastDays;

    if (rawConfig['skillsLibrary'] is Map) {
      config.skillsLibrary = SkillLibraryState.fromJson(
        Map<String, dynamic>.from(rawConfig['skillsLibrary'] as Map),
      );
    }
    if (rawConfig['checkInTimes'] is List) {
      config.checkInTimes = List<String>.from(rawConfig['checkInTimes'] as List);
    } else {
      config.checkInTimes = List<String>.from(config.skillsLibrary.checkInTimes);
    }

    if (rawConfig['dailyGoalMorningTimes'] is List) {
      config.dailyGoalMorningTimes =
          List<String>.from(rawConfig['dailyGoalMorningTimes'] as List);
    }
    if (rawConfig['dailyGoalEveningTimes'] is List) {
      config.dailyGoalEveningTimes =
          List<String>.from(rawConfig['dailyGoalEveningTimes'] as List);
    }
    if (rawConfig['curveReminderTimes'] is List) {
      config.curveReminderTimes =
          List<String>.from(rawConfig['curveReminderTimes'] as List);
    }
    if (rawConfig['defaultTab'] is String) {
      config.defaultTab = rawConfig['defaultTab'] as String;
    }
    if (rawConfig['userName'] is String) {
      config.userName = rawConfig['userName'] as String;
    }
    if (rawConfig['userNamePrompted'] is bool) {
      config.userNamePrompted = rawConfig['userNamePrompted'] as bool;
    }

    if (rawConfig['layoutItems'] is List) {
      config.layoutItems
        ..clear()
        ..addAll(
          (rawConfig['layoutItems'] as List)
              .map(
                (e) =>
                    LogItemConfig.fromJson(Map<String, dynamic>.from(e as Map)),
              )
              .where(
                (item) =>
                    !(item.section == 'whatHappened' &&
                        item.type != LogItemType.text),
              ),
        );
    }
    if (rawConfig['reviewSettings'] is Map) {
      _applyReviewSettingsMap(
        config,
        Map<String, dynamic>.from(rawConfig['reviewSettings'] as Map),
      );
    }

    await saveConfig(config);

    for (final raw in (snapshot['dailyLogs'] as List)) {
      final log = Map<String, dynamic>.from(raw as Map);
      await saveDailyLog(
        DailyProtocolLog(
          dayKey: log['dayKey'] as int,
          dailyGoal: log['dailyGoal']?.toString() ?? '',
          dailyGoalAchieved: log['dailyGoalAchieved'] as bool?,
          dailyGoalStatus:
              GoalStatus.fromValue(log['dailyGoalStatus']) ??
              GoalStatus.fromValue(log['dailyGoalAchieved']),
          weeklyGoals: log['weeklyGoals'] is List
              ? (log['weeklyGoals'] as List)
                    .whereType<Map>()
                    .map(
                      (e) => WeeklyGoal.fromJson(Map<String, dynamic>.from(e)),
                    )
                    .toList()
              : const <WeeklyGoal>[],
          pleasantEvents: _decodeText(log['pleasantEvents']?.toString() ?? ''),
          difficultEvents: _decodeText(log['difficultEvents']?.toString() ?? ''),
          selfEfficacyMoment: log['selfEfficacyMoment']?.toString() ?? '',
          distress: (log['distress'] as num?)?.toInt(),
          selfCompassion: (log['selfCompassion'] as num?)?.toInt(),
          dissociation: (log['dissociation'] as num?)?.toInt(),
          suicidalIdeation: (log['suicidalIdeation'] as num?)?.toInt(),
          sleepQuality: (log['sleepQuality'] as num?)?.toInt(),
          newWaysData: log['newWaysData'] is Map
              ? Map<String, dynamic>.from(log['newWaysData'] as Map)
              : {},
          skillsApplied: (log['skillsApplied'] as num?)?.toInt(),
          therapyTrust: (log['therapyTrust'] as num?)?.toInt(),
          problemBehaviorsData: log['problemBehaviorsData'] is Map
              ? Map<String, dynamic>.from(log['problemBehaviorsData'] as Map)
              : {},
          pleasantActivities: (log['pleasantActivities'] as num?)?.toInt(),
          exercise: (log['exercise'] as num?)?.toInt(),
          therapyTasks: log['therapyTasks'] as bool?,
          therapyTasksStatus:
              GoalStatus.fromValue(log['therapyTasksStatus']) ??
              GoalStatus.fromValue(log['therapyTasks']),
          fluidIntakeMl: (log['fluidIntakeMl'] as num?)?.toInt() ?? 0,
          menstruation: log['menstruation'] as bool?,
          mostPleasantWeekly: log['mostPleasantWeekly']?.toString() ?? '',
          mostUnpleasantWeekly: log['mostUnpleasantWeekly']?.toString() ?? '',
          customValues: log['customValues'] is Map
              ? Map<String, dynamic>.from(log['customValues'] as Map)
              : {},
        ),
      );
    }

    for (final raw in (snapshot['crisisAnalyses'] as List)) {
      final analysis = Map<String, dynamic>.from(raw as Map);
      await saveCrisisAnalysis(
        CrisisAnalysis(
          crisisKey: analysis['crisisKey'] as String,
          dayKey: analysis['dayKey'] as int,
          hour: analysis['hour'] as int,
          tension: analysis['tension'] as int,
          situation: analysis['situation'] as String,
          thoughts: analysis['thoughts'] as String,
          feelings: analysis['feelings'] as String,
          behavior: analysis['behavior'] as String,
          consequences: analysis['consequences'] as String,
        ),
      );
    }

    for (final raw in (snapshot['tensionPoints'] as List? ?? const [])) {
      final point = Map<String, dynamic>.from(raw as Map);
      await saveTensionPoint(
        point['dayKey'] as int,
        TensionPoint(
          hour: point['hour'] as int,
          tension: point['tension'] as int,
          loggedAt: DateTime.fromMillisecondsSinceEpoch(
            point['loggedAtMillis'] as int,
          ),
        ),
      );
    }
  }

  String _decodeText(String raw) {
    if (raw.startsWith('[') && raw.endsWith(']')) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          return decoded.whereType<String>().join(', ');
        }
      } catch (_) {}
    }
    return raw;
  }

  Map<String, dynamic> _decodeMap(String raw) {
    if (raw.isEmpty || raw == '{}') return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {}
    return {};
  }

  List<String> _decodeStringList(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.whereType<String>().toList();
      }
    } catch (_) {}
    return [];
  }

  Map<String, dynamic> _encodeReviewSettings(LogbookConfig config) => {
    'layout': config.reviewLayout.map((e) => e.toJson()).toList(),
    'collapseIncompleteWeeklyGoals': config.reviewCollapseIncompleteWeeklyGoals,
    'collapseIncompleteWeeklyEvents':
        config.reviewCollapseIncompleteWeeklyEvents,
    'showDailyGoalsInWeeklyGoals': config.reviewShowDailyGoalsInWeeklyGoals,
    'showDailyEntriesInWeeklyEvents':
        config.reviewShowDailyEntriesInWeeklyEvents,
    'daysSinceBehavior': config.reviewDaysSinceBehavior,
  };

  void _applyReviewSettingsJson(LogbookConfig config, String raw) {
    if (raw.isEmpty || raw == '{}') return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        _applyReviewSettingsMap(config, Map<String, dynamic>.from(decoded));
      }
    } catch (_) {}
  }

  void _applyReviewSettingsMap(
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
  }

  List<LogItemConfig> _decodeLayout(String raw) {
    if (raw.isEmpty || raw == '[]') return LogItemConfig.defaultLayout();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map>()
            .map((item) => LogItemConfig.fromJson(Map<String, dynamic>.from(item)))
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
        final active = (decoded['active'] as List?)
                ?.whereType<String>()
                .where((item) => item.isNotEmpty)
                .toList() ??
            [];
        final archived = (decoded['archived'] as List?)
                ?.whereType<String>()
                .where((item) => item.isNotEmpty)
                .toList() ??
            [];
        final partial = (decoded['partial'] as List?)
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

const _dbKeyStorageKey = 'logbook_sqlcipher_db_key_v1';
const _legacyDefaultDbKey = 'logbook-week1-development-key';

String _generateHexKey() {
  final random = Random.secure();
  final bytes = List<int>.generate(32, (_) => random.nextInt(256));
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

Future<String> _resolveDatabaseKey(File databaseFile) async {
  const overrideKey = String.fromEnvironment('LOGBOOK_DB_KEY');
  if (overrideKey.isNotEmpty) {
    return overrideKey;
  }

  const storage = FlutterSecureStorage();

  final existingKey = await storage.read(key: _dbKeyStorageKey);
  if (existingKey != null && existingKey.isNotEmpty) {
    return existingKey;
  }

  final newKey = _generateHexKey();
  if (databaseFile.existsSync() && databaseFile.lengthSync() > 0) {
    // Migrate legacy development-key database in-place to the OS-managed key.
    final migrationDb = LogbookDatabase(
      NativeDatabase(
        databaseFile,
        setup: (database) {
          database.execute("PRAGMA key = '$_legacyDefaultDbKey'");
          database.execute("PRAGMA rekey = '$newKey'");
        },
      ),
    );
    try {
      await migrationDb.customSelect('SELECT count(*) FROM sqlite_master').get();
    } catch (_) {
      // Ignore if the existing file cannot be opened with the legacy key.
    } finally {
      await migrationDb.close();
    }
  }

  await storage.write(key: _dbKeyStorageKey, value: newKey);
  return newKey;
}

Future<LogbookDatabase> openLogbookDatabase() async {
  if (Platform.isAndroid) {
    await applyWorkaroundToOpenSqlCipherOnOldAndroidVersions();
  }

  final directory = await getApplicationDocumentsDirectory();
  final databaseFile = File('${directory.path}/logbook.sqlite');
  final databaseKey = await _resolveDatabaseKey(databaseFile);

  return LogbookDatabase(
    NativeDatabase(
      databaseFile,
      setup: (database) {
        database.execute("PRAGMA key = '$databaseKey'");
      },
    ),
  );
}
