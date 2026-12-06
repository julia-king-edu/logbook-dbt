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
import '../utils/date_key.dart';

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
  ],
)
class LogbookDatabase extends _$LogbookDatabase {
  LogbookDatabase(super.e);

  @override
  int get schemaVersion => 18;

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
            final customMap = _decodeMap(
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
        : (SkillLibraryState.extractLegacyCheckInTimes(
                _decodeMap(row.skillsLibraryJson),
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

  CrisisAnalysis _rowToCrisisAnalysis(
    CrisisAnalyse row,
    int dayStartHour,
  ) {
    final occurredAt = DateTime.fromMillisecondsSinceEpoch(row.occurredAtMillis);
    final mappedDayKey = dayKeyFromDate(
      cycleDateFor(occurredAt, dayStartHour: dayStartHour),
    );
    final mappedHour = (occurredAt.hour - dayStartHour + 24) % 24;
    return CrisisAnalysis(
      crisisKey: row.crisisKey,
      dayKey: mappedDayKey,
      hour: mappedHour,
      tension: row.tension,
      occurredAt: occurredAt,
      situation: row.situation,
      thoughts: row.thoughts,
      feelings: row.feelings,
      behavior: row.behavior,
      consequences: row.consequences,
    );
  }

  Future<CrisisAnalysis?> loadCrisisAnalysis(
    String crisisKey, {
    int dayStartHour = 0,
  }) async {
    final row = await (select(
      crisisAnalyses,
    )..where((table) => table.crisisKey.equals(crisisKey))).getSingleOrNull();
    if (row == null) return null;
    return _rowToCrisisAnalysis(row, dayStartHour);
  }

  Future<List<CrisisAnalysis>> loadCrisisAnalyses({
    int dayStartHour = 0,
  }) async {
    final rows = await select(crisisAnalyses).get();
    return rows.map((row) => _rowToCrisisAnalysis(row, dayStartHour)).toList();
  }

  Future<void> saveCrisisAnalysis(
    CrisisAnalysis analysis, {
    int dayStartHour = 0,
  }) async {
    final occurredAt = analysis.occurredAt ??
        dateFromDayKey(analysis.dayKey).add(
          Duration(hours: dayStartHour + analysis.hour),
        );
    await into(crisisAnalyses).insertOnConflictUpdate(
      CrisisAnalysesCompanion.insert(
        crisisKey: analysis.crisisKey,
        occurredAtMillis: occurredAt.millisecondsSinceEpoch,
        tension: analysis.tension,
        situation: Value(analysis.situation),
        thoughts: Value(analysis.thoughts),
        feelings: Value(analysis.feelings),
        behavior: Value(analysis.behavior),
        consequences: Value(analysis.consequences),
      ),
    );
  }

  int _weekMondayKeyForDayKey(int dayKey) {
    final d = dateFromDayKey(dayKey);
    return dayKeyFromDate(d.subtract(Duration(days: d.weekday - 1)));
  }

  Future<DailyProtocolLog?> loadDailyLog(int dayKey) async {
    final row = await (select(
      dailyLogs,
    )..where((table) => table.dayKey.equals(dayKey))).getSingleOrNull();
    final isSunday = dateFromDayKey(dayKey).weekday == DateTime.sunday;
    final weeklyRow = isSunday
        ? await (select(weeklyReviews)..where(
                (t) => t.weekMondayKey.equals(_weekMondayKeyForDayKey(dayKey)),
              ))
              .getSingleOrNull()
        : null;
    if (row == null) {
      if (weeklyRow == null) return null;
      return _mergeWeeklyReview(DailyProtocolLog(dayKey: dayKey), weeklyRow);
    }
    return _rowToDailyLog(row, weeklyRow: weeklyRow);
  }

  Future<Map<int, DailyProtocolLog>> loadDailyLogs() async {
    final rows = await select(dailyLogs).get();
    final weeklyRows = await select(weeklyReviews).get();
    final weeklyByMonday = {
      for (final w in weeklyRows) w.weekMondayKey: w,
    };
    final result = <int, DailyProtocolLog>{};
    for (final row in rows) {
      final isSunday = dateFromDayKey(row.dayKey).weekday == DateTime.sunday;
      final weeklyRow = isSunday
          ? weeklyByMonday[_weekMondayKeyForDayKey(row.dayKey)]
          : null;
      result[row.dayKey] = _rowToDailyLog(row, weeklyRow: weeklyRow);
    }
    for (final w in weeklyRows) {
      final sundayKey = dayKeyFromDate(
        dateFromDayKey(w.weekMondayKey).add(const Duration(days: 6)),
      );
      if (!result.containsKey(sundayKey)) {
        result[sundayKey] = _mergeWeeklyReview(
          DailyProtocolLog(dayKey: sundayKey),
          w,
        );
      }
    }
    return result;
  }

  DailyProtocolLog _mergeWeeklyReview(
    DailyProtocolLog log,
    WeeklyReview weeklyRow,
  ) {
    final weeklyGoalsRaw = jsonDecode(weeklyRow.weeklyGoalsJson);
    final weeklyGoals = weeklyGoalsRaw is List
        ? weeklyGoalsRaw
              .whereType<Map>()
              .map((e) => WeeklyGoal.fromJson(Map<String, dynamic>.from(e)))
              .toList()
        : const <WeeklyGoal>[];
    final highlights = _decodeMap(weeklyRow.highlightsJson);
    final mergedCustom = Map<String, dynamic>.from(log.customValues)
      ..addAll(highlights);
    return log.copyWith(
      weeklyGoals: weeklyGoals,
      mostPleasantWeekly: weeklyRow.mostPleasantWeekly,
      mostUnpleasantWeekly: weeklyRow.mostUnpleasantWeekly,
      customValues: mergedCustom,
    );
  }

  DailyProtocolLog _rowToDailyLog(DailyLog row, {WeeklyReview? weeklyRow}) {
    final customMap = _decodeMap(row.customValuesJson);
    final dailyGoalStatus = GoalStatus.fromValue(row.dailyGoalStatus);
    final therapyTasksStatus = GoalStatus.fromValue(row.therapyTasksStatus);

    final log = DailyProtocolLog(
      dayKey: row.dayKey,
      dailyGoal: row.dailyGoal,
      dailyGoalAchieved: switch (dailyGoalStatus) {
        GoalStatus.achieved => true,
        GoalStatus.notAchieved => false,
        GoalStatus.partial || null => null,
      },
      dailyGoalStatus: dailyGoalStatus,
      pleasantEvents: _decodeText(row.pleasantEvents),
      difficultEvents: _decodeText(row.difficultEvents),
      selfEfficacyMoment: row.selfEfficacyMoment,
      distress: row.distress,
      selfCompassion: row.selfCompassion,
      suicidalIdeation: row.suicidalIdeation,
      dissociation: row.dissociation,
      sleepQuality: row.sleepQuality,
      newWaysData: _decodeMap(row.newWaysJson),
      skillsApplied: row.skillsApplied,
      therapyTrust: row.therapyTrust,
      problemBehaviorsData: _decodeMap(row.problemBehaviorsJson),
      pleasantActivities: row.pleasantActivities,
      exercise: row.exerciseLevel,
      therapyTasks: switch (therapyTasksStatus) {
        GoalStatus.achieved => true,
        GoalStatus.notAchieved => false,
        GoalStatus.partial || null => null,
      },
      therapyTasksStatus: therapyTasksStatus,
      fluidIntakeMl: row.fluidIntakeMl ?? 0,
      menstruation: row.menstruation,
      customValues: customMap,
    );
    return weeklyRow != null ? _mergeWeeklyReview(log, weeklyRow) : log;
  }

  Future<void> saveDailyLog(DailyProtocolLog log) async {
    final effectiveStatus = log.effectiveDailyGoalStatus;
    final effectiveTherapyTasks = log.effectiveTherapyTasksStatus;

    final customValuesToSave = Map<String, dynamic>.from(log.customValues);
    customValuesToSave.remove('_recorded');
    customValuesToSave.remove('_dailyGoalStatus');
    customValuesToSave.remove('_therapyTasksStatus');
    customValuesToSave.remove('_weeklyGoals');

    final highlightsMap = <String, dynamic>{};
    final weeklyKeys = customValuesToSave.keys
        .where((k) => k.startsWith('_weekly_'))
        .toList();
    for (final k in weeklyKeys) {
      highlightsMap[k] = customValuesToSave.remove(k);
    }

    final hasWeeklyData = log.weeklyGoals.isNotEmpty ||
        highlightsMap.isNotEmpty ||
        log.mostPleasantWeekly.isNotEmpty ||
        log.mostUnpleasantWeekly.isNotEmpty;
    if (hasWeeklyData ||
        dateFromDayKey(log.dayKey).weekday == DateTime.sunday) {
      final mondayKey = _weekMondayKeyForDayKey(log.dayKey);
      if (hasWeeklyData) {
        await into(weeklyReviews).insertOnConflictUpdate(
          WeeklyReviewsCompanion.insert(
            weekMondayKey: Value(mondayKey),
            weeklyGoalsJson: Value(
              jsonEncode(log.weeklyGoals.map((g) => g.toJson()).toList()),
            ),
            highlightsJson: Value(jsonEncode(highlightsMap)),
            mostPleasantWeekly: Value(log.mostPleasantWeekly),
            mostUnpleasantWeekly: Value(log.mostUnpleasantWeekly),
          ),
        );
      } else {
        await (delete(
          weeklyReviews,
        )..where((t) => t.weekMondayKey.equals(mondayKey))).go();
      }
    }

    await into(dailyLogs).insertOnConflictUpdate(
      DailyLogsCompanion.insert(
        dayKey: Value(log.dayKey),
        dailyGoal: Value(log.dailyGoal),
        dailyGoalStatus: Value(effectiveStatus?.storageValue),
        pleasantEvents: Value(log.pleasantEvents),
        difficultEvents: Value(log.difficultEvents),
        selfEfficacyMoment: Value(log.selfEfficacyMoment),
        distress: Value(log.distress),
        selfCompassion: Value(log.selfCompassion),
        suicidalIdeation: Value(log.suicidalIdeation),
        dissociation: Value(log.dissociation),
        sleepQuality: Value(log.sleepQuality),
        newWaysJson: Value(jsonEncode(log.newWaysData)),
        skillsApplied: Value(log.skillsApplied),
        therapyTrust: Value(log.therapyTrust),
        problemBehaviorsJson: Value(jsonEncode(log.problemBehaviorsData)),
        pleasantActivities: Value(log.pleasantActivities),
        exerciseLevel: Value(log.exercise),
        therapyTasksStatus: Value(effectiveTherapyTasks?.storageValue),
        fluidIntakeMl: Value(
          log.fluidIntakeMl == 0 && log.customValues['_fluid_set'] != true
              ? null
              : log.fluidIntakeMl,
        ),
        menstruation: Value(log.menstruation),
        customValuesJson: Value(jsonEncode(customValuesToSave)),
      ),
    );
  }

  /// Migrates keys in `daily_logs.problem_behaviors_json` when a target behavior
  /// is renamed in Setup so historical entries are preserved.
  Future<void> renameTargetBehavior(String oldName, String newName) =>
      _renameDailyLogJsonKey(oldName, newName, isBehavior: true);

  /// Migrates keys in `daily_logs.new_ways_json` when a skill is renamed in
  /// Setup so historical entries are preserved.
  Future<void> renameSkill(String oldName, String newName) =>
      _renameDailyLogJsonKey(oldName, newName, isBehavior: false);

  Future<void> _renameDailyLogJsonKey(
    String oldName,
    String newName, {
    required bool isBehavior,
  }) async {
    if (oldName == newName || oldName.isEmpty || newName.isEmpty) return;
    await transaction(() async {
      final rows = await select(dailyLogs).get();
      for (final row in rows) {
        final map = _decodeMap(
          isBehavior ? row.problemBehaviorsJson : row.newWaysJson,
        );
        if (!map.containsKey(oldName)) continue;
        final existing = map.remove(oldName);
        map.putIfAbsent(newName, () => existing);
        final encoded = jsonEncode(map);
        await (update(dailyLogs)..where((t) => t.dayKey.equals(row.dayKey)))
            .write(
              isBehavior
                  ? DailyLogsCompanion(problemBehaviorsJson: Value(encoded))
                  : DailyLogsCompanion(newWaysJson: Value(encoded)),
            );
      }
    });
  }

  Future<List<TensionPoint>> loadTensionPoints(
    int dayKey, {
    int dayStartHour = 0,
  }) async {
    final cycleStart = dateFromDayKey(dayKey).add(Duration(hours: dayStartHour));
    final cycleEnd = cycleStart.add(const Duration(hours: 24));
    final rows =
        await (select(tensionLogs)
              ..where(
                (table) =>
                    table.occurredAtMillis.isBiggerOrEqualValue(
                      cycleStart.millisecondsSinceEpoch,
                    ) &
                    table.occurredAtMillis.isSmallerThanValue(
                      cycleEnd.millisecondsSinceEpoch,
                    ),
              )
              ..orderBy([
                (table) => OrderingTerm.asc(table.occurredAtMillis),
              ]))
            .get();
    return rows.map((row) {
      final occurredAt = DateTime.fromMillisecondsSinceEpoch(
        row.occurredAtMillis,
      );
      final slot = (occurredAt.hour - dayStartHour + 24) % 24;
      return TensionPoint(
        hour: slot,
        tension: row.tension,
        loggedAt: DateTime.fromMillisecondsSinceEpoch(row.loggedAtMillis),
        occurredAt: occurredAt,
      );
    }).toList();
  }

  Future<Map<int, List<TensionPoint>>> loadAllTensionPoints({
    int dayStartHour = 0,
  }) async {
    final rows = await (select(
      tensionLogs,
    )..orderBy([(table) => OrderingTerm.asc(table.occurredAtMillis)])).get();
    final result = <int, List<TensionPoint>>{};
    for (final row in rows) {
      final occurredAt = DateTime.fromMillisecondsSinceEpoch(
        row.occurredAtMillis,
      );
      final mappedDayKey = dayKeyFromDate(
        cycleDateFor(occurredAt, dayStartHour: dayStartHour),
      );
      final slot = (occurredAt.hour - dayStartHour + 24) % 24;
      result
          .putIfAbsent(mappedDayKey, () => [])
          .add(
            TensionPoint(
              hour: slot,
              tension: row.tension,
              loggedAt: DateTime.fromMillisecondsSinceEpoch(row.loggedAtMillis),
              occurredAt: occurredAt,
            ),
          );
    }
    return result;
  }

  Future<void> saveTensionPoint(
    int dayKey,
    TensionPoint point, {
    int dayStartHour = 0,
  }) async {
    final occurredAt = point.occurredAt ??
        dateFromDayKey(dayKey).add(Duration(hours: dayStartHour + point.hour));
    await into(tensionLogs).insertOnConflictUpdate(
      TensionLogsCompanion.insert(
        occurredAtMillis: Value(occurredAt.millisecondsSinceEpoch),
        tension: point.tension,
        loggedAtMillis: point.loggedAt.millisecondsSinceEpoch,
      ),
    );
  }

  Future<void> deleteTensionPoint(
    int dayKey,
    int hour, {
    int dayStartHour = 0,
  }) async {
    final occurredAt =
        dateFromDayKey(dayKey).add(Duration(hours: dayStartHour + hour));
    await (delete(tensionLogs)..where(
          (table) =>
              table.occurredAtMillis.equals(occurredAt.millisecondsSinceEpoch),
        ))
        .go();
  }

  Future<Map<String, dynamic>> exportSnapshot() async {
    final config = await loadConfig();
    final dailyLogs = await loadDailyLogs();
    final analyses = await loadCrisisAnalyses(
      dayStartHour: config.cycle.startHour,
    );
    final tensionLogs = await loadAllTensionPoints(
      dayStartHour: config.cycle.startHour,
    );
    return {
      'version': 2,
      'schemaVersion': schemaVersion,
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
              if (analysis.occurredAt != null)
                'occurredAtMillis': analysis.occurredAt!.millisecondsSinceEpoch,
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
                if (point.occurredAt != null)
                  'occurredAtMillis': point.occurredAt!.millisecondsSinceEpoch,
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
    } else if (rawConfig['skillsLibrary'] is Map) {
      config.checkInTimes = SkillLibraryState.extractLegacyCheckInTimes(
            Map<String, dynamic>.from(rawConfig['skillsLibrary'] as Map),
          ) ??
          const ['20:00'];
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
      final occurredMillis = (analysis['occurredAtMillis'] as num?)?.toInt();
      await saveCrisisAnalysis(
        CrisisAnalysis(
          crisisKey: analysis['crisisKey'] as String,
          dayKey: analysis['dayKey'] as int,
          hour: analysis['hour'] as int,
          tension: analysis['tension'] as int,
          occurredAt: occurredMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(occurredMillis)
              : null,
          situation: analysis['situation'] as String,
          thoughts: analysis['thoughts'] as String,
          feelings: analysis['feelings'] as String,
          behavior: analysis['behavior'] as String,
          consequences: analysis['consequences'] as String,
        ),
        dayStartHour: config.cycle.startHour,
      );
    }

    for (final raw in (snapshot['tensionPoints'] as List? ?? const [])) {
      final point = Map<String, dynamic>.from(raw as Map);
      final occurredMillis = (point['occurredAtMillis'] as num?)?.toInt();
      await saveTensionPoint(
        point['dayKey'] as int,
        TensionPoint(
          hour: point['hour'] as int,
          tension: point['tension'] as int,
          loggedAt: DateTime.fromMillisecondsSinceEpoch(
            point['loggedAtMillis'] as int,
          ),
          occurredAt: occurredMillis != null
              ? DateTime.fromMillisecondsSinceEpoch(occurredMillis)
              : null,
        ),
        dayStartHour: config.cycle.startHour,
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
