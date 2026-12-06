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
