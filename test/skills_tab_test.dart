import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/crisis/emergency_skill_kit.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/features/skills/data/predefined_skills.dart';
import 'package:logbook/features/skills/models/skill_models.dart';
import 'package:logbook/features/skills/skills_screen.dart';
import 'package:logbook/features/skills/widgets/skill_guidance_sheet.dart';
import 'package:logbook/l10n/app_localizations.dart';

void main() {
  late LogbookDatabase database;

  setUp(() {
    database = LogbookDatabase(NativeDatabase.memory());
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
      theme: buildLogbookTheme(),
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

  group('Skills Models & Persistence', () {
    test('LogbookInsets.screen has bottom clearance for floating action button', () {
      expect(LogbookPaddings.padScreenBottom, 88.0);
      expect(LogbookInsets.screen.bottom, 88.0);
    });

    test('SkillLibraryState initial has 3 active skills per category', () {
      final state = SkillLibraryState.initial();
      expect(state.activeSkillIds[SkillCategory.crisis]?.length, 3);
      expect(state.activeSkillIds[SkillCategory.emotion]?.length, 3);
      expect(state.activeSkillIds[SkillCategory.mindfulness]?.length, 3);
      expect(state.skillskette.length, 5);
      expect(state.customSkills, isEmpty);
    });

    test('SkillLibraryState serializes and deserializes cleanly', () {
      final state = SkillLibraryState.initial();
      const custom = DbtSkill(
        id: 'custom_123',
        category: SkillCategory.crisis,
        name: 'Kalt duschen',
        description: 'Eiskaltes Wasser',
        iconData: Icons.water_drop_rounded,
        isCustom: true,
      );
      state.customSkills.add(custom);
      state.activeSkillIds[SkillCategory.crisis]!.add('custom_123');

      final encoded = state.encodeJson();
      final decoded = SkillLibraryState.decodeJson(encoded);

      expect(decoded.customSkills.length, 1);
      expect(decoded.customSkills.first.name, 'Kalt duschen');
      expect(decoded.activeSkillIds[SkillCategory.crisis]!.contains('custom_123'), isTrue);
    });

    test('database saves and restores skillsLibrary in config', () async {
      final config = LogbookConfig();
      config.skillsLibrary.skillskette[0] = 'stop_skill';
      await database.saveConfig(config);

      final loaded = await database.loadConfig();
      expect(loaded.skillsLibrary.skillskette[0], 'stop_skill');
    });

    test('snapshot export and restore preserves skillsLibrary', () async {
      final config = LogbookConfig();
      config.skillsLibrary.skillskette[3] = 'radical_acceptance';
      await database.saveConfig(config);

      final snapshot = await database.exportSnapshot();
      expect(
        ((snapshot['config'] as Map)['skillsLibrary'] as Map)['skillskette'][3],
        'radical_acceptance',
      );

      final newDb = LogbookDatabase(NativeDatabase.memory());
      await newDb.restoreSnapshot(snapshot);
      final loaded = await newDb.loadConfig();
      expect(loaded.skillsLibrary.skillskette[3], 'radical_acceptance');
      await newDb.close();
    });
  });

  group('PredefinedSkills Catalog', () {
    test('has 8 skills for crisis, 5 for stressTolerance, 6 for emotion, 8 for mindfulness', () {
      expect(PredefinedSkills.forCategory(SkillCategory.crisis).length, 8);
      expect(
        PredefinedSkills.forCategory(SkillCategory.stressTolerance).length,
        5,
      );
      expect(PredefinedSkills.forCategory(SkillCategory.emotion).length, 6);
      expect(PredefinedSkills.forCategory(SkillCategory.mindfulness).length, 8);
      expect(PredefinedSkills.physicalActivityItems.length, 8);
    });

    test('sensory stimuli has items across all 5 senses', () {
      final items = PredefinedSkills.sensoryStimuliItems;
      final senses = items.map((i) => i.sense).toSet();
      expect(senses.contains('spüren'), isTrue);
      expect(senses.contains('schmecken'), isTrue);
      expect(senses.contains('riechen'), isTrue);
      expect(senses.contains('hören'), isTrue);
      expect(senses.contains('sehen'), isTrue);

      final spueren = items.where((i) => i.sense == 'spüren');
      expect(spueren.length >= 4, isTrue);
      final schmecken = items.where((i) => i.sense == 'schmecken');
      expect(schmecken.length >= 4, isTrue);
    });
  });

  group('Skills Screen UI & Navigation', () {
    testWidgets('renders Skills tab and displays 3 categories with initial skills', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(database: database, promptSetupIfNeeded: false),
        ),
      );
      await tester.pumpAndSettle();

      // Tap Skills tab (index 2 in bottom bar)
      await tester.tap(find.text('Skills'));
      await tester.pumpAndSettle();

      // Verify category headers
      expect(find.text('Hochspannungs-Skillskette'), findsOneWidget);
      expect(find.text('Antidissoziations-Skillskette'), findsOneWidget);
      expect(find.text('Hochstress (> 70%)'), findsOneWidget);
      expect(find.text('Krisenbewältigung'), findsOneWidget);
      expect(find.text('Gefühlsregulation'), findsOneWidget);
      expect(find.text('Achtsamkeitsübungen'), findsOneWidget);

      // Verify initial 3 crisis skills are visible
      expect(find.text('Starke Sinnesreize'), findsWidgets);
      expect(find.text('Beruhigende Atmung'), findsWidgets);
      expect(find.text('Körperliche Aktivität'), findsWidgets);

      // Verify initial 3 emotion skills are visible
      expect(find.text('Entgegengesetztes Handeln'), findsWidgets);
      expect(find.text('Fakten prüfen'), findsWidgets);
      expect(find.text('Emotionssurfen'), findsWidgets);

      // Verify initial 3 mindfulness skills are visible
      expect(find.text('Wise Mind Meditation'), findsWidgets);
      expect(find.text('Verbundenheit spüren'), findsWidgets);
      expect(find.text('Wahrnehmen'), findsWidgets);
    });

    testWidgets('clicking skill card opens guidance sheet and interactive features work', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(database: database, promptSetupIfNeeded: false),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skills'));
      await tester.pumpAndSettle();

      // Tap 'Beruhigende Atmung'
      await tester.tap(find.text('Beruhigende Atmung').first);
      await tester.pumpAndSettle();

      // Guidance sheet is open
      expect(find.text('Atemrhythmus'), findsOneWidget);

      // Close guidance sheet
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();

      // Tap 'Starke Sinnesreize'
      await tester.tap(find.text('Starke Sinnesreize').first);
      await tester.pumpAndSettle();

      // Verify organ tabs and frostburn warning
      expect(find.text('Spüren'), findsWidgets);
      expect(find.text('Eispack'), findsOneWidget);
      expect(find.textContaining('Frostbrand zu vermeiden'), findsOneWidget);
    });

    testWidgets('plus button adds a template skill to category', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(database: database, promptSetupIfNeeded: false),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skills'));
      await tester.pumpAndSettle();

      // Tap [+] on crisis category (first add button)
      await tester.tap(find.byIcon(Icons.add_circle_rounded).first);
      await tester.pumpAndSettle();

      // Verify templates modal is shown
      expect(find.text('Skill hinzufügen'), findsOneWidget);
      expect(find.text('Kopfrechnen'), findsOneWidget);
      expect(find.text('Wortfindung'), findsOneWidget);
      expect(find.text('Games'), findsOneWidget);
      expect(find.text('Eigenen Skill erstellen'), findsOneWidget);

      // Add Kopfrechnen template by tapping the skill card
      await tester.tap(find.text('Kopfrechnen'));
      await tester.pumpAndSettle();

      // Verify added template is now in the active list
      expect(find.text('Kopfrechnen'), findsOneWidget);
    });

    testWidgets('emergency skill kit displays Skillskette', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () => showEmergencySkillKit(
                  context,
                  showContacts: true,
                ),
                child: const Text('OPEN_KIT'),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('OPEN_KIT'));
      await tester.pumpAndSettle();

      expect(find.text('Skillskette'), findsOneWidget);
      expect(
        find.text('Tippe einen Skill an, um die Anleitung zu öffnen:'),
        findsOneWidget,
      );
      expect(find.text('Starke Sinnesreize'), findsOneWidget);
      expect(find.text('Beruhigende Atmung'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Container &&
              w.decoration is BoxDecoration &&
              (w.decoration as BoxDecoration).borderRadius ==
                  BorderRadius.circular(1) &&
              w.constraints?.maxHeight == 2,
        ),
        findsOneWidget,
      );
    });

    testWidgets('archiving a skill shows snackbar that disappears after 3s',
        (tester) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final config = LogbookConfig();
      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('en'),
          child: SkillsScreen(config: config, database: database),
        ),
      );
      await tester.pumpAndSettle();

      final enabledArchiveButton = find.byWidgetPredicate(
        (w) =>
            w is IconButton &&
            w.icon is Icon &&
            (w.icon as Icon).icon == Icons.archive_outlined &&
            w.onPressed != null,
      );
      expect(enabledArchiveButton, findsWidgets);

      await tester.ensureVisible(enabledArchiveButton.first);
      await tester.tap(enabledArchiveButton.first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(SnackBar), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets(
        'sensory stimuli defaults to favorites, toggles show all, and updates favorites',
        (tester) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      var currentState = SkillLibraryState.initial();
      final sensorySkill = PredefinedSkills.findById('sensory_stimuli')!;

      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('en'),
          child: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showSkillGuidanceSheet(
                context,
                skill: sensorySkill,
                libraryState: currentState,
                onSave: (updated) async {
                  currentState = updated;
                },
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final totalCount = PredefinedSkills.sensoryStimuliItems.length;
      expect(find.text('Show all ($totalCount)'), findsOneWidget);
      final sensoryFavCount = PredefinedSkills.sensoryStimuliItems
          .where((item) => currentState.favoriteSenseItems.contains(item.id))
          .length;
      expect(
        find.byIcon(Icons.star_rounded),
        findsNWidgets(sensoryFavCount),
      );
      expect(find.byIcon(Icons.star_border_rounded), findsNothing);

      await tester.ensureVisible(find.text('Show all ($totalCount)'));
      await tester.tap(find.text('Show all ($totalCount)'));
      await tester.pumpAndSettle();
      expect(find.text('Show favorites only'), findsOneWidget);
      expect(find.byIcon(Icons.star_border_rounded), findsWidgets);

      final beforeFavCount = currentState.favoriteSenseItems.length;
      await tester.ensureVisible(find.byIcon(Icons.star_border_rounded).first);
      await tester.tap(find.byIcon(Icons.star_border_rounded).first);
      await tester.pumpAndSettle();
      expect(currentState.favoriteSenseItems.length, beforeFavCount + 1);

      await tester.ensureVisible(find.byIcon(Icons.star_rounded).first);
      await tester.tap(find.byIcon(Icons.star_rounded).first);
      await tester.pumpAndSettle();
      expect(currentState.favoriteSenseItems.length, beforeFavCount);
    });
  });
}
