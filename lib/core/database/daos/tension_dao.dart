import 'package:drift/drift.dart';

import '../../models/crisis_analysis.dart';
import '../../models/daily_log.dart';
import '../../models/dissociation_entry.dart';
import '../../models/tension_point.dart';
import '../../utils/date_key.dart';
import '../logbook_database.dart';

part 'tension_dao.g.dart';

@DriftAccessor(tables: [TensionLogs, CrisisAnalyses, DissociationEntries])
class TensionDao extends DatabaseAccessor<LogbookDatabase>
    with _$TensionDaoMixin {
  TensionDao(super.db);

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
    int minute = 0,
  }) async {
    final occurredAt = dateFromDayKey(dayKey).add(
      Duration(hours: dayStartHour + hour, minutes: minute),
    );
    await (delete(tensionLogs)..where(
          (table) =>
              table.occurredAtMillis.equals(occurredAt.millisecondsSinceEpoch),
        ))
        .go();
  }

  DissociationEntry _rowToDissociationEntry(
    DissociationEntryRow row,
    int dayStartHour,
  ) {
    final occurredAt =
        DateTime.fromMillisecondsSinceEpoch(row.occurredAtMillis);
    final mappedDayKey = dayKeyFromDate(
      cycleDateFor(occurredAt, dayStartHour: dayStartHour),
    );
    final mappedHour = (occurredAt.hour - dayStartHour + 24) % 24;
    return DissociationEntry(
      dayKey: mappedDayKey,
      hour: mappedHour,
      occurredAt: occurredAt,
      active: row.active,
      linkedHighTension: row.linkedHighTension,
      symptoms: row.symptoms,
      intensity: row.intensity,
      triggers: row.triggers,
      vulnerability: row.vulnerability,
      earlyWarnings: row.earlyWarnings,
      skillsTried: row.skillsTried,
      skillsHelpful: GoalStatus.fromValue(row.skillsHelpful),
      consequences: row.consequences,
    );
  }

  Future<List<DissociationEntry>> loadDissociationEntriesForDay(
    int dayKey, {
    int dayStartHour = 0,
    bool activeOnly = true,
  }) async {
    final cycleStart = dateFromDayKey(dayKey).add(Duration(hours: dayStartHour));
    final cycleEnd = cycleStart.add(const Duration(hours: 24));
    final query = select(dissociationEntries)
      ..where((table) {
        final range =
            table.occurredAtMillis.isBiggerOrEqualValue(
              cycleStart.millisecondsSinceEpoch,
            ) &
            table.occurredAtMillis.isSmallerThanValue(
              cycleEnd.millisecondsSinceEpoch,
            );
        return activeOnly ? (range & table.active.equals(true)) : range;
      })
      ..orderBy([(table) => OrderingTerm.asc(table.occurredAtMillis)]);
    final rows = await query.get();
    return rows
        .map((row) => _rowToDissociationEntry(row, dayStartHour))
        .toList();
  }

  Future<List<DissociationEntry>> loadAllDissociationEntries({
    int dayStartHour = 0,
    bool activeOnly = true,
  }) async {
    final query = select(dissociationEntries)
      ..orderBy([(table) => OrderingTerm.asc(table.occurredAtMillis)]);
    if (activeOnly) {
      query.where((table) => table.active.equals(true));
    }
    final rows = await query.get();
    return rows
        .map((row) => _rowToDissociationEntry(row, dayStartHour))
        .toList();
  }

  Future<DissociationEntry?> loadDissociationEntryByMillis(
    int occurredAtMillis, {
    int dayStartHour = 0,
  }) async {
    final row = await (select(dissociationEntries)
          ..where((table) => table.occurredAtMillis.equals(occurredAtMillis)))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToDissociationEntry(row, dayStartHour);
  }

  Future<DissociationEntry> activateDissociationPoint(
    int dayKey,
    int hour, {
    int dayStartHour = 0,
    int minute = 0,
    int? intensity,
  }) async {
    final occurredAt = dateFromDayKey(dayKey).add(
      Duration(hours: dayStartHour + hour, minutes: minute),
    );
    final millis = occurredAt.millisecondsSinceEpoch;
    final existing = await loadDissociationEntryByMillis(
      millis,
      dayStartHour: dayStartHour,
    );
    if (existing != null) {
      final reactivated = existing.copyWith(
        active: true,
        intensity: intensity ?? existing.intensity,
      );
      await saveDissociationEntry(reactivated);
      return reactivated;
    }
    final fresh = DissociationEntry(
      dayKey: dayKey,
      hour: hour,
      occurredAt: occurredAt,
      active: true,
      intensity: intensity,
    );
    await saveDissociationEntry(fresh);
    return fresh;
  }

  Future<void> deactivateDissociationPoint(
    int dayKey,
    int hour, {
    int dayStartHour = 0,
    int minute = 0,
  }) async {
    final occurredAt = dateFromDayKey(dayKey).add(
      Duration(hours: dayStartHour + hour, minutes: minute),
    );
    final millis = occurredAt.millisecondsSinceEpoch;
    await (update(dissociationEntries)
          ..where((table) => table.occurredAtMillis.equals(millis)))
        .write(const DissociationEntriesCompanion(active: Value(false)));
  }

  Future<void> saveDissociationEntry(DissociationEntry entry) async {
    await into(dissociationEntries).insertOnConflictUpdate(
      DissociationEntriesCompanion.insert(
        occurredAtMillis: Value(entry.occurredAt.millisecondsSinceEpoch),
        active: Value(entry.active),
        linkedHighTension: Value(entry.linkedHighTension),
        symptoms: Value(entry.symptoms),
        intensity: Value(entry.intensity),
        triggers: Value(entry.triggers),
        vulnerability: Value(entry.vulnerability),
        earlyWarnings: Value(entry.earlyWarnings),
        skillsTried: Value(entry.skillsTried),
        skillsHelpful: Value(entry.skillsHelpful?.storageValue),
        consequences: Value(entry.consequences),
      ),
    );
  }
}
