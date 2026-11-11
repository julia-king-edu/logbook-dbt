import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/log_item_config.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/l10n/app_localizations.dart';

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

  group('Archiving and Database Persistence', () {
    test('database saves and loads archivedTargetBehaviors and archivedSkills', () async {
      config.targetBehaviors.clear();
      config.targetBehaviors.addAll(['Binge Eating']);
      config.archivedTargetBehaviors.addAll(['Selbstverletzung']);

      config.skills.clear();
      config.skills.addAll(['Atemübung']);
      config.archivedSkills.addAll(['Gedankenstopp']);

      await database.saveConfig(config);

      final loaded = await database.loadConfig();
      expect(loaded.targetBehaviors, ['Binge Eating']);
      expect(loaded.archivedTargetBehaviors, ['Selbstverletzung']);
      expect(loaded.skills, ['Atemübung']);
      expect(loaded.archivedSkills, ['Gedankenstopp']);
    });

    test('snapshot export and restore preserves archived behaviors and skills', () async {
      config.targetBehaviors.clear();
      config.targetBehaviors.addAll(['Rauchen']);
      config.archivedTargetBehaviors.addAll(['Selbstverletzung']);
      config.skills.clear();
      config.skills.addAll(['Progressive Muskelentspannung']);
      config.archivedSkills.addAll(['Gedankenstopp']);

      await database.saveConfig(config);
      final snapshot = await database.exportSnapshot();

      final newDb = LogbookDatabase(NativeDatabase.memory());
      await newDb.restoreSnapshot(snapshot);
      final loaded = await newDb.loadConfig();

      expect(loaded.targetBehaviors, ['Rauchen']);
      expect(loaded.archivedTargetBehaviors, ['Selbstverletzung']);
      expect(loaded.skills, ['Progressive Muskelentspannung']);
      expect(loaded.archivedSkills, ['Gedankenstopp']);
      await newDb.close();
    });

    test('LogItemConfig archived flag roundtrips in json', () {
      const customItem = LogItemConfig(
        id: 'custom_mood',
        section: 'symptoms',
        type: LogItemType.scale,
        customTitle: 'Stimmung',
        archived: true,
      );

      final json = customItem.toJson();
      expect(json['archived'], isTrue);

      final decoded = LogItemConfig.fromJson(json);
      expect(decoded.archived, isTrue);
      expect(decoded.customTitle, 'Stimmung');
    });
  });

  group('Archived items in DailyProtocolScreen', () {
    testWidgets('archived behavior only shows on past day if it has a score', (tester) async {
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.targetBehaviors.clear();
      config.targetBehaviors.add('Aktives Problemverhalten');
      config.archivedTargetBehaviors.add('Archiviertes Problemverhalten Mit Score');
      config.archivedTargetBehaviors.add('Archiviertes Problemverhalten Ohne Score');

      // Save a past day (2020-01-01) with score for the first archived behavior
      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: 20200101,
          problemBehaviorsData: {
            'Archiviertes Problemverhalten Mit Score': {'urge': 3, 'action': false},
          },
        ),
      );

      // Render past day
      await tester.pumpWidget(
        buildTestableWidget(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2020, 1, 1),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Active behavior is shown
      expect(find.text('Aktives Problemverhalten'), findsOneWidget);
      // Archived with score on past day is shown
      expect(find.text('Archiviertes Problemverhalten Mit Score'), findsOneWidget);
      // Archived WITHOUT score on past day is NOT shown
      expect(find.text('Archiviertes Problemverhalten Ohne Score'), findsNothing);

      // Now render today / future day (2099-01-01)
      await tester.pumpWidget(
        buildTestableWidget(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2099, 1, 1),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Aktives Problemverhalten'), findsOneWidget);
      // On future or today, archived items NEVER show up
      expect(find.text('Archiviertes Problemverhalten Mit Score'), findsNothing);
      expect(find.text('Archiviertes Problemverhalten Ohne Score'), findsNothing);
    });
  });

  group('ReviewScreen Weekly Matrix', () {
    testWidgets('matrix includes all active items, leaves unscored days blank, and colors exercise 6 amber', (tester) async {
      tester.view.physicalSize = const Size(1200, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.targetBehaviors.clear();
      config.targetBehaviors.add('Selbstverletzung');

      config.skills.clear();
      config.skills.add('Gedankenstopp');

      // Add a custom item
      config.layoutItems.add(
        const LogItemConfig(
          id: 'custom_energy',
          section: 'dailyProtocol',
          type: LogItemType.scale,
          customTitle: 'Energielevel',
          min: 0,
          max: 5,
        ),
      );

      // Pre-populate Monday (2026-11-09) with exercise = 6 and behavior scores
      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: 20261109,
          distress: 4,
          exercise: 6,
          problemBehaviorsData: {
            'Selbstverletzung': {'urge': 5, 'action': true},
          },
          newWaysData: {
            'Gedankenstopp': {'thought': true, 'tried': 4},
          },
          customValues: {
            'custom_energy': 3,
          },
        ),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: ReviewScreen(
            config: config,
            database: database,
            initialWeek: DateTime(2026, 11, 09),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Check that problem behavior row names match '[Behavior]: Urge' and '[Behavior]: Action taken'
      expect(find.text('Selbstverletzung: Drang'), findsOneWidget);
      expect(find.text('Selbstverletzung: Handlung'), findsOneWidget);

      // Check skill row names match '[Skill]: Thought of' and '[Skill]: Tried'
      expect(find.text('Gedankenstopp: dran gedacht'), findsOneWidget);
      expect(find.text('Gedankenstopp: ausprobiert'), findsOneWidget);

      // Check custom item is present in matrix
      expect(find.text('Energielevel'), findsOneWidget);

      // Check exercise level 6 is displayed and colored amber
      final exerciseSixFinder = find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            widget.data == '6' &&
            widget.style?.color == LogbookColors.amber,
      );
      expect(exerciseSixFinder, findsOneWidget);

      // Check that cells for Tuesday (unlogged day) are blank '' and not '-'
      expect(find.text('-'), findsNothing);

      // Verify that freetext fields are NOT shown in the matrix
      expect(find.text('Angenehme Ereignisse'), findsNothing);
      expect(find.text('Unangenehme Ereignisse'), findsNothing);
      expect(find.text('Selbstwirksamer Moment'), findsNothing);

      // Verify day headers have centered alignment
      final dataTable = tester.widget<DataTable>(find.byType(DataTable));
      final dataColumns = dataTable.columns;
      // The first column is metric (start aligned), remaining 7 are days (center aligned)
      expect(dataColumns.length, 8);
      for (var i = 1; i <= 7; i++) {
        expect(dataColumns[i].headingRowAlignment, MainAxisAlignment.center);
      }
    });

    testWidgets('toggles default to Nein on initialized days when unticked and blank on uninitialized days', (tester) async {
      tester.view.physicalSize = const Size(1200, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.targetBehaviors.clear();
      config.targetBehaviors.add('Selbstverletzung');

      config.skills.clear();
      config.skills.add('Gedankenstopp');

      // Add a custom toggle item
      config.layoutItems.add(
        const LogItemConfig(
          id: 'custom_meds',
          section: 'dailyProtocol',
          type: LogItemType.toggle,
          customTitle: 'Medikamente genommen',
        ),
      );

      // Pre-populate Monday (2026-11-09) with day initialized but toggles unticked/false
      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: 20261109,
          distress: 2,
          therapyTasks: false,
          menstruation: false,
          problemBehaviorsData: {
            'Selbstverletzung': {'urge': 0, 'action': false},
          },
          newWaysData: {
            'Gedankenstopp': {'thought': false, 'tried': 0},
          },
          customValues: {
            'custom_meds': false,
          },
        ),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: ReviewScreen(
            config: config,
            database: database,
            initialWeek: DateTime(2026, 11, 09),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // For Monday (initialized), unticked toggles display 'Nein'
      // Toggles are: Gedankenstopp: dran gedacht, Selbstverletzung: Handlung,
      // Therapieaufgaben erledigt?, Menstruation, Medikamente genommen -> 5 'Nein' values
      expect(find.text('Nein'), findsNWidgets(5));
    });

    testWidgets('Tension pattern card mirrors curve dimensions and displays axis ticks and cutoff', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: ReviewScreen(
            config: config,
            database: database,
            initialWeek: DateTime(2026, 11, 09),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Check Y-axis ticks 10 to 1 are rendered in the pattern card
      for (var i = 1; i <= 10; i++) {
        expect(find.text('$i'), findsWidgets);
      }

      // Check grounding threshold label is rendered in pattern card legend
      expect(find.text('Hochspannungs-Schwelle'), findsOneWidget);
    });

    testWidgets('DailyProtocolScreen uses binary cross and checkmark buttons for toggles', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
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

      // Check that cross and checkmark buttons are present for toggles
      expect(find.byIcon(Icons.close_rounded), findsWidgets);
      expect(find.byIcon(Icons.check_rounded), findsWidgets);
      // And neither Checkbox nor Switch are used
      expect(find.byType(Checkbox), findsNothing);
      expect(find.byType(Switch), findsNothing);
    });
  });
}
