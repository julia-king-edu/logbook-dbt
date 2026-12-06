import 'dart:io';
import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

import 'logbook_database.dart';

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
