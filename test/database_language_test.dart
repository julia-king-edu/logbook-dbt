import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/crisis/crisis_safety_sheet.dart';
import 'package:logbook/l10n/app_localizations.dart';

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

    test('persists and restores trustedContactNumber and crisisHotlineNumber',
        () async {
      final config = LogbookConfig();
      expect(config.trustedContactNumber, '');
      expect(config.effectiveCrisisHotline('en'), '988');
      expect(config.effectiveCrisisHotline('de'), '116 123');

      config.trustedContactNumber = '+49 170 1234567';
      config.crisisHotlineNumber = '0800 111 0 222';
      expect(config.effectiveCrisisHotline('en'), '0800 111 0 222');

      await database.saveConfig(config);
      final loaded = await database.loadConfig();
      expect(loaded.trustedContactNumber, '+49 170 1234567');
      expect(loaded.crisisHotlineNumber, '0800 111 0 222');

      final snapshot = await database.exportSnapshot();
      final freshDb = LogbookDatabase(NativeDatabase.memory());
      await freshDb.restoreSnapshot(snapshot);
      final restored = await freshDb.loadConfig();
      expect(restored.trustedContactNumber, '+49 170 1234567');
      expect(restored.crisisHotlineNumber, '0800 111 0 222');
      await freshDb.close();
    });

    testWidgets(
        'CrisisContactButtons hides blank trusted contact and uses language default hotline',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('de'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: CrisisContactButtons(
              trustedContactNumber: '',
              crisisHotlineNumber: '',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('Vertrauensperson'), findsNothing);
      expect(find.textContaining('116 123'), findsOneWidget);
    });
  });
}
