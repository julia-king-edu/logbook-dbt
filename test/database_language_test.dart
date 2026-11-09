import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';

void main() {
  group('LogbookDatabase languageCode setting', () {
    late LogbookDatabase database;

    setUp(() {
      database = LogbookDatabase(NativeDatabase.memory());
    });

    tearDown(() async {
      await database.close();
    });

    test('defaults to null (system default) on fresh config', () async {
      final config = await database.loadConfig();
      expect(config.languageCode, isNull);
    });

    test('persists languageCode changes to de and en', () async {
      final config = LogbookConfig();
      config.languageCode = 'de';
      await database.saveConfig(config);

      final loadedDe = await database.loadConfig();
      expect(loadedDe.languageCode, 'de');

      config.languageCode = 'en';
      await database.saveConfig(config);

      final loadedEn = await database.loadConfig();
      expect(loadedEn.languageCode, 'en');

      config.languageCode = null; // back to system
      await database.saveConfig(config);

      final loadedSystem = await database.loadConfig();
      expect(loadedSystem.languageCode, isNull);
    });

    test('exports and restores languageCode snapshot', () async {
      final config = LogbookConfig();
      config.languageCode = 'de';
      await database.saveConfig(config);

      final snapshot = await database.exportSnapshot();
      expect((snapshot['config'] as Map)['languageCode'], 'de');

      final freshDb = LogbookDatabase(NativeDatabase.memory());
      await freshDb.restoreSnapshot(snapshot);

      final restoredConfig = await freshDb.loadConfig();
      expect(restoredConfig.languageCode, 'de');
      await freshDb.close();
    });
  });
}
