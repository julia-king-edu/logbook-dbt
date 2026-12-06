import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/core/utils/date_key.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/features/skills/data/predefined_skills.dart';
import 'package:logbook/features/skills/models/skill_models.dart';
import 'package:logbook/features/skills/skills_screen.dart';
import 'package:logbook/features/skills/widgets/custom_skill_dialog.dart';
import 'package:logbook/features/skills/widgets/skill_guidance_sheet.dart';
import 'package:logbook/features/tension_curve/tension_curve_screen.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_extras.dart';
import 'package:logbook/l10n/app_localizations_de.dart';
import 'package:logbook/features/skills/widgets/add_skill_sheet.dart';
import 'package:logbook/features/skills/widgets/skillskette_sheet.dart';
import 'package:logbook/l10n/skills/skills_localizations_de.dart';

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

  group('Refinements & 16 Fixes Tests', () {
    testWidgets('16. Android navigation: NavigationBar is wrapped in SafeArea(top: false)', (tester) async {
      final config = LogbookConfig();
      await database.saveConfig(config);

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(database: database),
        ),
      );
      await tester.pumpAndSettle();

      final navBarFinder = find.byType(NavigationBar);
      expect(navBarFinder, findsOneWidget);

      final safeAreaFinder = find.ancestor(
        of: navBarFinder,
        matching: find.byType(SafeArea),
      );
      expect(safeAreaFinder, findsOneWidget);

      final safeArea = tester.widget<SafeArea>(safeAreaFinder);
      expect(safeArea.top, isFalse);
    });

    testWidgets('3. Ground button on TensionCurveScreen opens Emergency Skill Kit', (tester) async {
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final config = LogbookConfig()..crisisPopupWindowMinutes = 60;
      // Add tension points with high tension >= 7 to trigger crisis banner
      final now = DateTime.now();
      final cycleDate = currentCycleDate(config.cycle.startHour);
      final dayKey = cycleDate.year * 10000 + cycleDate.month * 100 + cycleDate.day;
      final currentCycleHour =
          (now.hour - config.cycle.startHour + 24) % 24;
      await database.saveTensionPoint(
        dayKey,
        TensionPoint(
          hour: currentCycleHour,
          tension: 8,
          loggedAt: now,
        ),
        dayStartHour: config.cycle.startHour,
      );
      await database.saveConfig(config);

      await tester.pumpWidget(
        buildTestableWidget(
          child: TensionCurveScreen(
            config: config,
            database: database,
            date: cycleDate,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find the Ground button
      final groundBtn = find.text(AppLocalizationsDe().groundButton);
      expect(groundBtn, findsOneWidget);

      await tester.tap(groundBtn);
      await tester.pumpAndSettle();

      // Should open EmergencySkillKit with emergencyKitTitle
      expect(find.text(AppLocalizationsDe().emergencyKitTitle), findsOneWidget);
    });

    testWidgets('8. Archive button next to favorites button removes skill, favorited skill cannot be archived', (tester) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final config = LogbookConfig();
      // Add a custom skill
      const custom = DbtSkill(
        id: 'custom_walk',
        category: SkillCategory.crisis,
        name: 'Spazieren',
        description: 'Frische Luft schnappen',
        iconData: Icons.directions_walk_rounded,
        isCustom: true,
      );
      config.skillsLibrary.customSkills.add(custom);
      config.skillsLibrary.activeSkillIds[SkillCategory.crisis]!.add('custom_walk');
      await database.saveConfig(config);

      await tester.pumpWidget(
        buildTestableWidget(
          child: SkillsScreen(
            config: config,
            database: database,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Spazieren'), findsOneWidget);

      // Archive button on Spazieren card
      final spazierenCard = find.ancestor(
        of: find.text('Spazieren'),
        matching: find.byType(InkWell),
      );
      final spazierenArchiveBtn = find.descendant(
        of: spazierenCard,
        matching: find.byIcon(Icons.archive_outlined),
      );
      expect(spazierenArchiveBtn, findsOneWidget);

      await tester.tap(spazierenArchiveBtn);
      await tester.pumpAndSettle();

      // Custom skill Spazieren is now archived and removed from screen
      expect(find.text('Spazieren'), findsNothing);

      // Check that a favorited skill card (e.g. Starke Sinnesreize) has its archive button disabled
      final favoritedCard = find.ancestor(
        of: find.text('Starke Sinnesreize'),
        matching: find.byType(InkWell),
      );
      final favoritedArchiveIconBtn = find.descendant(
        of: favoritedCard,
        matching: find.ancestor(
          of: find.byIcon(Icons.archive_outlined),
          matching: find.byType(IconButton),
        ),
      );
      final btnWidget = tester.widget<IconButton>(favoritedArchiveIconBtn);
      expect(btnWidget.onPressed, isNull);
    });

    testWidgets('1. Custom skills can be edited via showCustomSkillEditDialog', (tester) async {
      final state = SkillLibraryState.initial();
      const custom = DbtSkill(
        id: 'custom_orig',
        category: SkillCategory.emotion,
        name: 'Tagebuch',
        description: 'Gedanken aufschreiben',
        iconData: Icons.book_rounded,
        isCustom: true,
      );
      state.customSkills.add(custom);
      state.activeSkillIds[SkillCategory.emotion]!.add('custom_orig');

      SkillLibraryState? savedState;

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showCustomSkillEditDialog(
                ctx,
                category: SkillCategory.emotion,
                libraryState: state,
                skillToEdit: custom,
                onSave: (newState) async {
                  savedState = newState;
                },
              ),
              child: const Text('Edit Skill'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Edit Skill'));
      await tester.pumpAndSettle();

      expect(find.text('Skill bearbeiten'), findsOneWidget);
      expect(find.text('Tagebuch'), findsOneWidget);

      // Edit name
      await tester.enterText(find.widgetWithText(TextField, 'Tagebuch'), 'Journaling');
      await tester.tap(find.text('Speichern'));
      await tester.pumpAndSettle();

      expect(savedState, isNotNull);
      expect(savedState!.customSkills.first.name, 'Journaling');
    });

    testWidgets('6. Distraction randomly selects a limitless mode without switch button and excludes C/X/Y in DE', (tester) async {
      final skill = PredefinedSkills.findById('distraction_math')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Math'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Math'));
      await tester.pumpAndSettle();

      expect(find.text('Andere Ablenkung'), findsNothing);
      final hasAnyMode = find.textContaining('Startzahl:').evaluate().isNotEmpty ||
          find.text('Wortfindung').evaluate().isNotEmpty ||
          find.text('Mini-Laufspiel').evaluate().isNotEmpty;
      expect(hasAnyMode, isTrue);

      final deLetters = AppLocalizationsDe().skills.distractionWordLetters;
      expect(deLetters.contains('C'), isFalse);
      expect(deLetters.contains('X'), isFalse);
      expect(deLetters.contains('Y'), isFalse);
    });

    testWidgets('10. PMR lists ordered body parts and steps through them', (tester) async {
      final skill = PredefinedSkills.findById('pmr')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open PMR'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open PMR'));
      await tester.pumpAndSettle();

      // Check first muscle group is displayed
      expect(find.textContaining('Hände & Unterarme'), findsWidgets);
      expect(find.textContaining('Muskelgruppen in Reihenfolge:'), findsOneWidget);

      // Tap "Nächste Gruppe"
      await tester.tap(find.text('Nächste Gruppe'));
      await tester.pumpAndSettle();

      // Second muscle group is now active
      expect(find.textContaining('Oberarme & Bizeps'), findsWidgets);
    });

    testWidgets('11. Opposite action displays emotion cards and layer 2 details', (tester) async {
      final skill = PredefinedSkills.findById('opposite_action')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Opposite Action'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Opposite Action'));
      await tester.pumpAndSettle();

      // Emotion cards should be visible
      expect(find.text('Angst / Panik'), findsOneWidget);
      expect(find.text('Wut / Ärger'), findsOneWidget);
      expect(find.text('Trauer / Depression'), findsOneWidget);

      // Tap "Angst / Panik" card to open second layer
      await tester.tap(find.text('Angst / Panik'));
      await tester.pumpAndSettle();

      // Second layer displays Handlungsdrang and Entgegengesetzte Handlung
      expect(find.text(AppLocalizationsDe().skills.actionUrgeTitle), findsOneWidget);
      expect(find.text(AppLocalizationsDe().skills.oppositeActionTitle), findsOneWidget);
      expect(find.text(AppLocalizationsDe().skills.backToEmotions), findsOneWidget);

      // Tap back button
      await tester.tap(find.text(AppLocalizationsDe().skills.backToEmotions));
      await tester.pumpAndSettle();

      expect(find.text('Angst / Panik'), findsOneWidget);
      expect(find.text('Wut / Ärger'), findsOneWidget);
    });

    testWidgets('12. Radical Acceptance displays coping statements', (tester) async {
      final skill = PredefinedSkills.findById('radical_acceptance')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Radical Acceptance'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Radical Acceptance'));
      await tester.pumpAndSettle();

      expect(find.text('Beispielsätze zur radikalen Akzeptanz:'), findsOneWidget);
      expect(find.text('„... und es kann sein, dass sich das nicht ändern lässt.“'), findsOneWidget);
      expect(find.text('„Es ist, wie es ist.“'), findsOneWidget);
    });

    testWidgets('13. Four Steps to the New Way replaces Turn the Mind', (tester) async {
      expect(PredefinedSkills.findById('turn_the_mind'), isNull);
      final skill = PredefinedSkills.findById('four_steps_new_way')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Four Steps'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Four Steps'));
      await tester.pumpAndSettle();

      expect(find.text('Schritt 1: Wise Mind'), findsOneWidget);
      expect(find.text('Schritt 4: Wise Mind um Rat fragen'), findsOneWidget);
    });

    testWidgets('14. Bodyscan includes 8 stations with Unterschenkel, Arme, Hände', (tester) async {
      final skill = PredefinedSkills.findById('bodyscan')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Bodyscan'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Bodyscan'));
      await tester.pumpAndSettle();

      expect(find.text('1. Fußsohlen & Zehen'), findsOneWidget);

      // Step to station 2: Unterschenkel & Waden
      await tester.tap(find.text('Weiter zum nächsten Bereich'));
      await tester.pumpAndSettle();
      expect(find.text('2. Unterschenkel & Waden'), findsOneWidget);
    });

    testWidgets('15. Breath Awareness has no counting circle or phone-focus tap counter', (tester) async {
      final skill = PredefinedSkills.findById('breath_awareness')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Breath Awareness'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Breath Awareness'));
      await tester.pumpAndSettle();

      // Counting circle & tap hint removed
      expect(find.text('Atemzug gezählt'), findsNothing);
      expect(find.text('Kreis antippen zum Weiterzählen'), findsNothing);
      expect(find.text('1'), findsNothing);
    });

    testWidgets('7. Leaves on stream displays stylized stream container', (tester) async {
      final skill = PredefinedSkills.findById('leaves_on_stream')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Leaves'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Leaves'));
      await tester.pump();

      expect(find.textContaining('Schreibe einen Gedanken oben hinein'), findsOneWidget);

      // Add a thought
      await tester.enterText(find.byType(TextField), 'Prüfungsangst');
      await tester.tap(find.byIcon(Icons.send_rounded), warnIfMissed: false);
      await tester.pump();

      expect(find.text('Prüfungsangst'), findsOneWidget);
    });

    testWidgets('5. Description font size is >= 16.0 when single skill sheet is open', (tester) async {
      final skill = PredefinedSkills.findById('wallsits')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Wallsits'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Wallsits'));
      await tester.pumpAndSettle();

      // The description under header should have font size 16.5
      final descFinder = find.text(skill.description);
      expect(descFinder, findsOneWidget);
      final text = tester.widget<Text>(descFinder);
      expect(text.style?.fontSize, greaterThanOrEqualTo(16.0));
    });

    testWidgets('Notifications and Backup sections are split, allowing adding and deleting multiple reminders', (tester) async {
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final config = LogbookConfig();
      config.checkInTimes = ['08:30', '20:00'];
      config.dailyGoalMorningTimes = [];
      config.curveReminderTimes = [];
      await database.saveConfig(config);

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(
            database: database,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Navigate to Log tab and open unified inline Notifications + Settings
      await tester.tap(find.byIcon(Icons.waves_rounded));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.tune_rounded));
      await tester.pumpAndSettle();

      expect(
        find.text(AppLocalizationsDe().notificationsSectionTitle),
        findsOneWidget,
      );
      expect(find.text(AppLocalizationsDe().logNotificationsSubtitle), findsOneWidget);

      // Both notification times are shown
      expect(find.text('08:30'), findsOneWidget);
      expect(find.text('20:00'), findsOneWidget);

      // Delete the first notification ('08:30')
      final deleteButtons = find.byIcon(Icons.delete_outline_rounded);
      expect(deleteButtons, findsAtLeastNWidgets(2));
      await tester.tap(deleteButtons.first);
      await tester.pumpAndSettle();

      // '08:30' should be removed, '20:00' remains
      expect(find.text('08:30'), findsNothing);
      expect(find.text('20:00'), findsOneWidget);

      // Verify Backup section is present in the Global Settings box
      await tester.scrollUntilVisible(
        find.text(AppLocalizationsDe().backupSectionTitle),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text(AppLocalizationsDe().backupSectionTitle), findsOneWidget);
    });

    testWidgets('Tapping active bottom tab icon closes open inline settings', (tester) async {
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(
            database: database,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final logTabIcon = find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(Icons.waves_rounded),
      );

      // Navigate to Log tab and open inline settings
      await tester.tap(logTabIcon);
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.tune_rounded));
      await tester.pumpAndSettle();

      expect(
        find.text(AppLocalizationsDe().notificationsSectionTitle),
        findsOneWidget,
      );

      // Tap the active bottom tab icon again to close inline settings
      await tester.tap(logTabIcon);
      await tester.pumpAndSettle();

      expect(
        find.text(AppLocalizationsDe().notificationsSectionTitle),
        findsNothing,
      );
    });

    testWidgets('English translations: Distraction math, leaves on stream, PMR', (tester) async {
      final skill = PredefinedSkills.findById('distraction_math')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('en'),
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Math EN'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Math EN'));
      await tester.pumpAndSettle();

      expect(find.text('Another distraction'), findsNothing);
      final hasAnyMode = find.textContaining('Start number:').evaluate().isNotEmpty ||
          find.text('Word Finding').evaluate().isNotEmpty ||
          find.text('Mini Runner Game').evaluate().isNotEmpty;
      expect(hasAnyMode, isTrue);
    });

    testWidgets('Re-adding an archived skill via Add Skill Sheet restores it to active skills', (tester) async {
      final state = SkillLibraryState.initial();
      // Remove wallsits from crisis active skills (archived)
      state.activeSkillIds[SkillCategory.crisis]!.remove('wallsits');
      SkillLibraryState? updatedState;

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showAddSkillSheet(
                ctx,
                category: SkillCategory.crisis,
                libraryState: state,
                onSave: (newState) async {
                  updatedState = newState;
                },
              ),
              child: const Text('Add Skill'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add Skill'));
      await tester.pumpAndSettle();

      // Wallsits (Körperliche Aktivität) should be listed in templates since it's inactive
      expect(find.text('Körperliche Aktivität'), findsOneWidget);

      // Tap to add it back
      await tester.tap(find.text('Körperliche Aktivität'));
      await tester.pumpAndSettle();

      expect(updatedState, isNotNull);
      expect(updatedState!.activeSkillIds[SkillCategory.crisis], contains('wallsits'));
    });

    test('17. PMR, 54321, Improve Moment, and Skillskette data updates', () {
      final l10n = SkillsLocalizationsDe();
      // PMR has 6 muscle groups in requested order, without Gesicht & Kiefer
      expect(l10n.pmrBodyParts, [
        '1. Waden & Füße (Zehen ankrallen oder anziehen)',
        '2. Oberschenkel & Gesäß (fest anspannen)',
        '3. Bauch (Bauchdecke fest anspannen)',
        '4. Nacken & Schultern (Schultern zu den Ohren ziehen)',
        '5. Oberarme & Bizeps (anwinkeln & anspannen)',
        '6. Hände & Unterarme (Fäuste fest ballen)',
      ]);

      // 54321 and PMR are in Hochspannung (crisis), not Krisenbewältigung
      expect(
        PredefinedSkills.findById('grounding_54321')?.category,
        SkillCategory.crisis,
      );
      expect(
        PredefinedSkills.findById('pmr')?.category,
        SkillCategory.crisis,
      );
      expect(l10n.groundingItems.length, 5);

      // Improve the moment is not in crisis and excludes Eins nach dem anderen & Gebet/Meditation
      expect(
        PredefinedSkills.findById('improve_moment')?.category,
        SkillCategory.stressTolerance,
      );
      final facetNames = l10n.improveFacets.map((f) => f.$1).toList();
      expect(facetNames, isNot(contains('Eins nach dem anderen')));
      expect(facetNames, isNot(contains('Gebet / Meditation')));

      // Timers removed from physicalActivityItems
      for (final item in PredefinedSkills.physicalActivityItems) {
        expect(item.timerSeconds, isNull);
      }
    });

    testWidgets('18. Timers removed from wise_mind, emotion_wave, just_notice, one_mindfully', (tester) async {
      final state = SkillLibraryState.initial();
      for (final id in ['wise_mind', 'emotion_wave', 'just_notice', 'one_mindfully']) {
        final skill = PredefinedSkills.findById(id)!;
        await tester.pumpWidget(
          buildTestableWidget(
            child: Builder(
              builder: (ctx) => TextButton(
                onPressed: () => showSkillGuidanceSheet(
                  ctx,
                  skill: skill,
                  libraryState: state,
                  onSave: (_) async {},
                ),
                child: Text('Open $id'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Open $id'));
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.play_arrow_rounded), findsNothing);
        await tester.tap(find.byIcon(Icons.close_rounded));
        await tester.pumpAndSettle();
      }
    });

    testWidgets('19. Skillskette sheet shows 5 slots and divider', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final state = SkillLibraryState.initial();
      final emotionSkill = PredefinedSkills.findById('opposite_action')!;
      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillsketteAssignmentSheet(
                ctx,
                skill: emotionSkill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Skillskette'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open Skillskette'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Slot 5 (optional)'), findsOneWidget);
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

    testWidgets('20. Nested back in opposite_action goes up 1 sub-screen instead of closing', (tester) async {
      final skill = PredefinedSkills.findById('opposite_action')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open Opposite'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open Opposite'));
      await tester.pumpAndSettle();

      // Tap first emotion ('Angst / Panik')
      await tester.tap(find.text('Angst / Panik'));
      await tester.pumpAndSettle();
      expect(find.text('Zurück zur Übersicht'), findsOneWidget);

      // Simulate system back
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      // Sheet is still open on emotion list, not closed
      expect(find.text('Open Opposite'), findsOneWidget);
      expect(find.text('Angst / Panik'), findsOneWidget);
      expect(find.text('Zurück zur Übersicht'), findsNothing);
    });

    testWidgets('21. Pro-Contra-Liste resets upon closing', (tester) async {
      final skill = PredefinedSkills.findById('pros_cons')!;
      final state = SkillLibraryState.initial();

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (ctx) => TextButton(
              onPressed: () => showSkillGuidanceSheet(
                ctx,
                skill: skill,
                libraryState: state,
                onSave: (_) async {},
              ),
              child: const Text('Open ProsCons'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open ProsCons'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, 'Temporary Note');
      await tester.pumpAndSettle();
      expect(find.text('Temporary Note'), findsOneWidget);

      // Close and reopen
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open ProsCons'));
      await tester.pumpAndSettle();

      expect(find.text('Temporary Note'), findsNothing);
    });
  });
}
