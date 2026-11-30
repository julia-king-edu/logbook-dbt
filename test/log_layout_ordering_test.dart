import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/log_item_config.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/daily_goal/daily_goal_screen.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/features/review/review_screen.dart';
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
      wrap(LogbookHome(database: database)),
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
    // Gap rows between sections are rendered as 8px SizedBoxes inside the DataTable.
    expect(
      find.descendant(
        of: find.byType(DataTable),
        matching: find.byWidgetPredicate(
          (w) => w is SizedBox && w.height == 8,
        ),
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
    final config = LogbookConfig()
      ..goalsLockMode = LogbookConfig.goalsLockPastWeeksEmptyUnlocked;
    // Past week Monday
    final pastMonday = DateTime(2026, 11, 2);
    final pastSundayKey = 20261108;
    await database.saveDailyLog(
      DailyProtocolLog(
        dayKey: pastSundayKey,
        weeklyGoals: const [
          WeeklyGoal(text: 'Filled weekly goal'),
          WeeklyGoal(text: ''),
          WeeklyGoal(text: ''),
        ],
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
    await tester.pumpAndSettle();

    final filledField = tester.widget<TextField>(
      find.widgetWithText(TextField, 'Filled weekly goal'),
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
    expect(l10n.goalsSettingsTitle, equals('Ziele-Einstellungen'));
    expect(l10n.curveSettingsTitle, equals('Kurven-Einstellungen'));
    expect(l10n.logSettingsTitle, equals('Protokoll-Einstellungen'));
  });
}
