import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/log_item_config.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/utils/date_key.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_de.dart';

void main() {
  late LogbookDatabase database;
  late LogbookConfig config;

  setUp(() {
    database = LogbookDatabase(NativeDatabase.memory());
    config = LogbookConfig();
  });

  tearDown(() async {
    await database.close();
  });

  Widget buildTestableWidget({
    required Widget child,
    Locale locale = const Locale('de'),
  }) {
    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(body: child),
    );
  }

  group('DailyProtocol Database Persistence', () {
    test('saves and restores all 5 sections and Sunday highlights', () async {
      final log = DailyProtocolLog(
        dayKey: 20261115,
        // Section 1: What happened?
        pleasantEvents: 'Sonniger Waldspaziergang',
        difficultEvents: 'Stressiges Telefonat',
        selfEfficacyMoment: 'Grenzen ruhig gesetzt',
        // Section 2: Symptoms
        distress: 4,
        selfCompassion: 3,
        suicidalIdeation: 2,
        dissociation: 1,
        sleepQuality: 4,
        // Section 3: New ways
        newWaysData: {
          'Gedankenstopp': {
            'thoughtOf': true,
            'tried': 3,
          },
        },
        skillsApplied: 4,
        therapyTrust: 5,
        // Section 4: Problem behavior
        problemBehaviorsData: {
          'Selbstverletzung': {
            'urge': 2,
            'action': false,
          },
        },
        // Section 5: Daily protocol
        pleasantActivities: 3,
        exercise: 2,
        therapyTasks: true,
        fluidIntakeMl: 2200,
        menstruation: false,
        // Sunday Highlights
        mostPleasantWeekly: 'Sonniger Waldspaziergang',
        mostUnpleasantWeekly: 'Stressiges Telefonat',
        // Custom fields
        customValues: {
          'custom_meditation': 15,
        },
      );

      await database.saveDailyLog(log);

      final loaded = await database.loadDailyLog(20261115);
      expect(loaded, isNotNull);
      expect(loaded!.pleasantEvents, 'Sonniger Waldspaziergang');
      expect(loaded.difficultEvents, 'Stressiges Telefonat');
      expect(loaded.selfEfficacyMoment, 'Grenzen ruhig gesetzt');

      expect(loaded.distress, 4);
      expect(loaded.selfCompassion, 3);
      expect(loaded.suicidalIdeation, 2);
      expect(loaded.dissociation, 1);
      expect(loaded.sleepQuality, 4);

      expect(loaded.newWaysData['Gedankenstopp']?['thoughtOf'], true);
      expect(loaded.newWaysData['Gedankenstopp']?['tried'], 3);
      expect(loaded.skillsApplied, 4);
      expect(loaded.therapyTrust, 5);

      expect(loaded.problemBehaviorsData['Selbstverletzung']?['urge'], 2);
      expect(loaded.problemBehaviorsData['Selbstverletzung']?['action'], false);

      expect(loaded.pleasantActivities, 3);
      expect(loaded.exercise, 2);
      expect(loaded.therapyTasks, true);
      expect(loaded.fluidIntakeMl, 2200);
      expect(loaded.menstruation, false);

      expect(loaded.mostPleasantWeekly, 'Sonniger Waldspaziergang');
      expect(loaded.mostUnpleasantWeekly, 'Stressiges Telefonat');
      expect(loaded.customValues['custom_meditation'], 15);
    });

    test('persists and restores layout customization', () async {
      final originalLayout = LogItemConfig.defaultLayout();
      expect(originalLayout.length, 17);

      // Disable menstruation, add a custom item
      final customized = config.layoutItems.map((item) {
        if (item.id == 'menstruation') {
          return item.copyWith(enabled: false);
        }
        return item;
      }).toList();

      customized.add(
        const LogItemConfig(
          id: 'custom_mood',
          section: 'symptoms',
          type: LogItemType.scale,
          customTitle: 'Stimmung',
          min: 0,
          max: 10,
        ),
      );

      config.layoutItems
        ..clear()
        ..addAll(customized);

      await database.saveConfig(config);

      final reloadedConfig = await database.loadConfig();
      expect(reloadedConfig.layoutItems.length, 18);

      final menstruationItem = reloadedConfig.layoutItems.firstWhere(
        (e) => e.id == 'menstruation',
      );
      expect(menstruationItem.enabled, isFalse);

      final customMood = reloadedConfig.layoutItems.firstWhere(
        (e) => e.id == 'custom_mood',
      );
      expect(customMood.customTitle, 'Stimmung');
      expect(customMood.max, 10);
    });
  });

  group('Sunday Weekly Highlights Dropdown Integration', () {
    testWidgets(
      'triggers crisis safety sheet when suicidal ideation >= 4',
      (tester) async {
        tester.view.physicalSize = const Size(800, 2400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          buildTestableWidget(
            child: DailyProtocolScreen(
              config: config,
              database: database,
              date: DateTime(2026, 11, 9),
              onDateChanged: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        final suicidalSlider = tester.widget<Slider>(
          find
              .byWidgetPredicate(
                (widget) => widget is Slider && widget.max == 6,
              )
              .first,
        );

        // Trigger level 4
        suicidalSlider.onChanged!(4.0);
        await tester.pumpAndSettle();

        // Emergency skill kit sheet should appear with warning reason
        final l10nDe = AppLocalizationsDe();
        expect(find.text(l10nDe.skillsChainHighStressTitle), findsOneWidget);
        expect(find.text(l10nDe.suicidalIdeationWarning(4)), findsOneWidget);
      },
    );

    testWidgets(
      'populates dropdown from Monday to Saturday logged events on Sunday',
      (tester) async {
        tester.view.physicalSize = const Size(800, 3000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        // Pre-populate Monday (2026-11-09) and Thursday (2026-11-12)
        await database.saveDailyLog(
          DailyProtocolLog(
            dayKey: 20261109,
            pleasantEvents: 'Montag Kaffee im Park',
            difficultEvents: 'Montag verschlafen',
          ),
        );
        await database.saveDailyLog(
          DailyProtocolLog(
            dayKey: 20261112,
            pleasantEvents: 'Donnerstag Buch fertig gelesen',
            difficultEvents: 'Donnerstag Zug verpasst',
          ),
        );

        config.logLockMode = LogbookConfig.logLockAllOff;
        // Render DailyProtocolScreen for Sunday (2026-11-15)
        await tester.pumpWidget(
          buildTestableWidget(
            child: DailyProtocolScreen(
              config: config,
              database: database,
              date: DateTime(2026, 11, 15),
              onDateChanged: (_) {},
            ),
          ),
        );
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();

        // Check dropdowns for pleasant and difficult entries
        expect(
          find.text('Aus den Einträgen dieser Woche wählen...'),
          findsNWidgets(2),
        );

        // Ensure the dropdown is scrolled into view and tapped
        final dropdownFinder =
            find.text('Aus den Einträgen dieser Woche wählen...').first;
        await tester.ensureVisible(dropdownFinder);
        await tester.pumpAndSettle();
        await tester.tap(dropdownFinder, warnIfMissed: false);
        await tester.pumpAndSettle();

        // Check that recorded weekly events appear in the dropdown menu with weekday prefix
        expect(find.text('(Mo) Montag Kaffee im Park').last, findsOneWidget);
        expect(find.text('(Do) Donnerstag Buch fertig gelesen').last, findsOneWidget);

        // Select '(Mo) Montag Kaffee im Park'
        await tester.tap(find.text('(Mo) Montag Kaffee im Park').last);
        await tester.pumpAndSettle();

        // Verify that the dropdown shows the selected item
        expect(find.text('(Mo) Montag Kaffee im Park'), findsOneWidget);

        // Also check that it gets persisted in Sunday's log (both dayKey and text)
        final sundayLog = await database.loadDailyLog(20261115);
        expect(sundayLog?.mostPleasantWeekly, 'Montag Kaffee im Park');
        expect(sundayLog?.customValues['_weekly_day_pleasant_events'], 20261109);
      },
    );

    test('default problem behavior is Selbstverletzung and skill is Gedankenstopp', () {
      final freshConfig = LogbookConfig();
      expect(freshConfig.targetBehaviors, ['Selbstverletzung']);
      expect(freshConfig.skills, ['Gedankenstopp']);
    });

    test('LogItemConfig scale customization roundtrips interpretation, valueLabels, and valueColors', () {
      const scaleItem = LogItemConfig(
        id: 'custom_anxiety',
        section: 'symptoms',
        type: LogItemType.scale,
        customTitle: 'Angst / Panik',
        min: 1,
        max: 6,
        interpretation: 'custom',
        valueLabels: {1: 'Kaum spürbar', 3: 'Mittel', 6: 'Panik'},
        valueColors: {
          1: 'positiveGreen',
          2: 'default',
          3: 'amber',
          6: 'coral',
        },
      );

      final json = scaleItem.toJson();
      final restored = LogItemConfig.fromJson(json);

      expect(restored.min, 1);
      expect(restored.max, 6);
      expect(restored.interpretation, 'custom');
      expect(restored.valueLabels[1], 'Kaum spürbar');
      expect(restored.valueLabels[6], 'Panik');
      expect(restored.valueColors[1], 'positiveGreen');
      expect(restored.valueColors[6], 'coral');

      expect(restored.colorForValue(1), LogbookColors.positiveGreen);
      expect(restored.colorForValue(2), LogbookColors.aqua);
      expect(restored.colorForValue(3), LogbookColors.amber);
      expect(restored.colorForValue(6), LogbookColors.coral);
    });

    testWidgets('suicidal ideation shows correct color per level', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Level 0: 0 = keine -> positiveGreen
      await database.saveDailyLog(DailyProtocolLog(dayKey: 20261109, suicidalIdeation: 0));
      await tester.pumpWidget(
        buildTestableWidget(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 9),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      final text0 = tester.widget<Text>(find.textContaining('0 / 6').first);
      expect(text0.style?.color, LogbookColors.positiveGreen);

      // Level 3: amber
      final slider = tester.widget<Slider>(
        find.byWidgetPredicate((w) => w is Slider && w.max == 6).first,
      );
      slider.onChanged!(3.0);
      await tester.pumpAndSettle();
      final text3 = tester.widget<Text>(find.textContaining('3 / 6').first);
      expect(text3.style?.color, LogbookColors.amber);

      // Level 4: coral and crisis overlay
      slider.onChanged!(4.0);
      await tester.pumpAndSettle();
      final text4 = tester.widget<Text>(find.textContaining('4 / 6').first);
      expect(text4.style?.color, LogbookColors.coral);
    });

    testWidgets('renders custom scale inside its assigned section with substantive meanings and colors', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Add custom scale to symptoms
      config.layoutItems.add(
        const LogItemConfig(
          id: 'custom_tension',
          section: 'symptoms',
          type: LogItemType.scale,
          customTitle: 'Kopfschmerz',
          min: 0,
          max: 4,
          interpretation: 'custom',
          valueLabels: {0: 'Keine Schmerzen', 4: 'Extrem stark'},
          valueColors: {0: 'positiveGreen', 4: 'coral'},
        ),
      );

      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: 20261109,
          customValues: {'custom_tension': 4},
        ),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 9),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Kopfschmerz'), findsOneWidget);
      expect(find.textContaining('Extrem stark'), findsOneWidget);
      final scoreText = tester.widget<Text>(find.text('4 / 4'));
      expect(scoreText.style?.color, LogbookColors.coral);
    });

    test('cycleDateFor treats early-morning hours before dayStartHour as previous day', () {
      expect(
        cycleDateFor(DateTime(2026, 12, 6, 1, 0), dayStartHour: 4),
        DateTime(2026, 12, 5),
      );
      expect(
        cycleDateFor(DateTime(2026, 12, 6, 3, 59), dayStartHour: 4),
        DateTime(2026, 12, 5),
      );
      expect(
        cycleDateFor(DateTime(2026, 12, 6, 4, 0), dayStartHour: 4),
        DateTime(2026, 12, 6),
      );
      expect(
        cycleDateFor(DateTime(2026, 12, 6, 1, 0), dayStartHour: 0),
        DateTime(2026, 12, 6),
      );
    });
  });
}
