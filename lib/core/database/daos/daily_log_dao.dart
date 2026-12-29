import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/daily_log.dart';
import '../../utils/date_key.dart';
import '../db_json_helpers.dart';
import '../logbook_database.dart';

part 'daily_log_dao.g.dart';

@DriftAccessor(tables: [DailyLogs, WeeklyReviews])
class DailyLogDao extends DatabaseAccessor<LogbookDatabase>
    with _$DailyLogDaoMixin {
  DailyLogDao(super.db);

  Future<DailyProtocolLog?> loadDailyLog(
    int dayKey, {
    int weekStartDay = DateTime.monday,
  }) async {
    final row = await (select(
      dailyLogs,
    )..where((table) => table.dayKey.equals(dayKey))).getSingleOrNull();
    final isWeekEnd =
        dateFromDayKey(dayKey).weekday == weekEndWeekdayFor(weekStartDay);
    final weeklyRow = isWeekEnd
        ? await (select(weeklyReviews)..where(
                (t) => t.weekMondayKey.equals(
                  weekStartKeyForDayKey(dayKey, weekStartDay: weekStartDay),
                ),
              ))
              .getSingleOrNull()
        : null;
    if (row == null) {
      if (weeklyRow == null) return null;
      return _mergeWeeklyReview(DailyProtocolLog(dayKey: dayKey), weeklyRow);
    }
    return _rowToDailyLog(row, weeklyRow: weeklyRow);
  }

  Future<Map<int, DailyProtocolLog>> loadDailyLogs({
    int weekStartDay = DateTime.monday,
  }) async {
    final rows = await select(dailyLogs).get();
    final weeklyRows = await select(weeklyReviews).get();
    final weeklyByStart = {
      for (final w in weeklyRows) w.weekMondayKey: w,
    };
    final endWeekday = weekEndWeekdayFor(weekStartDay);
    final result = <int, DailyProtocolLog>{};
    for (final row in rows) {
      final isWeekEnd = dateFromDayKey(row.dayKey).weekday == endWeekday;
      final weeklyRow = isWeekEnd
          ? weeklyByStart[
              weekStartKeyForDayKey(row.dayKey, weekStartDay: weekStartDay)
            ]
          : null;
      result[row.dayKey] = _rowToDailyLog(row, weeklyRow: weeklyRow);
    }
    for (final w in weeklyRows) {
      final weekEndKey = weekEndKeyForStartKey(w.weekMondayKey);
      if (!result.containsKey(weekEndKey)) {
        result[weekEndKey] = _mergeWeeklyReview(
          DailyProtocolLog(dayKey: weekEndKey),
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
    final highlights = decodeDbMap(weeklyRow.highlightsJson);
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
    final customMap = decodeDbMap(row.customValuesJson);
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
      pleasantEvents: decodeDbText(row.pleasantEvents),
      difficultEvents: decodeDbText(row.difficultEvents),
      selfEfficacyMoment: row.selfEfficacyMoment,
      distress: row.distress,
      selfCompassion: row.selfCompassion,
      suicidalIdeation: row.suicidalIdeation,
      dissociation: row.dissociation,
      sleepQuality: row.sleepQuality,
      newWaysData: decodeDbMap(row.newWaysJson),
      skillsApplied: row.skillsApplied,
      therapyTrust: row.therapyTrust,
      problemBehaviorsData: decodeDbMap(row.problemBehaviorsJson),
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

  Future<void> saveDailyLog(
    DailyProtocolLog log, {
    int weekStartDay = DateTime.monday,
  }) async {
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
        dateFromDayKey(log.dayKey).weekday ==
            weekEndWeekdayFor(weekStartDay)) {
      final weekStartKey = weekStartKeyForDayKey(
        log.dayKey,
        weekStartDay: weekStartDay,
      );
      if (hasWeeklyData) {
        await into(weeklyReviews).insertOnConflictUpdate(
          WeeklyReviewsCompanion.insert(
            weekMondayKey: Value(weekStartKey),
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
        )..where((t) => t.weekMondayKey.equals(weekStartKey))).go();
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

  /// Returns `true` when at least one `weekly_reviews` row exists.
  Future<bool> hasAnyWeeklyReviews() async =>
      (await select(weeklyReviews).get()).isNotEmpty;

  /// Migrates `weekly_reviews` when the user changes [oldWeekStartDay] to
  /// [newWeekStartDay].
  ///
  /// - Weekly goals and legacy free-text highlights are shifted by [shiftDays].
  /// - Date-keyed highlights (`_weekly_day_*`) are re-homed into whichever new
  ///   7-day week contains their actual `dayKey`, using the shifted week
  ///   ([shiftDays]) as the tie-breaker if two old weeks collide.
  Future<void> migrateWeekStartDay({
    required int oldWeekStartDay,
    required int newWeekStartDay,
    required int shiftDays,
  }) async {
    if (oldWeekStartDay == newWeekStartDay) return;
    await transaction(() async {
      final rows = await select(weeklyReviews).get();
      if (rows.isEmpty) return;

      final migrated =
          <
            int,
            ({
              String weeklyGoalsJson,
              Map<String, dynamic> highlights,
              String mostPleasantWeekly,
              String mostUnpleasantWeekly,
            })
          >{};

      // Pass A: Shift weekly goals and legacy free-text highlights.
      for (final w in rows) {
        final newStartKey = dayKeyFromDate(
          dateFromDayKey(w.weekMondayKey).add(Duration(days: shiftDays)),
        );
        final rawHighlights = decodeDbMap(w.highlightsJson);
        final nonDayHighlights = <String, dynamic>{};
        for (final entry in rawHighlights.entries) {
          if (!entry.key.startsWith('_weekly_day_')) {
            nonDayHighlights[entry.key] = entry.value;
          }
        }
        final hasDayPleasant = rawHighlights.containsKey(
          '_weekly_day_pleasant_events',
        );
        final hasDayDifficult = rawHighlights.containsKey(
          '_weekly_day_difficult_events',
        );
        migrated[newStartKey] = (
          weeklyGoalsJson: w.weeklyGoalsJson,
          highlights: nonDayHighlights,
          mostPleasantWeekly: hasDayPleasant ? '' : w.mostPleasantWeekly,
          mostUnpleasantWeekly: hasDayDifficult ? '' : w.mostUnpleasantWeekly,
        );
      }

      // Pass B: Re-home date-keyed `_weekly_day_*` highlights by actual dayKey.
      for (final w in rows) {
        final shiftedKey = dayKeyFromDate(
          dateFromDayKey(w.weekMondayKey).add(Duration(days: shiftDays)),
        );
        final rawHighlights = decodeDbMap(w.highlightsJson);
        for (final entry in rawHighlights.entries) {
          if (!entry.key.startsWith('_weekly_day_')) continue;
          final rawVal = entry.value;
          if (rawVal is! num) continue;
          final targetDayKey = rawVal.toInt();
          final homeWeekKey = weekStartKeyForDayKey(
            targetDayKey,
            weekStartDay: newWeekStartDay,
          );
          final isPrimary = shiftedKey == homeWeekKey;
          final bucket = migrated.putIfAbsent(
            homeWeekKey,
            () => (
              weeklyGoalsJson: '[]',
              highlights: <String, dynamic>{},
              mostPleasantWeekly: '',
              mostUnpleasantWeekly: '',
            ),
          );
          if (!bucket.highlights.containsKey(entry.key) || isPrimary) {
            bucket.highlights[entry.key] = targetDayKey;
          }
        }
      }

      await delete(weeklyReviews).go();
      for (final entry in migrated.entries) {
        final data = entry.value;
        final hasData =
            data.weeklyGoalsJson != '[]' ||
            data.highlights.isNotEmpty ||
            data.mostPleasantWeekly.isNotEmpty ||
            data.mostUnpleasantWeekly.isNotEmpty;
        if (!hasData) continue;
        await into(weeklyReviews).insert(
          WeeklyReviewsCompanion.insert(
            weekMondayKey: Value(entry.key),
            weeklyGoalsJson: Value(data.weeklyGoalsJson),
            highlightsJson: Value(jsonEncode(data.highlights)),
            mostPleasantWeekly: Value(data.mostPleasantWeekly),
            mostUnpleasantWeekly: Value(data.mostUnpleasantWeekly),
          ),
        );
      }
    });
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
        final map = decodeDbMap(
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
}
