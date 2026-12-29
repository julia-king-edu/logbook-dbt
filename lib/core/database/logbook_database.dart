import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/crisis_analysis.dart';
import '../models/daily_log.dart';
import '../models/dissociation_entry.dart';
import '../models/logbook_config.dart';
import '../models/tension_point.dart';
import '../utils/date_key.dart';
import 'daos/daily_log_dao.dart';
import 'daos/settings_dao.dart';
import 'daos/snapshot_dao.dart';
import 'daos/tension_dao.dart';
import 'db_json_helpers.dart';

export 'database_opener.dart' show openLogbookDatabase;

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
  BoolColumn get showDissociationDiary =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showTensionDotNumbers =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get showDissociationDotNumbers =>
      boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('DissociationEntryRow')
class DissociationEntries extends Table {
  IntColumn get occurredAtMillis => integer()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  BoolColumn get linkedHighTension =>
      boolean().withDefault(const Constant(false))();
  TextColumn get symptoms => text().withDefault(const Constant(''))();
  IntColumn get intensity => integer().nullable()();
  TextColumn get triggers => text().withDefault(const Constant(''))();
  TextColumn get vulnerability => text().withDefault(const Constant(''))();
  TextColumn get earlyWarnings => text().withDefault(const Constant(''))();
  TextColumn get skillsTried => text().withDefault(const Constant(''))();
  TextColumn get skillsHelpful => text().nullable()();
  TextColumn get consequences => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {occurredAtMillis};
}

class CrisisAnalyses extends Table {
  TextColumn get crisisKey => text()();
  IntColumn get occurredAtMillis => integer()();
  IntColumn get tension => integer()();
  TextColumn get situation => text().withDefault(const Constant(''))();
  TextColumn get thoughts => text().withDefault(const Constant(''))();
  TextColumn get feelings => text().withDefault(const Constant(''))();
  TextColumn get behavior => text().withDefault(const Constant(''))();
  TextColumn get consequences => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {crisisKey};
}

class WeeklyReviews extends Table {
  IntColumn get weekMondayKey => integer()();
  TextColumn get weeklyGoalsJson => text().withDefault(const Constant('[]'))();
  TextColumn get highlightsJson => text().withDefault(const Constant('{}'))();
  TextColumn get mostPleasantWeekly =>
      text().withDefault(const Constant(''))();
  TextColumn get mostUnpleasantWeekly =>
      text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {weekMondayKey};
}

class DailyLogs extends Table {
  IntColumn get dayKey => integer()();
  TextColumn get dailyGoal => text().withDefault(const Constant(''))();
  TextColumn get dailyGoalStatus => text().nullable()();
  TextColumn get pleasantEvents => text().withDefault(const Constant(''))();
  TextColumn get difficultEvents => text().withDefault(const Constant(''))();
  TextColumn get selfEfficacyMoment => text().withDefault(const Constant(''))();
  IntColumn get distress => integer().nullable()();
  IntColumn get selfCompassion => integer().nullable()();
  IntColumn get suicidalIdeation => integer().nullable()();
  IntColumn get dissociation => integer().nullable()();
  IntColumn get sleepQuality => integer().nullable()();
  TextColumn get newWaysJson => text().withDefault(const Constant('{}'))();
  IntColumn get skillsApplied => integer().nullable()();
  IntColumn get therapyTrust => integer().nullable()();
  TextColumn get problemBehaviorsJson =>
      text().withDefault(const Constant('{}'))();
  IntColumn get pleasantActivities => integer().nullable()();
  IntColumn get exerciseLevel => integer().nullable()();
  TextColumn get therapyTasksStatus => text().nullable()();
  IntColumn get fluidIntakeMl => integer().nullable()();
  BoolColumn get menstruation => boolean().nullable()();
  TextColumn get customValuesJson =>
      text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {dayKey};
}

class TensionLogs extends Table {
  IntColumn get occurredAtMillis => integer()();
  IntColumn get tension => integer()();
  IntColumn get loggedAtMillis => integer()();

  @override
  Set<Column<Object>> get primaryKey => {occurredAtMillis};
}

@DriftDatabase(
  tables: [
    LogbookSettings,
    CrisisAnalyses,
    WeeklyReviews,
    DailyLogs,
    TensionLogs,
    DissociationEntries,
  ],
  daos: [
    SettingsDao,
    DailyLogDao,
    TensionDao,
    SnapshotDao,
  ],
)
class LogbookDatabase extends _$LogbookDatabase {
  LogbookDatabase(super.e);

  @override
  int get schemaVersion => 21;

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
        await customStatement(
          'ALTER TABLE daily_logs ADD COLUMN therapy_tasks_done INTEGER NOT NULL DEFAULT 0',
        );
        await m.addColumn(dailyLogs, dailyLogs.fluidIntakeMl);
        await m.addColumn(dailyLogs, dailyLogs.menstruation);
        await customStatement(
          "ALTER TABLE daily_logs ADD COLUMN most_pleasant_weekly TEXT NOT NULL DEFAULT ''",
        );
        await customStatement(
          "ALTER TABLE daily_logs ADD COLUMN most_unpleasant_weekly TEXT NOT NULL DEFAULT ''",
        );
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
        await customStatement(
          'ALTER TABLE daily_logs ADD COLUMN daily_goal_achieved INTEGER',
        );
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
      if (from < 17) {
        final settingsRows = await customSelect(
          'SELECT day_start_hour FROM logbook_settings LIMIT 1',
        ).get();
        final dayStartHour = settingsRows.isNotEmpty
            ? (settingsRows.first.data['day_start_hour'] as int? ?? 4)
            : 4;

        final tensionCols = await customSelect(
          'PRAGMA table_info("tension_logs")',
        ).get();
        final tensionColNames =
            tensionCols.map((row) => row.data['name'] as String).toSet();
        if (tensionColNames.contains('day_key')) {
          await customStatement('''
            CREATE TABLE tension_logs_new (
              occurred_at_millis INTEGER NOT NULL PRIMARY KEY,
              tension INTEGER NOT NULL,
              logged_at_millis INTEGER NOT NULL
            )
          ''');
          final oldTension = await customSelect(
            'SELECT day_key, hour, tension, logged_at_millis FROM tension_logs',
          ).get();
          for (final row in oldTension) {
            final realTime = dateFromDayKey(row.data['day_key'] as int).add(
              Duration(hours: dayStartHour + (row.data['hour'] as int)),
            );
            await customStatement(
              'INSERT OR REPLACE INTO tension_logs_new (occurred_at_millis, tension, logged_at_millis) VALUES (?, ?, ?)',
              [
                realTime.millisecondsSinceEpoch,
                row.data['tension'] as int,
                row.data['logged_at_millis'] as int,
              ],
            );
          }
          await customStatement('DROP TABLE tension_logs');
          await customStatement(
            'ALTER TABLE tension_logs_new RENAME TO tension_logs',
          );
        }

        final crisisCols = await customSelect(
          'PRAGMA table_info("crisis_analyses")',
        ).get();
        final crisisColNames =
            crisisCols.map((row) => row.data['name'] as String).toSet();
        if (!crisisColNames.contains('occurred_at_millis')) {
          await customStatement(
            'ALTER TABLE crisis_analyses ADD COLUMN occurred_at_millis INTEGER',
          );
        }
        final oldAnalyses = await customSelect(
          'SELECT crisis_key, day_key, hour FROM crisis_analyses WHERE occurred_at_millis IS NULL',
        ).get();
        for (final row in oldAnalyses) {
          final realTime = dateFromDayKey(row.data['day_key'] as int).add(
            Duration(hours: dayStartHour + (row.data['hour'] as int)),
          );
          await customStatement(
            'UPDATE crisis_analyses SET occurred_at_millis = ? WHERE crisis_key = ?',
            [
              realTime.millisecondsSinceEpoch,
              row.data['crisis_key'] as String,
            ],
          );
        }
      }
      if (from < 18) {
        final settingsRows = await customSelect(
          'SELECT day_start_hour FROM logbook_settings LIMIT 1',
        ).get();
        final dayStartHour = settingsRows.isNotEmpty
            ? (settingsRows.first.data['day_start_hour'] as int? ?? 4)
            : 4;

        await customStatement('''
          CREATE TABLE IF NOT EXISTS weekly_reviews (
            week_monday_key INTEGER NOT NULL PRIMARY KEY,
            weekly_goals_json TEXT NOT NULL DEFAULT '[]',
            highlights_json TEXT NOT NULL DEFAULT '{}',
            most_pleasant_weekly TEXT NOT NULL DEFAULT '',
            most_unpleasant_weekly TEXT NOT NULL DEFAULT ''
          )
        ''');

        final dailyCols = await customSelect(
          'PRAGMA table_info("daily_logs")',
        ).get();
        final dailyColNames =
            dailyCols.map((row) => row.data['name'] as String).toSet();
        if (dailyColNames.contains('daily_goal_achieved')) {
          await customStatement('''
            CREATE TABLE daily_logs_new (
              day_key INTEGER NOT NULL PRIMARY KEY,
              daily_goal TEXT NOT NULL DEFAULT '',
              daily_goal_status TEXT,
              pleasant_events TEXT NOT NULL DEFAULT '',
              difficult_events TEXT NOT NULL DEFAULT '',
              self_efficacy_moment TEXT NOT NULL DEFAULT '',
              distress INTEGER,
              self_compassion INTEGER,
              suicidal_ideation INTEGER,
              dissociation INTEGER,
              sleep_quality INTEGER,
              new_ways_json TEXT NOT NULL DEFAULT '{}',
              skills_applied INTEGER,
              therapy_trust INTEGER,
              problem_behaviors_json TEXT NOT NULL DEFAULT '{}',
              pleasant_activities INTEGER,
              exercise_level INTEGER,
              therapy_tasks_status TEXT,
              fluid_intake_ml INTEGER,
              menstruation INTEGER,
              custom_values_json TEXT NOT NULL DEFAULT '{}'
            )
          ''');

          final oldDailyRows = await customSelect(
            'SELECT * FROM daily_logs',
          ).get();
          for (final row in oldDailyRows) {
            final data = row.data;
            final dayKey = data['day_key'] as int;
            final customMap = decodeDbMap(
              data['custom_values_json'] as String? ?? '{}',
            );
            final recordedRaw = customMap.remove('_recorded');
            final Set<String>? recorded = recordedRaw is List
                ? recordedRaw.map((e) => e.toString()).toSet()
                : null;
            bool wasRecorded(String key) =>
                recorded == null ? true : recorded.contains(key);

            final goalStatus =
                GoalStatus.fromValue(customMap.remove('_dailyGoalStatus')) ??
                GoalStatus.fromValue(data['daily_goal_achieved']);
            final tasksStatus =
                GoalStatus.fromValue(customMap.remove('_therapyTasksStatus')) ??
                (wasRecorded('therapyTasks')
                    ? GoalStatus.fromValue(data['therapy_tasks_done'])
                    : null);

            final weeklyGoalsRaw = customMap.remove('_weeklyGoals');
            final highlightsMap = <String, dynamic>{};
            final keysToRemove = <String>[];
            for (final k in customMap.keys) {
              if (k.startsWith('_weekly_')) {
                highlightsMap[k] = customMap[k];
                keysToRemove.add(k);
              }
            }
            for (final k in keysToRemove) {
              customMap.remove(k);
            }
            final pleasantWeekly =
                (data['most_pleasant_weekly'] as String?) ?? '';
            final unpleasantWeekly =
                (data['most_unpleasant_weekly'] as String?) ?? '';
            final hasWeekly =
                (weeklyGoalsRaw is List && weeklyGoalsRaw.isNotEmpty) ||
                highlightsMap.isNotEmpty ||
                pleasantWeekly.isNotEmpty ||
                unpleasantWeekly.isNotEmpty;
            if (hasWeekly) {
              final d = dateFromDayKey(dayKey);
              final mondayKey = dayKeyFromDate(
                d.subtract(Duration(days: d.weekday - 1)),
              );
              await customStatement(
                'INSERT OR REPLACE INTO weekly_reviews (week_monday_key, weekly_goals_json, highlights_json, most_pleasant_weekly, most_unpleasant_weekly) VALUES (?, ?, ?, ?, ?)',
                [
                  mondayKey,
                  jsonEncode(weeklyGoalsRaw is List ? weeklyGoalsRaw : const []),
                  jsonEncode(highlightsMap),
                  pleasantWeekly,
                  unpleasantWeekly,
                ],
              );
            }

            await customStatement(
              '''
              INSERT INTO daily_logs_new (
                day_key, daily_goal, daily_goal_status, pleasant_events,
                difficult_events, self_efficacy_moment, distress,
                self_compassion, suicidal_ideation, dissociation,
                sleep_quality, new_ways_json, skills_applied, therapy_trust,
                problem_behaviors_json, pleasant_activities, exercise_level,
                therapy_tasks_status, fluid_intake_ml, menstruation,
                custom_values_json
              ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
              ''',
              [
                dayKey,
                data['daily_goal'] ?? '',
                goalStatus?.storageValue,
                data['pleasant_events'] ?? '',
                data['difficult_events'] ?? '',
                data['self_efficacy_moment'] ?? '',
                wasRecorded('distress') ? data['distress'] : null,
                wasRecorded('selfCompassion') ? data['self_compassion'] : null,
                wasRecorded('suicidalIdeation')
                    ? data['suicidal_ideation']
                    : null,
                wasRecorded('dissociation') ? data['dissociation'] : null,
                wasRecorded('sleepQuality') ? data['sleep_quality'] : null,
                data['new_ways_json'] ?? '{}',
                wasRecorded('skillsApplied') ? data['skills_applied'] : null,
                wasRecorded('therapyTrust') ? data['therapy_trust'] : null,
                data['problem_behaviors_json'] ?? '{}',
                wasRecorded('pleasantActivities')
                    ? data['pleasant_activities']
                    : null,
                wasRecorded('exercise') ? data['exercise_level'] : null,
                tasksStatus?.storageValue,
                data['fluid_intake_ml'],
                wasRecorded('menstruation') ? data['menstruation'] : null,
                jsonEncode(customMap),
              ],
            );
          }

          await customStatement('DROP TABLE daily_logs');
          await customStatement(
            'ALTER TABLE daily_logs_new RENAME TO daily_logs',
          );
        }

        final crisisCols = await customSelect(
          'PRAGMA table_info("crisis_analyses")',
        ).get();
        final crisisColNames =
            crisisCols.map((row) => row.data['name'] as String).toSet();
        if (crisisColNames.contains('day_key')) {
          await customStatement('''
            CREATE TABLE crisis_analyses_new (
              crisis_key TEXT NOT NULL PRIMARY KEY,
              occurred_at_millis INTEGER NOT NULL,
              tension INTEGER NOT NULL,
              situation TEXT NOT NULL DEFAULT '',
              thoughts TEXT NOT NULL DEFAULT '',
              feelings TEXT NOT NULL DEFAULT '',
              behavior TEXT NOT NULL DEFAULT '',
              consequences TEXT NOT NULL DEFAULT ''
            )
          ''');
          final oldAnalyses = await customSelect(
            'SELECT * FROM crisis_analyses',
          ).get();
          for (final row in oldAnalyses) {
            final d = row.data;
            final existingMillis = d['occurred_at_millis'] as int?;
            final millis = existingMillis ??
                dateFromDayKey(d['day_key'] as int)
                    .add(Duration(hours: dayStartHour + (d['hour'] as int)))
                    .millisecondsSinceEpoch;
            await customStatement(
              'INSERT OR REPLACE INTO crisis_analyses_new (crisis_key, occurred_at_millis, tension, situation, thoughts, feelings, behavior, consequences) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
              [
                d['crisis_key'],
                millis,
                d['tension'],
                d['situation'] ?? '',
                d['thoughts'] ?? '',
                d['feelings'] ?? '',
                d['behavior'] ?? '',
                d['consequences'] ?? '',
              ],
            );
          }
          await customStatement('DROP TABLE crisis_analyses');
          await customStatement(
            'ALTER TABLE crisis_analyses_new RENAME TO crisis_analyses',
          );
        }
      }
      if (from < 19) {
        final cols = await customSelect(
          'PRAGMA table_info("logbook_settings")',
        ).get();
        final colNames = cols.map((row) => row.data['name'] as String).toSet();
        if (!colNames.contains('show_dissociation_diary')) {
          await m.addColumn(
            logbookSettings,
            logbookSettings.showDissociationDiary,
          );
        }
        final dissTable = await customSelect(
          "SELECT name FROM sqlite_master WHERE type='table' AND name='dissociation_entries'",
        ).get();
        if (dissTable.isEmpty) {
          await m.createTable(dissociationEntries);
        }
      }
      if (from < 20) {
        final cols = await customSelect(
          'PRAGMA table_info("dissociation_entries")',
        ).get();
        final colNames = cols.map((row) => row.data['name'] as String).toSet();
        if (!colNames.contains('linked_high_tension')) {
          await m.addColumn(
            dissociationEntries,
            dissociationEntries.linkedHighTension,
          );
        }
      }
      if (from < 21) {
        final cols = await customSelect(
          'PRAGMA table_info("logbook_settings")',
        ).get();
        final colNames = cols.map((row) => row.data['name'] as String).toSet();
        if (!colNames.contains('show_tension_dot_numbers')) {
          await m.addColumn(
            logbookSettings,
            logbookSettings.showTensionDotNumbers,
          );
        }
        if (!colNames.contains('show_dissociation_dot_numbers')) {
          await m.addColumn(
            logbookSettings,
            logbookSettings.showDissociationDotNumbers,
          );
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

  Future<LogbookConfig> loadConfig() => settingsDao.loadConfig();

  Future<void> saveConfig(LogbookConfig config) => settingsDao.saveConfig(config);

  Future<CrisisAnalysis?> loadCrisisAnalysis(
    String crisisKey, {
    int dayStartHour = 0,
  }) =>
      tensionDao.loadCrisisAnalysis(crisisKey, dayStartHour: dayStartHour);

  Future<List<CrisisAnalysis>> loadCrisisAnalyses({
    int dayStartHour = 0,
  }) =>
      tensionDao.loadCrisisAnalyses(dayStartHour: dayStartHour);

  Future<void> saveCrisisAnalysis(
    CrisisAnalysis analysis, {
    int dayStartHour = 0,
  }) =>
      tensionDao.saveCrisisAnalysis(analysis, dayStartHour: dayStartHour);

  Future<DailyProtocolLog?> loadDailyLog(
    int dayKey, {
    int weekStartDay = DateTime.monday,
  }) => dailyLogDao.loadDailyLog(dayKey, weekStartDay: weekStartDay);

  Future<Map<int, DailyProtocolLog>> loadDailyLogs({
    int weekStartDay = DateTime.monday,
  }) => dailyLogDao.loadDailyLogs(weekStartDay: weekStartDay);

  Future<void> saveDailyLog(
    DailyProtocolLog log, {
    int weekStartDay = DateTime.monday,
  }) => dailyLogDao.saveDailyLog(log, weekStartDay: weekStartDay);

  Future<bool> hasAnyWeeklyReviews() => dailyLogDao.hasAnyWeeklyReviews();

  Future<void> migrateWeekStartDay({
    required int oldWeekStartDay,
    required int newWeekStartDay,
    required int shiftDays,
  }) => dailyLogDao.migrateWeekStartDay(
    oldWeekStartDay: oldWeekStartDay,
    newWeekStartDay: newWeekStartDay,
    shiftDays: shiftDays,
  );

  /// Migrates keys in `daily_logs.problem_behaviors_json` when a target behavior
  /// is renamed in Setup so historical entries are preserved.
  Future<void> renameTargetBehavior(String oldName, String newName) =>
      dailyLogDao.renameTargetBehavior(oldName, newName);

  /// Migrates keys in `daily_logs.new_ways_json` when a skill is renamed in
  /// Setup so historical entries are preserved.
  Future<void> renameSkill(String oldName, String newName) =>
      dailyLogDao.renameSkill(oldName, newName);

  Future<List<TensionPoint>> loadTensionPoints(
    int dayKey, {
    int dayStartHour = 0,
  }) =>
      tensionDao.loadTensionPoints(dayKey, dayStartHour: dayStartHour);

  Future<Map<int, List<TensionPoint>>> loadAllTensionPoints({
    int dayStartHour = 0,
  }) =>
      tensionDao.loadAllTensionPoints(dayStartHour: dayStartHour);

  Future<void> saveTensionPoint(
    int dayKey,
    TensionPoint point, {
    int dayStartHour = 0,
  }) =>
      tensionDao.saveTensionPoint(dayKey, point, dayStartHour: dayStartHour);

  Future<void> deleteTensionPoint(
    int dayKey,
    int hour, {
    int dayStartHour = 0,
    int minute = 0,
  }) => tensionDao.deleteTensionPoint(
    dayKey,
    hour,
    dayStartHour: dayStartHour,
    minute: minute,
  );

  Future<List<DissociationEntry>> loadDissociationEntriesForDay(
    int dayKey, {
    int dayStartHour = 0,
    bool activeOnly = true,
  }) =>
      tensionDao.loadDissociationEntriesForDay(
        dayKey,
        dayStartHour: dayStartHour,
        activeOnly: activeOnly,
      );

  Future<List<DissociationEntry>> loadAllDissociationEntries({
    int dayStartHour = 0,
    bool activeOnly = true,
  }) =>
      tensionDao.loadAllDissociationEntries(
        dayStartHour: dayStartHour,
        activeOnly: activeOnly,
      );

  Future<DissociationEntry?> loadDissociationEntryByMillis(
    int occurredAtMillis, {
    int dayStartHour = 0,
  }) =>
      tensionDao.loadDissociationEntryByMillis(
        occurredAtMillis,
        dayStartHour: dayStartHour,
      );

  Future<DissociationEntry> activateDissociationPoint(
    int dayKey,
    int hour, {
    int dayStartHour = 0,
    int minute = 0,
    int? intensity,
  }) =>
      tensionDao.activateDissociationPoint(
        dayKey,
        hour,
        dayStartHour: dayStartHour,
        minute: minute,
        intensity: intensity,
      );

  Future<void> deactivateDissociationPoint(
    int dayKey,
    int hour, {
    int dayStartHour = 0,
    int minute = 0,
  }) =>
      tensionDao.deactivateDissociationPoint(
        dayKey,
        hour,
        dayStartHour: dayStartHour,
        minute: minute,
      );

  Future<void> saveDissociationEntry(DissociationEntry entry) =>
      tensionDao.saveDissociationEntry(entry);

  Future<Map<String, dynamic>> exportSnapshot() =>
      snapshotDao.exportSnapshot();

  Future<void> restoreSnapshot(Map<String, dynamic> snapshot) =>
      snapshotDao.restoreSnapshot(snapshot);
}
