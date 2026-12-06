import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/daily_log.dart';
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

    test('renameTargetBehavior and renameSkill migrate historical daily_logs keys',
        () async {
      await database.saveDailyLog(
        const DailyProtocolLog(
          dayKey: 20261205,
          problemBehaviorsData: {
            'Selbstverletzung': {'urge': 3, 'action': 'no'},
          },
          newWaysData: {
            'Gedankenstopp': {'thought': 'yes', 'tried': 2},
          },
        ),
      );

      await database.renameTargetBehavior('Selbstverletzung', 'SV');
      await database.renameSkill('Gedankenstopp', 'Stopp');

      final loaded = await database.loadDailyLog(20261205);
      expect(loaded, isNotNull);
      expect(loaded!.problemBehaviorsData.containsKey('Selbstverletzung'), isFalse);
      expect(loaded.problemBehaviorsData['SV'], {'urge': 3, 'action': 'no'});
      expect(loaded.newWaysData.containsKey('Gedankenstopp'), isFalse);
      expect(loaded.newWaysData['Stopp'], {'thought': 'yes', 'tried': 2});
    });

    test('restoreSnapshot automatically migrates legacy pre-v18 backup JSON',
        () async {
      final legacySnapshot = <String, dynamic>{
        'version': 2,
        'config': {
          'dayStartHour': 4,
          'targetBehaviors': ['Selbstverletzung'],
          'skills': ['Gedankenstopp'],
          'hydrationTracked': false,
          'sleepHours': 7,
          'crisisPopupWindowMinutes': 90,
          'showCrisisContacts': true,
          'languageCode': 'de',
          'themeMode': 'dark',
          'skillsLibrary': {
            'checkInTimes': ['08:30', '20:15'],
          },
        },
        'dailyLogs': [
          {
            'dayKey': 20261206, // Sunday
            'dailyGoal': 'Stay grounded',
            'dailyGoalAchieved': true,
            'weeklyGoals': [
              {'text': 'Walk daily', 'status': 'partial'},
            ],
            'mostPleasantWeekly': 'Sunny walk',
            'distress': 3,
            'therapyTasks': false,
            'customValues': {
              '_weekly_pleasant': 'Sunny walk',
              '_weekly_day_pleasant': 20261205,
            },
          },
        ],
        'crisisAnalyses': [
          {
            'crisisKey': '20261205-23',
            'dayKey': 20261205,
            'hour': 23,
            'tension': 8,
            'situation': 'Legacy crisis',
            'thoughts': '',
            'feelings': '',
            'behavior': '',
            'consequences': '',
          },
        ],
        'tensionPoints': [
          {
            'dayKey': 20261205,
            'hour': 23,
            'tension': 8,
            'loggedAtMillis': DateTime(2026, 12, 6, 3, 5).millisecondsSinceEpoch,
          },
        ],
      };

      await database.restoreSnapshot(legacySnapshot);

      final cfg = await database.loadConfig();
      expect(cfg.checkInTimes, ['08:30', '20:15']);

      final sunday = await database.loadDailyLog(20261206);
      expect(sunday, isNotNull);
      expect(sunday!.effectiveDailyGoalStatus, GoalStatus.achieved);
      expect(sunday.effectiveTherapyTasksStatus, GoalStatus.notAchieved);
      expect(sunday.distress, 3);
      expect(sunday.selfCompassion, isNull);
      expect(sunday.weeklyGoals.length, 1);
      expect(sunday.weeklyGoals.first.status, GoalStatus.partial);
      expect(sunday.mostPleasantWeekly, 'Sunny walk');
      expect(sunday.customValues['_weekly_day_pleasant'], 20261205);

      final ptsUnder2 =
          await database.loadTensionPoints(20261206, dayStartHour: 2);
      expect(ptsUnder2.length, 1);
      expect(ptsUnder2.first.hour, 1);

      final analysesUnder2 =
          await database.loadCrisisAnalyses(dayStartHour: 2);
      expect(analysesUnder2.length, 1);
      expect(analysesUnder2.first.dayKey, 20261206);
      expect(analysesUnder2.first.hour, 1);
    });

    test('schema v16 to v18 migration preserves nullable metrics and weekly_reviews',
        () async {
      final tempDir = Directory.systemTemp.createTempSync('logbook_v18_mig_');
      addTearDown(() => tempDir.deleteSync(recursive: true));
      final dbFile = File('${tempDir.path}/legacy_v16.sqlite');

      final seedDb = NativeDatabase(
        dbFile,
        setup: (raw) {
          raw.execute('PRAGMA user_version = 16;');
          raw.execute('''
            CREATE TABLE logbook_settings (
              id INTEGER NOT NULL PRIMARY KEY,
              day_start_hour INTEGER NOT NULL DEFAULT 4,
              target_behaviors TEXT NOT NULL DEFAULT '["Selbstverletzung"]',
              skills TEXT NOT NULL DEFAULT '["Gedankenstopp"]',
              crisis_popup_window_minutes INTEGER NOT NULL DEFAULT 90,
              show_crisis_contacts INTEGER NOT NULL DEFAULT 1,
              trusted_contact_number TEXT NOT NULL DEFAULT '',
              crisis_hotline_number TEXT NOT NULL DEFAULT '',
              language_code TEXT,
              theme_mode TEXT NOT NULL DEFAULT 'system_material_you',
              log_layout_json TEXT NOT NULL DEFAULT '[]',
              skills_library_json TEXT NOT NULL DEFAULT '{}',
              check_in_times_json TEXT,
              daily_goal_morning_times TEXT NOT NULL DEFAULT '["06:00"]',
              daily_goal_evening_times TEXT NOT NULL DEFAULT '[]',
              curve_reminder_times TEXT NOT NULL DEFAULT '["10:00","17:00"]',
              default_tab TEXT NOT NULL DEFAULT 'curve',
              user_name TEXT NOT NULL DEFAULT '',
              user_name_prompted INTEGER NOT NULL DEFAULT 0,
              curve_lock_mode TEXT NOT NULL DEFAULT 'on_if_entry',
              goals_lock_mode TEXT NOT NULL DEFAULT 'empty_unlocked',
              log_lock_mode TEXT NOT NULL DEFAULT 'past_days',
              review_settings_json TEXT NOT NULL DEFAULT '{}'
            );
          ''');
          raw.execute('INSERT INTO logbook_settings (id, day_start_hour) VALUES (1, 4);');
          raw.execute('''
            CREATE TABLE daily_logs (
              day_key INTEGER NOT NULL PRIMARY KEY,
              daily_goal TEXT NOT NULL DEFAULT '',
              daily_goal_achieved INTEGER,
              pleasant_events TEXT NOT NULL DEFAULT '',
              difficult_events TEXT NOT NULL DEFAULT '',
              self_efficacy_moment TEXT NOT NULL DEFAULT '',
              distress INTEGER NOT NULL DEFAULT 0,
              self_compassion INTEGER NOT NULL DEFAULT 0,
              suicidal_ideation INTEGER NOT NULL DEFAULT 0,
              dissociation INTEGER NOT NULL DEFAULT 0,
              sleep_quality INTEGER NOT NULL DEFAULT 0,
              new_ways_json TEXT NOT NULL DEFAULT '{}',
              skills_applied INTEGER NOT NULL DEFAULT 0,
              therapy_trust INTEGER NOT NULL DEFAULT 0,
              problem_behaviors_json TEXT NOT NULL DEFAULT '{}',
              pleasant_activities INTEGER NOT NULL DEFAULT 0,
              exercise_level INTEGER NOT NULL DEFAULT 0,
              therapy_tasks_done INTEGER NOT NULL DEFAULT 0,
              fluid_intake_ml INTEGER NOT NULL DEFAULT 0,
              menstruation INTEGER NOT NULL DEFAULT 0,
              most_pleasant_weekly TEXT NOT NULL DEFAULT '',
              most_unpleasant_weekly TEXT NOT NULL DEFAULT '',
              custom_values_json TEXT NOT NULL DEFAULT '{}'
            );
          ''');
          raw.execute('''
            INSERT INTO daily_logs (
              day_key, daily_goal, distress, most_pleasant_weekly, custom_values_json
            ) VALUES (
              20261206,
              'Breathe',
              4,
              'Coffee with friend',
              '{"_recorded":["distress"],"_dailyGoalStatus":"partial","_weeklyGoals":[{"text":"Rest","status":"yes"}],"_weekly_pleasant":"Coffee with friend","custom_note":"ok"}'
            );
          ''');
          raw.execute('''
            CREATE TABLE tension_logs (
              day_key INTEGER NOT NULL,
              hour INTEGER NOT NULL,
              tension INTEGER NOT NULL,
              logged_at_millis INTEGER NOT NULL,
              PRIMARY KEY (day_key, hour)
            );
          ''');
          raw.execute('''
            CREATE TABLE crisis_analyses (
              crisis_key TEXT NOT NULL PRIMARY KEY,
              day_key INTEGER NOT NULL,
              hour INTEGER NOT NULL,
              tension INTEGER NOT NULL,
              situation TEXT NOT NULL DEFAULT '',
              thoughts TEXT NOT NULL DEFAULT '',
              feelings TEXT NOT NULL DEFAULT '',
              behavior TEXT NOT NULL DEFAULT '',
              consequences TEXT NOT NULL DEFAULT ''
            );
          ''');
        },
      );
      final migrated = LogbookDatabase(seedDb);
      addTearDown(migrated.close);

      final sunday = await migrated.loadDailyLog(20261206);
      expect(sunday, isNotNull);
      expect(sunday!.distress, 4);
      expect(sunday.selfCompassion, isNull); // was unrecorded!
      expect(sunday.effectiveDailyGoalStatus, GoalStatus.partial);
      expect(sunday.weeklyGoals.length, 1);
      expect(sunday.weeklyGoals.first.text, 'Rest');
      expect(sunday.mostPleasantWeekly, 'Coffee with friend');
      expect(sunday.customValues['custom_note'], 'ok');
    });
  });
}
