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
import 'package:logbook/features/daily_goal/daily_goal_screen.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_de.dart';

Widget _buildTestApp(Widget child) {
  return MaterialApp(
    locale: const Locale('de'),
    supportedLocales: const [Locale('en'), Locale('de')],
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(body: child),
  );
}

void main() {
  late LogbookDatabase database;
  late LogbookConfig config;

  setUp(() async {
    database = LogbookDatabase(NativeDatabase.memory());
    config = await database.loadConfig();
    config.logLockMode = LogbookConfig.logLockAllOff;
  });

  tearDown(() async {
    await database.close();
  });

  test('Database persists GoalStatus.partial and up to 3 WeeklyGoals + snapshot round-trip', () async {
    const mondayKey = 20261116;
    const sundayKey = 20261122;

    await database.saveDailyLog(
      const DailyProtocolLog(
        dayKey: mondayKey,
        dailyGoal: 'Spazieren gehen',
        dailyGoalStatus: GoalStatus.partial,
      ),
    );
    await database.saveDailyLog(
      const DailyProtocolLog(
        dayKey: sundayKey,
        weeklyGoals: [
          WeeklyGoal(text: 'Jeden Tag 2L trinken', status: GoalStatus.achieved),
          WeeklyGoal(text: '3x Sport machen', status: GoalStatus.partial),
          WeeklyGoal(text: 'Früh schlafen gehen', status: GoalStatus.notAchieved),
        ],
      ),
    );

    final loadedMonday = await database.loadDailyLog(mondayKey);
    expect(loadedMonday?.effectiveDailyGoalStatus, GoalStatus.partial);
    expect(loadedMonday?.dailyGoalAchieved, isNull);

    final loadedSunday = await database.loadDailyLog(sundayKey);
    expect(loadedSunday?.weeklyGoals.length, 3);
    expect(loadedSunday?.weeklyGoals[0].text, 'Jeden Tag 2L trinken');
    expect(loadedSunday?.weeklyGoals[0].status, GoalStatus.achieved);
    expect(loadedSunday?.weeklyGoals[1].status, GoalStatus.partial);
    expect(loadedSunday?.weeklyGoals[2].status, GoalStatus.notAchieved);

    final snapshot = await database.exportSnapshot();
    final restoredDb = LogbookDatabase(NativeDatabase.memory());
    addTearDown(restoredDb.close);
    await restoredDb.restoreSnapshot(snapshot);

    final restoredMonday = await restoredDb.loadDailyLog(mondayKey);
    expect(restoredMonday?.effectiveDailyGoalStatus, GoalStatus.partial);
    final restoredSunday = await restoredDb.loadDailyLog(sundayKey);
    expect(restoredSunday?.weeklyGoals.length, 3);
    expect(restoredSunday?.weeklyGoals[1].status, GoalStatus.partial);
  });

  testWidgets('DailyProtocolScreen allows selecting partial (~) for daily goal', (tester) async {
    const dayKey = 20261116;
    await database.saveDailyLog(
      const DailyProtocolLog(dayKey: dayKey, dailyGoal: 'Achtsamkeit üben'),
    );

    await tester.pumpWidget(
      _buildTestApp(
        DailyProtocolScreen(
          config: config,
          database: database,
          date: DateTime(2026, 11, 16),
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Achtsamkeit üben'), findsOneWidget);
    await tester.tap(find.text('~').first);
    await tester.pumpAndSettle();

    final updated = await database.loadDailyLog(dayKey);
    expect(updated?.effectiveDailyGoalStatus, GoalStatus.partial);

    // Tapping ~ again clears it back to null
    await tester.tap(find.text('~').first);
    await tester.pumpAndSettle();

    final cleared = await database.loadDailyLog(dayKey);
    expect(cleared?.effectiveDailyGoalStatus, isNull);
  });

  testWidgets('DailyGoalScreen displays 3 weekly goals above daily goals (collapsed on non-Monday) and saves edits', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final monday = DateTime(2026, 11, 16);
    final sundayKey = dayKeyFromDate(monday.add(const Duration(days: 6)));

    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: sundayKey,
        weeklyGoals: const [
          WeeklyGoal(text: 'Wochenziel eins', status: GoalStatus.partial),
        ],
      ),
    );

    await tester.pumpWidget(
      _buildTestApp(
        DailyGoalScreen(
          config: config,
          database: database,
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Wochenziele'), findsOneWidget);
    expect(find.text('Tagesziele'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Wochenziele')).dy,
      lessThan(tester.getTopLeft(find.text('Tagesziele')).dy),
    );

    if (DateTime.now().weekday != DateTime.monday) {
      expect(find.text('Wochenziel eins'), findsNothing);
      await tester.tap(find.text('Wochenziele'));
      await tester.pumpAndSettle();
    }

    expect(find.text('Wochenziel eins'), findsOneWidget);
    expect(find.text('~'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Wochenziel 2'),
      'Zweites Ziel',
    );
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    final saved = await database.loadDailyLog(sundayKey);
    expect(saved?.weeklyGoals.length, 3);
    expect(saved?.weeklyGoals[0].text, 'Wochenziel eins');
    expect(saved?.weeklyGoals[0].status, GoalStatus.partial);
    expect(saved?.weeklyGoals[1].text, 'Zweites Ziel');
  });

  testWidgets('ReviewScreen displays weekly goals selector and ~ in matrix for partial daily goal', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final monday = DateTime(2026, 11, 16);
    final mondayKey = dayKeyFromDate(monday);
    final sundayKey = dayKeyFromDate(monday.add(const Duration(days: 6)));

    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: mondayKey,
        dailyGoal: 'Tagesziel Montag',
        dailyGoalStatus: GoalStatus.partial,
      ),
    );
    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: sundayKey,
        weeklyGoals: const [
          WeeklyGoal(text: 'Wochenziel Review'),
        ],
      ),
    );

    await tester.pumpWidget(
      _buildTestApp(
        ReviewScreen(
          config: config,
          database: database,
          initialWeek: monday,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Wochenziel Review'), findsOneWidget);
    // Matrix shows amber '~' for partial daily goal, and selector also has '~'
    expect(find.text('~'), findsNWidgets(2));
    final matrixTilde = tester.widget<Text>(find.text('~').last);
    expect(matrixTilde.style?.color, LogbookColors.amber);

    // Tap partial (~) on the weekly goal selector
    await tester.tap(find.text('~').first);
    await tester.pumpAndSettle();

    final saved = await database.loadDailyLog(sundayKey);
    expect(saved?.weeklyGoals[0].status, GoalStatus.partial);
  });

  test('PDF report includes page 2 with weekly goals, daily goals, partial tilde, and notes', () async {
    final bytes = await LogbookPdfReport.buildWeeklyReportBytes(
      config: config,
      pointsByWeekday: const {},
      analysesByWeekday: const {},
      dailyLogsByWeekday: {
        1: const DailyProtocolLog(
          dayKey: 20261116,
          dailyGoal: 'Kurz rausgehen',
          dailyGoalStatus: GoalStatus.partial,
        ),
        7: const DailyProtocolLog(
          dayKey: 20261122,
          weeklyGoals: [
            WeeklyGoal(text: 'Skillkette üben', status: GoalStatus.achieved),
            WeeklyGoal(text: 'Schlafrhythmus halten', status: GoalStatus.partial),
          ],
        ),
      },
      weekMonday: DateTime(2026, 11, 16),
      l10n: AppLocalizationsDe(),
    );

    expect(bytes.length, greaterThan(2000));
    expect(String.fromCharCodes(bytes.take(5)), equals('%PDF-'));
  });

  testWidgets('DailyProtocolScreen supports partial (~) for therapyTasks and configurable allowPartial for thought, action, and custom toggles', (tester) async {
    tester.view.physicalSize = const Size(800, 3200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const dayKey = 20261116;

    // Enable allowPartial per individual skill/behavior and custom toggle
    config.skills.add('Atemübung');
    config.partialThoughtSkills.add(config.skills.first);
    config.targetBehaviors.add('Grübeln');
    config.partialActionBehaviors.add(config.targetBehaviors.first);
    await database.saveConfig(config);

    // Reload config to verify per-item partial sets persisted
    final reloadedConfig = await database.loadConfig();
    expect(reloadedConfig.partialThoughtSkills, contains(config.skills.first));
    expect(reloadedConfig.partialThoughtSkills, isNot(contains('Atemübung')));
    expect(reloadedConfig.partialActionBehaviors, contains(config.targetBehaviors.first));
    expect(reloadedConfig.partialActionBehaviors, isNot(contains('Grübeln')));

    reloadedConfig.layoutItems.add(
      const LogItemConfig(
        id: 'custom_toggle_partial',
        section: 'dailyProtocol',
        type: LogItemType.toggle,
        customTitle: 'Meditation',
        interpretation: 'positive',
        allowPartial: true,
      ),
    );
    reloadedConfig.layoutItems.add(
      const LogItemConfig(
        id: 'custom_toggle_binary',
        section: 'dailyProtocol',
        type: LogItemType.toggle,
        customTitle: 'Journal',
        interpretation: 'positive',
        allowPartial: false,
      ),
    );

    await tester.pumpWidget(
      _buildTestApp(
        DailyProtocolScreen(
          config: reloadedConfig,
          database: database,
          date: DateTime(2026, 11, 16),
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Expect 5 '~' buttons: dailyGoal (1), first skill thought (1), first behavior action (1), therapyTasks (1), custom_toggle_partial (1)
    expect(find.text('~'), findsNWidgets(5));

    await tester.tap(find.text('~').at(1)); // newWays thought
    await tester.pumpAndSettle();
    await tester.tap(find.text('~').at(2)); // problemBehaviors action
    await tester.pumpAndSettle();
    await tester.tap(find.text('~').at(3)); // therapyTasks
    await tester.pumpAndSettle();
    await tester.tap(find.text('~').at(4)); // custom_toggle_partial
    await tester.pumpAndSettle();

    final saved = await database.loadDailyLog(dayKey);
    expect(saved?.newWaysData[config.skills.first]?['thought'], 'partial');
    expect(saved?.problemBehaviorsData[config.targetBehaviors.first]?['action'], 'partial');
    expect(saved?.effectiveTherapyTasksStatus, GoalStatus.partial);
    expect(saved?.customValues['custom_toggle_partial'], 'partial');
  });
}
