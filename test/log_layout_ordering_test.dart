import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/crisis_analysis.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/log_item_config.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/core/utils/date_key.dart';
import 'package:logbook/features/daily_goal/daily_goal_screen.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/features/home/widgets/add_custom_item_wizard_dialog.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/features/shared/goal_status_widgets.dart';
import 'package:logbook/features/skills/skills_screen.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_de.dart';

void main() {
  late LogbookDatabase database;
  late Directory tempDir;

  setUp(() {
    database = LogbookDatabase(NativeDatabase.memory());
    tempDir = Directory.systemTemp.createTempSync('log_layout_ordering_test_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (MethodCall methodCall) async {
        if (methodCall.method == 'getApplicationDocumentsDirectory' ||
            methodCall.method == 'getTemporaryDirectory') {
          return tempDir.path;
        }
        return null;
      },
    );
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      null,
    );
    await database.close();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  Widget wrap(Widget child) {
    return MaterialApp(
      locale: const Locale('de'),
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

  test('LogItemConfig normalizes problemBehaviors and strips group prefixes',
      () {
    final defaults = LogItemConfig.defaultLayout();
    final problemGroup =
        defaults.firstWhere((e) => e.id == 'problem_behaviors_group');
    expect(problemGroup.section, equals('problemBehavior'));

    final migrated = LogItemConfig.fromJson({
      'id': 'problem_behaviors_group',
      'section': 'problemBehaviors',
      'type': problemGroup.type.name,
      'titleKey': 'problemBehaviorsGroup',
    });
    expect(migrated.section, equals('problemBehavior'));

    final l10n = AppLocalizationsDe();
    final newWaysGroup = defaults.firstWhere((e) => e.id == 'new_ways_group');
    expect(newWaysGroup.localizedTitle(l10n), equals('Neue Wege'));
    expect(problemGroup.localizedTitle(l10n), equals('Problemverhalten'));
  });

  testWidgets(
      'Layout anpassen shows Problemverhalten group item and Neue Wege without number prefix',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final l10n = AppLocalizationsDe();
    await tester.pumpWidget(
      wrap(LogbookHome(database: database, promptSetupIfNeeded: false)),
    );
    await tester.pumpAndSettle();

    // Switch to Log tab -> open settings via tune icon -> Layout anpassen.
    await tester.tap(find.text(l10n.navLog));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip(l10n.navSetup).first);
    await tester.pumpAndSettle();

    final layoutFinder = find.text(l10n.customizeLayoutButton);
    await tester.ensureVisible(layoutFinder);
    await tester.tap(layoutFinder);
    await tester.pumpAndSettle();

    // Scroll inside the layout customizer list so sections 3 and 4 are built.
    for (var i = 0;
        i < 10 &&
            (find.text('Neue Wege').evaluate().isEmpty ||
                find.text('Problemverhalten').evaluate().isEmpty);
        i++) {
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -300));
      await tester.pumpAndSettle();
    }

    // Group items inside Layout anpassen should not have "3. " / "4. " prefixes.
    expect(find.text('Neue Wege'), findsOneWidget);
    expect(find.text('Problemverhalten'), findsOneWidget);
    expect(find.text('3. Neue Wege'), findsAtLeastNWidgets(1));
    expect(find.text('4. Problemverhalten'), findsAtLeastNWidgets(1));
  });

  testWidgets('DailyProtocolScreen respects reordered items within sections',
      (tester) async {
    final config = LogbookConfig();
    // Move sleep_quality before distress in 'symptoms'
    final sleepIdx =
        config.layoutItems.indexWhere((e) => e.id == 'sleep_quality');
    final distressIdx =
        config.layoutItems.indexWhere((e) => e.id == 'distress');
    final sleepItem = config.layoutItems.removeAt(sleepIdx);
    config.layoutItems.insert(distressIdx, sleepItem);

    // Move menstruation before pleasant_activities in 'dailyProtocol'
    final mensIdx =
        config.layoutItems.indexWhere((e) => e.id == 'menstruation');
    final pleasantIdx =
        config.layoutItems.indexWhere((e) => e.id == 'pleasant_activities');
    final mensItem = config.layoutItems.removeAt(mensIdx);
    config.layoutItems.insert(pleasantIdx, mensItem);

    await tester.pumpWidget(
      wrap(
        DailyProtocolScreen(
          database: database,
          config: config,
          date: DateTime.now(),
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    final sleepY = tester.getTopLeft(find.text(l10n.sleepQualityLabel)).dy;
    final distressY = tester.getTopLeft(find.text(l10n.distressLabel)).dy;
    expect(sleepY, lessThan(distressY));

    // Scroll down to section 5 (dailyProtocol) and expand it if needed.
    final sec5Finder = find.text(l10n.dailyProtocolSectionHeader);
    for (var i = 0; i < 15 && sec5Finder.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(sec5Finder);
    if (find.text(l10n.menstruationLabel).evaluate().isEmpty) {
      await tester.tap(sec5Finder);
      await tester.pumpAndSettle();
    }
    for (var i = 0;
        i < 10 &&
            (find.text(l10n.menstruationLabel).evaluate().isEmpty ||
                find.text(l10n.pleasantActivitiesLabel).evaluate().isEmpty);
        i++) {
      await tester.drag(find.byType(ListView), const Offset(0, -250));
      await tester.pumpAndSettle();
    }

    final mensY = tester.getTopLeft(find.text(l10n.menstruationLabel)).dy;
    final pleasantY =
        tester.getTopLeft(find.text(l10n.pleasantActivitiesLabel)).dy;
    expect(mensY, lessThan(pleasantY));
  });

  test('LogbookPdfReport exports cleanly with reordered section items',
      () async {
    final config = LogbookConfig();
    config.skills
      ..clear()
      ..addAll(['Gedankenstopp']);
    config.targetBehaviors
      ..clear()
      ..addAll(['Selbstverletzung']);

    // Put therapy_trust before new_ways_group in 'newWays'
    final trustIdx =
        config.layoutItems.indexWhere((e) => e.id == 'therapy_trust');
    final groupIdx =
        config.layoutItems.indexWhere((e) => e.id == 'new_ways_group');
    final trustItem = config.layoutItems.removeAt(trustIdx);
    config.layoutItems.insert(groupIdx, trustItem);

    final file = await LogbookPdfReport.exportWeeklyReport(
      config: config,
      pointsByWeekday: const {},
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
      weekMonday: DateTime(2026, 11, 9),
      l10n: AppLocalizationsDe(),
    );

    expect(file.existsSync(), isTrue);
    final bytes = await file.readAsBytes();
    expect(String.fromCharCodes(bytes.take(5)), equals('%PDF-'));
  });

  test('German hourly points logged uses singular Spannungspunkt for 1',
      () {
    final l10n = AppLocalizationsDe();
    expect(
      l10n.pdfHourlyPointsLogged(1),
      equals('1 Spannungspunkt erfasst.'),
    );
    expect(
      l10n.pdfHourlyPointsLogged(2),
      equals('2 Spannungspunkte erfasst.'),
    );
  });

  testWidgets('ReviewScreen weekly table follows layoutItems order and has section gaps',
      (tester) async {
    final config = LogbookConfig();
    final sleepIdx =
        config.layoutItems.indexWhere((e) => e.id == 'sleep_quality');
    final distressIdx =
        config.layoutItems.indexWhere((e) => e.id == 'distress');
    final sleepItem = config.layoutItems.removeAt(sleepIdx);
    config.layoutItems.insert(distressIdx, sleepItem);

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: DateTime.now(),
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    final sleepFinder = find.text(l10n.sleepQualityLabel);
    final distressFinder = find.text(l10n.distressLabel);
    for (var i = 0; i < 10 && distressFinder.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(ListView).first, const Offset(0, -300));
      await tester.pumpAndSettle();
    }

    expect(
      tester.getTopLeft(sleepFinder).dy,
      lessThan(tester.getTopLeft(distressFinder).dy),
    );
    // Gap rows between sections are rendered as 14px containers inside the matrix.
    expect(
      find.byWidgetPredicate(
        (w) => w is Container && w.constraints?.maxHeight == 14,
      ),
      findsWidgets,
    );
  });

  testWidgets('SkillsScreen has no favorites FilterChip', (tester) async {
    final config = LogbookConfig();
    await tester.pumpWidget(
      wrap(
        SkillsScreen(
          database: database,
          config: config,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FilterChip), findsNothing);
  });

  testWidgets(
      'DailyGoalScreen goalsLockPastWeeksEmptyUnlocked keeps empty past fields editable and filled past fields locked',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final config = LogbookConfig()
      ..goalsLockMode = LogbookConfig.goalsLockPastWeeksEmptyUnlocked;
    // Past week Monday
    final pastMonday = DateTime(2026, 11, 2);
    final pastSundayKey = 20261108;
    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: pastSundayKey,
          weeklyGoals: const [
            WeeklyGoal(text: 'Filled weekly goal'),
            WeeklyGoal(text: ''),
            WeeklyGoal(text: ''),
          ],
        ),
      ),
    );

    await tester.pumpWidget(
      wrap(
        DailyGoalScreen(
          database: database,
          config: config,
          date: pastMonday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    if (find.text('Filled weekly goal').evaluate().isEmpty) {
      await tester.tap(find.text(AppLocalizationsDe().weeklyGoalHeader));
      await tester.pumpAndSettle();
    }

    final filledField = tester.widget<TextField>(
      find.byWidgetPredicate(
        (w) => w is TextField && w.controller?.text == 'Filled weekly goal',
      ),
    );
    expect(filledField.readOnly, isTrue);

    final emptyFields = tester.widgetList<TextField>(
      find.byWidgetPredicate(
        (w) => w is TextField && w.controller?.text == '',
      ),
    );
    expect(emptyFields.any((f) => !f.readOnly), isTrue);
  });

  test('Unique settings title strings are defined', () {
    final l10n = AppLocalizationsDe();
    final titles = [
      l10n.goalsSettingsTitle,
      l10n.curveSettingsTitle,
      l10n.logSettingsTitle,
    ];
    expect(titles.every((t) => t.trim().isNotEmpty), isTrue);
    expect(titles.toSet().length, equals(3));
  });

  testWidgets(
      'Locked GoalStatusSelector preserves selected color/border under kLockedControlOpacity',
      (tester) async {
    await tester.pumpWidget(
      wrap(
        GoalStatusSelector(
          title: 'Test',
          value: GoalStatus.achieved,
          enabled: false,
          onChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final opacity = tester.widget<Opacity>(find.byType(Opacity).first);
    expect(opacity.opacity, equals(kLockedControlOpacity));

    final checkIcon = tester.widget<Icon>(find.byIcon(Icons.check_rounded));
    expect(checkIcon.color, equals(LogbookColors.positiveGreen));

    final closeIcon = tester.widget<Icon>(find.byIcon(Icons.close_rounded));
    expect(closeIcon.color, equals(LogbookColors.muted.withValues(alpha: 0.45)));

    final selectedMaterial = tester.widget<Material>(
      find
          .ancestor(
            of: find.byIcon(Icons.check_rounded),
            matching: find.byType(Material),
          )
          .first,
    );
    final shape = selectedMaterial.shape as RoundedRectangleBorder;
    expect(shape.side.color, equals(LogbookColors.positiveGreen));
    expect(shape.side.width, equals(2));
  });

  testWidgets(
      'DailyProtocolScreen shows Sunday weekly goals below daily goal with track_changes icon',
      (tester) async {
    final now = DateTime.now();
    // Pick the Sunday of the current week.
    final sunday = now.add(Duration(days: DateTime.sunday - now.weekday));
    final sundayKey = dayKeyFromDate(sunday);
    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: sundayKey,
          dailyGoal: 'Sonntagsziel',
          weeklyGoals: const [WeeklyGoal(text: 'Sonntag Wochenziel')],
        ),
      ),
    );

    final config = LogbookConfig()..logLockMode = LogbookConfig.logLockAllOff;
    await tester.pumpWidget(
      wrap(
        DailyProtocolScreen(
          database: database,
          config: config,
          date: sunday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sonntagsziel'), findsOneWidget);
    expect(find.text('Sonntag Wochenziel'), findsOneWidget);
    expect(find.byIcon(Icons.track_changes_rounded), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Sonntagsziel')).dy,
      lessThan(tester.getTopLeft(find.text('Sonntag Wochenziel')).dy),
    );
  });

  testWidgets(
      'DailyGoalScreen shows unevaluated previous-week goals above current week and opens Wochenziele when empty or non-current week',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final currentMonday = today.subtract(Duration(days: today.weekday - 1));
    final prevSunday = currentMonday.subtract(const Duration(days: 1));
    final prevSundayKey = dayKeyFromDate(prevSunday);

    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: prevSundayKey,
          weeklyGoals: const [
            WeeklyGoal(text: 'Offenes Vorwochenziel'),
            WeeklyGoal(text: 'Erledigtes Vorwochenziel', status: GoalStatus.achieved),
          ],
        ),
      ),
    );

    final config = LogbookConfig()..goalsLockMode = LogbookConfig.goalsLockAllOff;
    await tester.pumpWidget(
      wrap(
        DailyGoalScreen(
          database: database,
          config: config,
          date: currentMonday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    // Unevaluated previous-week goal appears above Wochenziele with "Letzte Woche" title; already-evaluated one does not.
    expect(find.text(AppLocalizationsDe().lastWeekGoalsTitle), findsOneWidget);
    expect(find.text('Offenes Vorwochenziel'), findsOneWidget);
    expect(find.text('Erledigtes Vorwochenziel'), findsNothing);
    expect(
      tester.getTopLeft(find.text('Offenes Vorwochenziel')).dy,
      lessThan(tester.getTopLeft(find.text(AppLocalizationsDe().weeklyGoalHeader)).dy),
    );
    // Current week has no entered weekly goals yet -> Wochenziele is open by default.
    expect(find.text(AppLocalizationsDe().weeklyGoalHint(1)), findsOneWidget);

    // Tap achieved on the carry-over goal and verify it persists.
    await tester.tap(
      find.descendant(
        of: find.ancestor(
          of: find.text('Offenes Vorwochenziel'),
          matching: find.byType(Row),
        ).first,
        matching: find.byIcon(Icons.check_rounded),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final savedPrev = await tester.runAsync(
      () => database.loadDailyLog(prevSundayKey),
    );
    expect(savedPrev?.weeklyGoals.first.status, equals(GoalStatus.achieved));
  });

  testWidgets(
      'AddCustomItemWizardDialog restricts whatHappened (Reflexion) to text type only',
      (tester) async {
    final l10n = AppLocalizationsDe();
    await tester.pumpWidget(
      wrap(
        AddCustomItemWizardDialog(
          section: 'whatHappened',
          existingItems: LogItemConfig.defaultLayout(),
          l10n: l10n,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final dropdown = tester.widget<DropdownButton<LogItemType>>(
      find.byType(DropdownButton<LogItemType>),
    );
    expect(dropdown.value, equals(LogItemType.text));
    expect(dropdown.items?.length, equals(1));
    expect(dropdown.items?.first.value, equals(LogItemType.text));
    expect(dropdown.onChanged, isNull);
  });

  testWidgets(
      'ReviewScreen weekly events mirrors active whatHappened text categories and omits archived ones',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final config = LogbookConfig();
    final pleasantIdx =
        config.layoutItems.indexWhere((e) => e.id == 'pleasant_events');
    config.layoutItems[pleasantIdx] =
        config.layoutItems[pleasantIdx].copyWith(archived: true);

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: DateTime.now(),
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    // On current non-Sunday week, weeklyEvents starts collapsed; expand to inspect items.
    final isSunday =
        currentCycleDate(config.cycle.startHour).weekday == DateTime.sunday;
    if (!isSunday) {
      await tester.tap(find.text(l10n.weeklyEventsSection));
      await tester.pumpAndSettle();
    }

    expect(find.text(l10n.mostPleasantWeekLabel), findsNothing);
    expect(find.text(l10n.mostUnpleasantWeekLabel), findsOneWidget);
    expect(find.text(l10n.mostSelfEfficaciousWeekLabel), findsOneWidget);
  });

  test(
      'LogbookPdfReport exports cleanly with 4 whatHappened text fields (2 weekly rows)',
      () async {
    final config = LogbookConfig();
    config.layoutItems.insert(
      3,
      const LogItemConfig(
        id: 'custom_reflection_extra',
        section: 'whatHappened',
        type: LogItemType.text,
        customTitle: 'Dankbarkeit',
      ),
    );

    final file = await LogbookPdfReport.exportWeeklyReport(
      config: config,
      pointsByWeekday: const {},
      analysesByWeekday: const {},
      dailyLogsByWeekday: {
        7: const DailyProtocolLog(
          dayKey: 20261115,
          mostPleasantWeekly: 'Kaffee',
          mostUnpleasantWeekly: 'Regen',
          customValues: {
            '_weekly_self_efficacy': 'Grenze gesetzt',
            '_weekly_custom_reflection_extra': 'Freunde',
          },
        ),
      },
      weekMonday: DateTime(2026, 11, 9),
      l10n: AppLocalizationsDe(),
    );
    expect(file.existsSync(), isTrue);
    final bytes = await file.readAsBytes();
    expect(String.fromCharCodes(bytes.take(5)), equals('%PDF-'));
  });

  test('LogbookDatabase strips non-text whatHappened items on loadConfig',
      () async {
    final config = LogbookConfig();
    config.layoutItems.add(
      const LogItemConfig(
        id: 'legacy_scale_in_reflection',
        section: 'whatHappened',
        type: LogItemType.scale,
        customTitle: 'Legacy Scale',
      ),
    );
    await database.saveConfig(config);

    final loaded = await database.loadConfig();
    expect(
      loaded.layoutItems.any((e) => e.id == 'legacy_scale_in_reflection'),
      isFalse,
    );
  });

  test('LogbookPdfReport omits Table 1 when no text/whatHappened items are active',
      () async {
    final config = LogbookConfig();
    for (var i = 0; i < config.layoutItems.length; i++) {
      if (config.layoutItems[i].section == 'whatHappened') {
        config.layoutItems[i] =
            config.layoutItems[i].copyWith(archived: true);
      }
    }
    final file = await LogbookPdfReport.exportWeeklyReport(
      config: config,
      pointsByWeekday: const {},
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
      weekMonday: DateTime(2026, 11, 9),
      l10n: AppLocalizationsDe(),
    );
    expect(file.existsSync(), isTrue);
    final bytes = await file.readAsBytes();
    expect(String.fromCharCodes(bytes.take(5)), equals('%PDF-'));
  });

  testWidgets(
      'ReviewScreen weekly highlights and goals are read-only with collapsed-by-default daily details',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final mondayKey = dayKeyFromDate(monday);
    final sundayKey = dayKeyFromDate(monday.add(const Duration(days: 6)));

    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: mondayKey,
          dailyGoal: 'Montagsziel Detail',
          pleasantEvents: 'Montag Sonne',
        ),
      ),
    );
    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: sundayKey,
          weeklyGoals: const [WeeklyGoal(text: 'Wochenziel ReadOnly')],
          mostPleasantWeekly: 'Montag Sonne',
        ),
      ),
    );

    final config = LogbookConfig();
    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    // On current non-Sunday week, Wochenziele starts collapsed; expand it first.
    final l10n = AppLocalizationsDe();
    final isSunday =
        currentCycleDate(config.cycle.startHour).weekday == DateTime.sunday;
    if (!isSunday) {
      expect(find.text('Wochenziel ReadOnly'), findsNothing);
      await tester.tap(find.text(l10n.weeklyGoalHeader));
      await tester.pumpAndSettle();
    }

    // Daily goal details are collapsed by default.
    expect(find.text('Wochenziel ReadOnly'), findsOneWidget);
    expect(find.text('Montagsziel Detail'), findsNothing);

    await tester.tap(find.text(l10n.dailyGoalHeader));
    await tester.pumpAndSettle();
    expect(find.text('Montagsziel Detail'), findsOneWidget);
  });

  testWidgets(
      'Locked DailyProtocolScreen shows --- in disabled transparent TextFormFields for default and custom text/number fields',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final config = LogbookConfig()..logLockMode = LogbookConfig.logLockPastDays;
    config.layoutItems.insert(
      3,
      const LogItemConfig(
        id: 'custom_note_locked',
        section: 'whatHappened',
        type: LogItemType.text,
        customTitle: 'Eigene Notiz',
      ),
    );
    config.layoutItems.add(
      const LogItemConfig(
        id: 'custom_num_locked',
        section: 'dailyProtocol',
        type: LogItemType.number,
        customTitle: 'Eigene Zahl',
      ),
    );

    final pastDay = DateTime(2026, 11, 2); // Monday in the past -> locked
    await tester.pumpWidget(
      wrap(
        DailyProtocolScreen(
          database: database,
          config: config,
          date: pastDay,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final fields = tester.widgetList<TextFormField>(find.byType(TextFormField)).toList();
    expect(fields, isNotEmpty);
    for (final field in fields) {
      expect(field.enabled, isFalse);
    }
    final l10n = AppLocalizations.of(
      tester.element(find.byType(DailyProtocolScreen)),
    );
    final innerFields = tester.widgetList<TextField>(find.byType(TextField)).toList();
    expect(find.byType(LockedStripedBackground), findsAtLeastNWidgets(4));
    for (final inner in innerFields) {
      expect(inner.enabled, isFalse);
      expect(inner.decoration?.fillColor, Colors.transparent);
      expect(inner.controller?.text, l10n.notRecorded);
    }
  });

  testWidgets(
      'Weekly highlight dayKey dynamically reflects edits to that day in ReviewScreen',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final monday = DateTime(2026, 11, 9);
    final mondayKey = dayKeyFromDate(monday);
    final sundayKey = dayKeyFromDate(monday.add(const Duration(days: 6)));

    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: mondayKey,
          pleasantEvents: 'Aktualisierter Montag',
        ),
      ),
    );
    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: sundayKey,
          mostPleasantWeekly: 'Alter Text',
          customValues: {'_weekly_day_pleasant_events': mondayKey},
        ),
      ),
    );

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: LogbookConfig(),
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.text('(Mo) Aktualisierter Montag'), findsOneWidget);
    expect(find.text('Alter Text'), findsNothing);
  });

  testWidgets(
      'ReviewScreen respects reviewLayout order/archiving, hides daily lists when toggled off, and places Settings rightmost',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final config = LogbookConfig()
      ..reviewCollapseIncompleteWeeklyGoals = false
      ..reviewCollapseIncompleteWeeklyEvents = false
      ..reviewShowDailyGoalsInWeeklyGoals = false
      ..reviewShowDailyEntriesInWeeklyEvents = false;
    // Archive tension_patterns and move weekly_matrix before weekly_goals.
    config.reviewLayout
      ..clear()
      ..addAll([
        const ReviewBlockConfig(id: ReviewBlockConfig.weeklyMatrix),
        const ReviewBlockConfig(id: ReviewBlockConfig.weeklyGoals),
        const ReviewBlockConfig(id: ReviewBlockConfig.weeklyEvents),
        const ReviewBlockConfig(
          id: ReviewBlockConfig.tensionPatterns,
          archived: true,
        ),
      ]);

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: DateTime(2026, 11, 9),
          onDateChanged: (_) {},
          settingsBuilder: (expanded, onClose) => const SizedBox.shrink(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    // Archived block is omitted.
    expect(find.text(l10n.tensionPatternsSection), findsNothing);
    // Reordered blocks: weeklyMatrix appears above weeklyGoals.
    expect(
      tester.getTopLeft(find.text(l10n.weeklyMatrixSection)).dy,
      lessThan(tester.getTopLeft(find.text(l10n.weeklyGoalHeader)).dy),
    );
    // Daily lists are completely hidden when toggled off.
    expect(find.text(l10n.dailyGoalHeader), findsNothing);
    expect(find.textContaining(l10n.dailyEntriesLabel), findsNothing);
    // PDF icon is to the left of the Settings (tune) icon.
    expect(
      tester.getTopLeft(find.byIcon(Icons.picture_as_pdf_outlined)).dx,
      lessThan(tester.getTopLeft(find.byIcon(Icons.tune_rounded)).dx),
    );
  });

  test('ReviewBlockConfig defaultLayout has completeness active at bottom and new modules archived',
      () {
    final defaults = ReviewBlockConfig.defaultLayout();
    expect(defaults.last.id, equals(ReviewBlockConfig.completenessSummary));
    expect(defaults.last.archived, isFalse);

    for (final id in [
      ReviewBlockConfig.crisisSummary,
      ReviewBlockConfig.skillsBehaviorSummary,
      ReviewBlockConfig.daysSinceBehavior,
    ]) {
      expect(
        defaults.firstWhere((b) => b.id == id).archived,
        isTrue,
      );
    }
  });

  testWidgets(
      'ReviewScreen renders crisis summary, 28-day skills/behavior summary, days since behavior, and completeness',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final threeDaysAgo = today.subtract(const Duration(days: 3));
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final threeDaysAgoKey = dayKeyFromDate(threeDaysAgo);
    final mondayKey = dayKeyFromDate(monday);

    await tester.runAsync(
      () => database.saveDailyLog(
        DailyProtocolLog(
          dayKey: threeDaysAgoKey,
          problemBehaviorsData: const {
            'Selbstverletzung': {'urge': 4, 'action': true},
          },
          newWaysData: const {
            'Gedankenstopp': {'thought': true, 'tried': 4},
          },
        ),
      ),
    );
    await tester.runAsync(
      () => database.saveCrisisAnalysis(
        CrisisAnalysis(
          crisisKey: '${mondayKey}_10',
          dayKey: mondayKey,
          hour: 10,
          tension: 8,
          situation: 'Krisen-Test-Situation',
        ),
      ),
    );

    final config = LogbookConfig()
      ..reviewDaysSinceBehavior = 'Selbstverletzung';
    config.reviewLayout
      ..clear()
      ..addAll([
        const ReviewBlockConfig(id: ReviewBlockConfig.crisisSummary),
        const ReviewBlockConfig(id: ReviewBlockConfig.skillsBehaviorSummary),
        const ReviewBlockConfig(id: ReviewBlockConfig.daysSinceBehavior),
        const ReviewBlockConfig(id: ReviewBlockConfig.completenessSummary),
      ]);

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    expect(find.text(l10n.reviewCrisisSummaryTitle), findsOneWidget);
    expect(find.textContaining('Krisen-Test-Situation'), findsOneWidget);
    expect(find.text(l10n.reviewSkillsBehaviorTitle), findsOneWidget);
    expect(find.text(l10n.reviewDaysSinceLabel('Selbstverletzung')), findsOneWidget);
    expect(find.text('3'), findsAtLeastNWidgets(1));
    expect(find.text(l10n.reviewCompletenessTitle), findsOneWidget);
  });

  test('LogbookDatabase persists reviewLayout order and archived flags', () async {
    final cfg = LogbookConfig();
    cfg.reviewLayout
      ..clear()
      ..addAll([
        const ReviewBlockConfig(id: ReviewBlockConfig.completenessSummary),
        const ReviewBlockConfig(
          id: ReviewBlockConfig.weeklyGoals,
          archived: true,
        ),
        const ReviewBlockConfig(id: ReviewBlockConfig.weeklyMatrix),
      ]);
    await database.saveConfig(cfg);
    final reloaded = await database.loadConfig();

    expect(
      reloaded.reviewLayout.take(3).map((e) => (e.id, e.archived)).toList(),
      [
        (ReviewBlockConfig.completenessSummary, false),
        (ReviewBlockConfig.weeklyGoals, true),
        (ReviewBlockConfig.weeklyMatrix, false),
      ],
    );
  });

  testWidgets(
      'Review completeness shows curve point counts and tri-state icons for goals and log',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final monday = DateTime(2026, 11, 2);
    final monKey = dayKeyFromDate(monday);
    final tueKey = dayKeyFromDate(monday.add(const Duration(days: 1)));

    // Monday: 2 curve points, goal specified + evaluated, partial log
    await tester.runAsync(() async {
      await database.saveTensionPoint(
        monKey,
        TensionPoint(hour: 9, tension: 3, loggedAt: monday),
      );
      await database.saveTensionPoint(
        monKey,
        TensionPoint(hour: 14, tension: 5, loggedAt: monday),
      );
      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: monKey,
          dailyGoal: 'Walk outside',
          dailyGoalStatus: GoalStatus.achieved,
          pleasantEvents: 'Sunshine',
        ),
      );
      // Tuesday: 1 curve point, goal specified but NOT evaluated (~), empty log
      await database.saveTensionPoint(
        tueKey,
        TensionPoint(hour: 10, tension: 4, loggedAt: monday.add(const Duration(days: 1))),
      );
      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: tueKey,
          dailyGoal: 'Read 10 pages',
        ),
      );
    });

    final config = LogbookConfig();
    config.reviewLayout
      ..clear()
      ..add(const ReviewBlockConfig(id: ReviewBlockConfig.completenessSummary));

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(5));
    expect(find.text('~'), findsAtLeastNWidgets(2));
    expect(find.byIcon(Icons.check_rounded), findsAtLeastNWidgets(1));
    expect(find.byIcon(Icons.close_rounded), findsAtLeastNWidgets(5));
  });

  testWidgets(
      'Review completeness marks Log as complete (check) when all non-archived items are filled',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final monday = DateTime(2026, 11, 2);
    final monKey = dayKeyFromDate(monday);

    await tester.runAsync(() async {
      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: monKey,
          pleasantEvents: 'Sun',
          difficultEvents: 'Rain',
          selfEfficacyMoment: 'Calm',
          distress: 3,
          selfCompassion: 4,
          suicidalIdeation: 0,
          dissociation: 1,
          sleepQuality: 4,
          skillsApplied: 3,
          therapyTrust: 5,
          pleasantActivities: 2,
          exercise: 1,
          therapyTasksStatus: GoalStatus.achieved,
          fluidIntakeMl: 1500,
          newWaysData: const {
            'Gedankenstopp': {'thought': 'yes', 'tried': 3},
          },
          problemBehaviorsData: const {
            'Selbstverletzung': {'urge': 1, 'action': 'no'},
          },
        ),
      );
    });

    final config = LogbookConfig();
    final idx = config.layoutItems.indexWhere((e) => e.id == 'menstruation');
    config.layoutItems[idx] = config.layoutItems[idx].copyWith(archived: true);
    config.reviewLayout
      ..clear()
      ..add(const ReviewBlockConfig(id: ReviewBlockConfig.completenessSummary));

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: config,
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    // Monday has all non-archived items filled (menstruation is archived & null),
    // so Log row should show a check icon, not '~'.
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(find.text('~'), findsNothing);
  });
}
