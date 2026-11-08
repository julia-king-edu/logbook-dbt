import 'dart:io';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

import '../models/logbook_config.dart';
import '../models/crisis_analysis.dart';
import '../models/daily_log.dart';
import '../models/tension_point.dart';

part 'logbook_database.g.dart';

class LogbookSettings extends Table {
  IntColumn get id => integer()();
  IntColumn get dayStartHour => integer().withDefault(const Constant(4))();
  TextColumn get targetBehaviors =>
      text().withDefault(const Constant('["Self-harm urges"]'))();
  TextColumn get skills =>
      text().withDefault(const Constant('["Pause and breathe"]'))();
  BoolColumn get hydrationTracked =>
      boolean().withDefault(const Constant(false))();
  IntColumn get sleepHours => integer().withDefault(const Constant(7))();
  IntColumn get crisisPopupWindowMinutes =>
      integer().withDefault(const Constant(90))();
  BoolColumn get showCrisisContacts =>
      boolean().withDefault(const Constant(true))();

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
  IntColumn get distress => integer().withDefault(const Constant(0))();
  IntColumn get selfCompassion => integer().withDefault(const Constant(0))();
  IntColumn get dissociation => integer().withDefault(const Constant(0))();
  IntColumn get suicidalIdeation => integer().withDefault(const Constant(0))();
  TextColumn get pleasantEvents => text().withDefault(const Constant('[]'))();
  TextColumn get difficultEvents => text().withDefault(const Constant('[]'))();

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
  int get schemaVersion => 4;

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
    },
  );

  Future<LogbookConfig> loadConfig() async {
    final row = await select(logbookSettings).getSingleOrNull();
    if (row == null) {
      final config = LogbookConfig();
      await saveConfig(config);
      return config;
    }

    final config =
        LogbookConfig(cycle: DayCycleConfig(startHour: row.dayStartHour))
          ..targetBehaviors.replaceRange(
            0,
            1,
            _decodeList(row.targetBehaviors, 'Self-harm urges'),
          )
          ..skills.replaceRange(
            0,
            1,
            _decodeList(row.skills, 'Pause and breathe'),
          )
          ..hydrationTracked = row.hydrationTracked
          ..sleepHours = row.sleepHours
          ..crisisPopupWindowMinutes = row.crisisPopupWindowMinutes
          ..showCrisisContacts = row.showCrisisContacts;
    return config;
  }

  Future<void> saveConfig(LogbookConfig config) async {
    await into(logbookSettings).insertOnConflictUpdate(
      LogbookSettingsCompanion.insert(
        id: const Value(1),
        dayStartHour: Value(config.cycle.startHour),
        targetBehaviors: Value(_encodeList(config.targetBehaviors)),
        skills: Value(_encodeList(config.skills)),
        hydrationTracked: Value(config.hydrationTracked),
        sleepHours: Value(config.sleepHours),
        crisisPopupWindowMinutes: Value(config.crisisPopupWindowMinutes),
        showCrisisContacts: Value(config.showCrisisContacts),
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
    return DailyProtocolLog(
      dayKey: row.dayKey,
      distress: row.distress,
      selfCompassion: row.selfCompassion,
      dissociation: row.dissociation,
      suicidalIdeation: row.suicidalIdeation,
      pleasantEvents: _decodeList(row.pleasantEvents, ''),
      difficultEvents: _decodeList(row.difficultEvents, ''),
    );
  }

  Future<Map<int, DailyProtocolLog>> loadDailyLogs() async {
    final rows = await select(dailyLogs).get();
    return {
      for (final row in rows)
        row.dayKey: DailyProtocolLog(
          dayKey: row.dayKey,
          distress: row.distress,
          selfCompassion: row.selfCompassion,
          dissociation: row.dissociation,
          suicidalIdeation: row.suicidalIdeation,
          pleasantEvents: _decodeList(row.pleasantEvents, ''),
          difficultEvents: _decodeList(row.difficultEvents, ''),
        ),
    };
  }

  Future<void> saveDailyLog(DailyProtocolLog log) async {
    await into(dailyLogs).insertOnConflictUpdate(
      DailyLogsCompanion.insert(
        dayKey: Value(log.dayKey),
        distress: Value(log.distress),
        selfCompassion: Value(log.selfCompassion),
        dissociation: Value(log.dissociation),
        suicidalIdeation: Value(log.suicidalIdeation),
        pleasantEvents: Value(_encodeList(log.pleasantEvents)),
        difficultEvents: Value(_encodeList(log.difficultEvents)),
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
      'version': 1,
      'config': {
        'dayStartHour': config.cycle.startHour,
        'targetBehaviors': config.targetBehaviors,
        'skills': config.skills,
        'hydrationTracked': config.hydrationTracked,
        'sleepHours': config.sleepHours,
        'crisisPopupWindowMinutes': config.crisisPopupWindowMinutes,
        'showCrisisContacts': config.showCrisisContacts,
      },
      'dailyLogs': dailyLogs.values
          .map(
            (log) => {
              'dayKey': log.dayKey,
              'distress': log.distress,
              'selfCompassion': log.selfCompassion,
              'dissociation': log.dissociation,
              'suicidalIdeation': log.suicidalIdeation,
              'pleasantEvents': log.pleasantEvents,
              'difficultEvents': log.difficultEvents,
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
          )
          ..hydrationTracked = rawConfig['hydrationTracked'] as bool
          ..sleepHours = rawConfig['sleepHours'] as int
          ..crisisPopupWindowMinutes =
              rawConfig['crisisPopupWindowMinutes'] as int
          ..showCrisisContacts = rawConfig['showCrisisContacts'] as bool;
    await saveConfig(config);
    for (final raw in (snapshot['dailyLogs'] as List)) {
      final log = Map<String, dynamic>.from(raw as Map);
      await saveDailyLog(
        DailyProtocolLog(
          dayKey: log['dayKey'] as int,
          distress: log['distress'] as int,
          selfCompassion: log['selfCompassion'] as int,
          dissociation: log['dissociation'] as int,
          suicidalIdeation: log['suicidalIdeation'] as int,
          pleasantEvents: List<String>.from(log['pleasantEvents'] as List),
          difficultEvents: List<String>.from(log['difficultEvents'] as List),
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

  List<String> _decodeList(String value, String fallback) {
    final decoded = jsonDecode(value);
    if (decoded is List) {
      final values = decoded
          .whereType<String>()
          .where((item) => item.isNotEmpty)
          .toList();
      if (values.isNotEmpty) return values;
    }
    return fallback.isEmpty ? const [] : [fallback];
  }

  String _encodeList(List<String> values) => jsonEncode(values);
}

Future<LogbookDatabase> openLogbookDatabase() async {
  if (Platform.isAndroid) {
    await applyWorkaroundToOpenSqlCipherOnOldAndroidVersions();
  }

  final directory = await getApplicationDocumentsDirectory();
  final databaseFile = File('${directory.path}/logbook.sqlite');
  const databaseKey = String.fromEnvironment(
    'LOGBOOK_DB_KEY',
    defaultValue: 'logbook-week1-development-key',
  );

  return LogbookDatabase(
    NativeDatabase(
      databaseFile,
      setup: (database) {
        database.execute("PRAGMA key = '$databaseKey'");
      },
    ),
  );
}
