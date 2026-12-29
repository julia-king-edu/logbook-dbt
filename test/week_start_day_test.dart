import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/crisis_analysis.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/dissociation_entry.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/core/utils/date_key.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_de.dart';

void main() {
  late LogbookDatabase database;

  setUp(() {
    database = LogbookDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  Widget buildApp(Widget home, {Locale locale = const Locale('en')}) =>
      MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: home,
      );

  test('week helper functions compute boundaries and shift offsets', () {
    expect(weekEndWeekdayFor(DateTime.monday), DateTime.sunday);
    expect(weekEndWeekdayFor(DateTime.friday), DateTime.thursday);
    expect(weekEndWeekdayFor(DateTime.sunday), DateTime.saturday);

    // Sat 2026-12-26 with Friday week start -> Fri 2026-12-25
    expect(
      weekStartFor(DateTime(2026, 12, 26), weekStartDay: DateTime.friday),
      DateTime(2026, 12, 25),
    );
    // Thu 2026-12-24 with Friday week start -> Fri 2026-12-18
    expect(
      weekStartFor(DateTime(2026, 12, 24), weekStartDay: DateTime.friday),
      DateTime(2026, 12, 18),
    );

    expect(
      weekShiftOffsets(DateTime.monday, DateTime.friday),
      (backwardDays: -3, forwardDays: 4),
    );
    expect(
      weekShiftOffsets(DateTime.friday, DateTime.monday),
      (backwardDays: -4, forwardDays: 3),
    );
    expect(
      weekShiftOffsets(DateTime.monday, DateTime.sunday),
      (backwardDays: -1, forwardDays: 6),
    );
  });

  test('weekStartDay persists in config and round-trips via snapshot', () async {
    final config = LogbookConfig()..weekStartDay = DateTime.friday;
    await database.saveConfig(config);

    // Save weekly goals on Thursday 2026-12-24 (last day of Fri Dec 18 – Thu Dec 24)
    final thuKey = dayKeyFromDate(DateTime(2026, 12, 24));
    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: thuKey,
        weeklyGoals: const [
          WeeklyGoal(text: 'Friday therapy prep', status: GoalStatus.achieved),
        ],
      ),
      weekStartDay: DateTime.friday,
    );

    final snapshot = await database.exportSnapshot();
    final copy = LogbookDatabase(NativeDatabase.memory());
    addTearDown(copy.close);
    await copy.restoreSnapshot(snapshot);

    final loadedConfig = await copy.loadConfig();
    expect(loadedConfig.weekStartDay, DateTime.friday);

    final loadedThu = await copy.loadDailyLog(
      thuKey,
      weekStartDay: DateTime.friday,
    );
    expect(loadedThu?.weeklyGoals.single.text, 'Friday therapy prep');
  });

  test('migrateWeekStartDay shifts goals and re-homes highlights (Strategy 1)',
      () async {
    // Old Week 1: Mon 2026-12-21 .. Sun 2026-12-27
    // Unpleasant highlight = Wed 2026-12-23 (lands in new Fri Dec 18 – Thu Dec 24)
    // Pleasant highlight   = Sat 2026-12-26 (lands in new Fri Dec 25 – Thu Dec 31)
    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: 20261227,
        weeklyGoals: const [WeeklyGoal(text: 'Week 1 goal')],
        customValues: const {
          '_weekly_day_difficult_events': 20261223,
          '_weekly_day_pleasant_events': 20261226,
        },
      ),
      weekStartDay: DateTime.monday,
    );

    // Old Week 2: Mon 2026-12-28 .. Sun 2027-01-03
    // Pleasant highlight = Mon 2026-12-28 (also lands in Fri Dec 25 – Thu Dec 31 -> collision!)
    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: 20270103,
        weeklyGoals: const [WeeklyGoal(text: 'Week 2 goal')],
        customValues: const {
          '_weekly_day_pleasant_events': 20261228,
        },
      ),
      weekStartDay: DateTime.monday,
    );

    // Migrate Mon -> Fri with Backward (-3):
    //   Old Mon 21 -> Fri Dec 18 (20261218)
    //   Old Mon 28 -> Fri Dec 25 (20261225)
    await database.migrateWeekStartDay(
      oldWeekStartDay: DateTime.monday,
      newWeekStartDay: DateTime.friday,
      shiftDays: -3,
    );

    final rows = await database.select(database.weeklyReviews).get();
    final byStart = {for (final r in rows) r.weekMondayKey: r};

    expect(byStart.keys, containsAll([20261218, 20261225]));

    final w1Goals = jsonDecode(byStart[20261218]!.weeklyGoalsJson) as List;
    final w2Goals = jsonDecode(byStart[20261225]!.weeklyGoalsJson) as List;
    expect(w1Goals.single['text'], 'Week 1 goal');
    expect(w2Goals.single['text'], 'Week 2 goal');

    final w1H = jsonDecode(byStart[20261218]!.highlightsJson) as Map;
    final w2H = jsonDecode(byStart[20261225]!.highlightsJson) as Map;
    // Wed Dec 23 re-homed into Fri Dec 18 – Thu Dec 24
    expect(w1H['_weekly_day_difficult_events'], 20261223);
    // Collision on pleasant highlight in Fri Dec 25 – Thu Dec 31:
    // Week 2 shifted directly into 20261225 (primary), so Mon Dec 28 wins!
    expect(w2H['_weekly_day_pleasant_events'], 20261228);
  });

  test('migrateWeekStartDay re-homes non-colliding highlight to neighbor week',
      () async {
    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: 20261227,
        weeklyGoals: const [WeeklyGoal(text: 'Week 1 goal')],
        customValues: const {
          '_weekly_day_pleasant_events': 20261226,
        },
      ),
      weekStartDay: DateTime.monday,
    );

    await database.migrateWeekStartDay(
      oldWeekStartDay: DateTime.monday,
      newWeekStartDay: DateTime.friday,
      shiftDays: -3,
    );

    final rows = await database.select(database.weeklyReviews).get();
    final byStart = {for (final r in rows) r.weekMondayKey: r};

    expect(byStart.keys, containsAll([20261218, 20261225]));
    final w1Goals = jsonDecode(byStart[20261218]!.weeklyGoalsJson) as List;
    expect(w1Goals.single['text'], 'Week 1 goal');
    final w2H = jsonDecode(byStart[20261225]!.highlightsJson) as Map;
    expect(w2H['_weekly_day_pleasant_events'], 20261226);
  });

  testWidgets(
      'DailyProtocolScreen shows weekly highlight pickers on Thursday when week starts Friday',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final config = LogbookConfig()..weekStartDay = DateTime.friday;
    await database.saveConfig(config);
    // Log an event on Friday 2026-12-18
    await database.saveDailyLog(
      const DailyProtocolLog(
        dayKey: 20261218,
        pleasantEvents: 'Friday coffee walk',
      ),
      weekStartDay: DateTime.friday,
    );

    // Thursday 2026-12-24 IS the last day of the Fri-Thu week
    await tester.pumpWidget(
      buildApp(
        Scaffold(
          body: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 12, 24),
            onDateChanged: (_) {},
          ),
        ),
        locale: const Locale('en'),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Most pleasant event of the week'), findsOneWidget);

    // Sunday 2026-12-20 is NOT the last day of the Fri-Thu week
    await tester.pumpWidget(
      buildApp(
        Scaffold(
          body: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 12, 20),
            onDateChanged: (_) {},
          ),
        ),
        locale: const Locale('en'),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Most pleasant event of the week'), findsNothing);
  });

  test('PDF report builds cleanly with Friday–Thursday custom week', () async {
    final config = LogbookConfig()
      ..languageCode = 'de'
      ..weekStartDay = DateTime.friday;
    final weekStart = DateTime(2026, 12, 18); // Friday
    final bytes = await LogbookPdfReport.buildWeeklyReportBytes(
      config: config,
      weekMonday: weekStart,
      l10n: AppLocalizationsDe(),
      pointsByWeekday: {
        1: [
          TensionPoint(
            hour: 10,
            tension: 8,
            loggedAt: DateTime(2026, 12, 18, 14),
          ),
        ],
      },
      analysesByWeekday: {
        1: [
          CrisisAnalysis(
            crisisKey: '20261218-10',
            dayKey: 20261218,
            hour: 10,
            tension: 8,
            situation: 'Freitag Stress',
          ),
        ],
      },
      dailyLogsByWeekday: {
        7: const DailyProtocolLog(
          dayKey: 20261224,
          weeklyGoals: [
            WeeklyGoal(text: 'Donnerstag Abschlussziel', status: GoalStatus.achieved),
          ],
        ),
      },
      dissociationEntries: [
        DissociationEntry(
          dayKey: 20261218,
          hour: 10,
          occurredAt: DateTime(2026, 12, 18, 14, 30),
          active: true,
          intensity: 7,
          symptoms: 'Tunnelblick',
        ),
      ],
    );
    expect(bytes.length, greaterThan(1000));
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });

  testWidgets(
      'Global settings skips shift dialog when empty and shows offsets when weekly data exists',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final config = LogbookConfig()
      ..setupCompleted = true
      ..userNamePrompted = true;
    await database.saveConfig(config);

    await tester.pumpWidget(
      buildApp(LogbookHome(database: database), locale: const Locale('en')),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final settingsToggle = find.descendant(
      of: find.byType(IconButton),
      matching: find.byIcon(Icons.tune_rounded),
    );
    await tester.tap(settingsToggle.first);
    await tester.pumpAndSettle();

    final editBtn = find.byKey(const ValueKey('edit_week_start_button'));
    await tester.ensureVisible(editBtn);
    await tester.pumpAndSettle();

    // 1. No weekly_reviews yet -> changes immediately with no shift popup
    await tester.tap(editBtn);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('week_start_option_5')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('week_start_shift_dialog')), findsNothing);
    var saved = await tester.runAsync(() => database.loadConfig());
    expect(saved!.weekStartDay, DateTime.friday);

    // 2. Add a weekly review row -> changing Fri -> Mon shows (-4 days / +3 days)
    await tester.runAsync(
      () => database.saveDailyLog(
        const DailyProtocolLog(
          dayKey: 20261224,
          weeklyGoals: [WeeklyGoal(text: 'Keep me')],
        ),
        weekStartDay: DateTime.friday,
      ),
    );

    await tester.tap(editBtn);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('week_start_option_1')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('week_start_shift_dialog')), findsOneWidget);
    expect(find.text('Backwards (-4 days)'), findsOneWidget);
    expect(find.text('Forwards (+3 days)'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('week_start_shift_forward')));
    await tester.pumpAndSettle();

    saved = await tester.runAsync(() => database.loadConfig());
    expect(saved!.weekStartDay, DateTime.monday);
  });
}
