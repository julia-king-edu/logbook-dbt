import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/features/skills/skills_screen.dart';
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
    required Locale? locale,
    required Widget child,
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
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        if (deviceLocale != null && deviceLocale.languageCode == 'de') {
          return const Locale('de');
        }
        return const Locale('en');
      },
      home: Scaffold(body: child),
    );
  }

  group('DailyProtocolScreen single-language display', () {
    testWidgets('renders purely in English when locale is en', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('en'),
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 9), // Monday
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1. Daily reflection'), findsOneWidget);
      expect(find.text('Pleasant events'), findsOneWidget);
      expect(find.text('Unpleasant events'), findsOneWidget);
      expect(find.text('Self-efficacy moment'), findsOneWidget);

      expect(find.text('2. Symptoms'), findsOneWidget);
      expect(find.text('Distress'), findsOneWidget);
      expect(find.text('Self-compassion'), findsOneWidget);
      expect(find.text('Suicidal ideation'), findsOneWidget);
      expect(find.text('Dissociative symptoms'), findsOneWidget);

      expect(find.text('3. New ways'), findsOneWidget);
      expect(find.text('4. Problem behavior'), findsOneWidget);
      expect(find.text('5. Influences'), findsOneWidget);

      // Verify German text is NOT shown
      expect(find.text('Angenehme Ereignisse'), findsNothing);
      expect(find.text('Unangenehme Ereignisse'), findsNothing);
      expect(find.text('Selbstwirksamer Moment'), findsNothing);
      expect(find.text('2. Symptome'), findsNothing);
      expect(find.text('Not / Elend'), findsNothing);
      expect(find.text('Selbstmitgefühl'), findsNothing);
      expect(find.text('Dissoziative Symptome'), findsNothing);
      expect(find.text('Suizidgedanken'), findsNothing);
    });

    testWidgets('renders purely in German when locale is de', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('de'),
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 9),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1. Reflexion'), findsOneWidget);
      expect(find.text('Angenehme Ereignisse'), findsOneWidget);
      expect(find.text('Unangenehme Ereignisse'), findsOneWidget);
      expect(find.text('Selbstwirksamer Moment'), findsOneWidget);

      expect(find.text('2. Symptome'), findsOneWidget);
      expect(find.text('Not / Elend'), findsOneWidget);
      expect(find.text('Selbstmitgefühl'), findsOneWidget);
      expect(find.text('Dissoziative Symptome'), findsOneWidget);
      expect(find.text('Suizidgedanken'), findsOneWidget);

      expect(find.text('3. Neue Wege'), findsOneWidget);
      expect(find.text('4. Problemverhalten'), findsOneWidget);
      expect(find.text('5. Einflussfaktoren'), findsOneWidget);

      // Verify English text is NOT shown
      expect(find.text('Pleasant events'), findsNothing);
      expect(find.text('Unpleasant events'), findsNothing);
      expect(find.text('Self-efficacy moment'), findsNothing);
      expect(find.text('2. Symptoms'), findsNothing);
      expect(find.text('Distress'), findsNothing);
      expect(find.text('Self-compassion'), findsNothing);
      expect(find.text('Dissociative symptoms'), findsNothing);
      expect(find.text('Suicidal ideation'), findsNothing);
    });

    testWidgets('renders Weekly Events in ReviewScreen and not in DailyProtocolScreen', (tester) async {
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Sunday: 2026-11-15 (DateTime.sunday == 7) - DailyProtocolScreen should not contain weekly highlights
      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('de'),
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 15),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Wochen-Highlights (Sonntag)'), findsNothing);
      expect(find.text('Angenehmstes Ereignis der Woche'), findsNothing);

      // ReviewScreen should display Weekly Events
      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('de'),
          child: ReviewScreen(
            config: config,
            database: database,
            initialWeek: DateTime(2026, 11, 15),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Events der Woche'), findsOneWidget);
      expect(find.text('Angenehmstes Ereignis der Woche'), findsOneWidget);
      expect(find.text('Unangenehmstes Ereignis der Woche'), findsOneWidget);
    });
  });

  group('SkillsScreen and EmergencyKit language display', () {
    testWidgets('renders SkillsScreen purely in English when locale is en', (tester) async {
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('en'),
          child: SkillsScreen(
            config: config,
            database: database,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('High-Stress Chain'), findsOneWidget);
    expect(find.text('Anti-Dissociation Chain'), findsOneWidget);
      expect(find.text('High-Stress (> 70%)'), findsOneWidget);
      expect(find.text('Crisis Coping'), findsOneWidget);
      expect(find.text('Emotion Regulation'), findsOneWidget);
      expect(find.text('Mindfulness Exercises'), findsOneWidget);

      expect(find.text('Intense Sensory Stimuli'), findsWidgets);
      expect(find.text('Paced Breathing'), findsWidgets);
      expect(find.text('Opposite Action'), findsWidgets);
      expect(find.text('Wise Mind Meditation'), findsWidgets);

      // Verify German text is NOT shown
      expect(find.text('Skillskette'), findsNothing);
      expect(find.text('Hochstress (> 70%)'), findsNothing);
      expect(find.text('Gefühlsregulation'), findsNothing);
      expect(find.text('Achtsamkeitsübungen'), findsNothing);
      expect(find.text('Starke Sinnesreize'), findsNothing);
      expect(find.text('Beruhigende Atmung'), findsNothing);
      expect(find.text('Entgegengesetztes Handeln'), findsNothing);
    });

    testWidgets('renders SkillsScreen purely in German when locale is de', (tester) async {
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          locale: const Locale('de'),
          child: SkillsScreen(
            config: config,
            database: database,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Hochspannungs-Skillskette'), findsOneWidget);
    expect(find.text('Antidissoziations-Skillskette'), findsOneWidget);
      expect(find.text('Hochstress (> 70%)'), findsOneWidget);
      expect(find.text('Krisenbewältigung'), findsOneWidget);
      expect(find.text('Gefühlsregulation'), findsOneWidget);
      expect(find.text('Achtsamkeitsübungen'), findsOneWidget);

      expect(find.text('Starke Sinnesreize'), findsWidgets);
      expect(find.text('Beruhigende Atmung'), findsWidgets);
      expect(find.text('Entgegengesetztes Handeln'), findsWidgets);
      expect(find.text('Wise Mind Meditation'), findsWidgets);

      // Verify English text is NOT shown
      expect(find.text('Skill Chain'), findsNothing);
      expect(find.text('High-Stress (> 70%)'), findsNothing);
      expect(find.text('Emotion Regulation'), findsNothing);
      expect(find.text('Mindfulness Exercises'), findsNothing);
      expect(find.text('Intense Sensory Stimuli'), findsNothing);
      expect(find.text('Paced Breathing'), findsNothing);
    });
  });
}
