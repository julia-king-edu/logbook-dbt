import 'dart:io';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

import '../models/logbook_config.dart';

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

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [LogbookSettings])
class LogbookDatabase extends _$LogbookDatabase {
  LogbookDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration =>
      MigrationStrategy(onCreate: (m) => m.createAll());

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
          ..sleepHours = row.sleepHours;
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
      ),
    );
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
    return [fallback];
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
