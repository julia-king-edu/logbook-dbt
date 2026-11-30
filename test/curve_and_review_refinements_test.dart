import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/crisis_analysis.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/core/utils/date_key.dart';
import 'package:logbook/features/chain_analysis/deferred_chain_analysis_sheet.dart';
import 'package:logbook/features/daily_goal/daily_goal_screen.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/features/tension_curve/tension_curve_screen.dart';
import 'package:logbook/features/tension_curve/widgets/tension_curve_painter.dart';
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

  group('TensionCurveScreen Refinements', () {
    testWidgets('displays answers below crisis point and removes local pdf button', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final date = DateTime(2026, 11, 9);
      final dayKey = date.year * 10000 + date.month * 100 + date.day;

      // Save a high tension point (tension >= 7)
      await database.saveTensionPoint(
        dayKey,
        TensionPoint(hour: 14, tension: 8, loggedAt: DateTime.now()),
      );

      // Save a crisis analysis with answers
      await database.saveCrisisAnalysis(
        CrisisAnalysis(
          crisisKey: '$dayKey-14',
          dayKey: dayKey,
          hour: 14,
          tension: 8,
          situation: 'Streit beim Einkaufen',
          thoughts: 'Ich halte das nicht aus',
          feelings: 'Überwältigt',
          behavior: 'Tief durchgeatmet',
          consequences: 'Konnte ruhig bleiben',
        ),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: TensionCurveScreen(
            config: config,
            database: database,
            date: date,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Check that crisis point analyze button is present
      expect(find.textContaining('14:00'), findsWidgets);

      // Check that actual answers given are displayed below the button
      expect(find.text('Streit beim Einkaufen'), findsOneWidget);
      expect(find.text('Ich halte das nicht aus'), findsOneWidget);
      expect(find.text('Überwältigt'), findsOneWidget);
      expect(find.text('Tief durchgeatmet'), findsOneWidget);
      expect(find.text('Konnte ruhig bleiben'), findsOneWidget);

      // Verify that local pdf export button is removed
      expect(find.text('Lokalen PDF-Bericht exportieren'), findsNothing);
      expect(find.text('Export local PDF report'), findsNothing);

      // Verify legend is present
      expect(find.text('Spannung (< 7)'), findsOneWidget);
      expect(find.text('Hochspannung (≥ 7)'), findsOneWidget);
    });

    testWidgets('ReviewScreen has only week selector export button and no offline export section', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: ReviewScreen(
            config: config,
            database: database,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Offline export section is removed
      expect(find.text('Offline-Export'), findsNothing);
      expect(find.text('Offline export'), findsNothing);

      // The only export button is the PDF icon button next to the week selector
      expect(find.byIcon(Icons.picture_as_pdf_outlined), findsOneWidget);
    });

    testWidgets('DeferredChainAnalysisSheet advances and selects text field on enter/next', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestableWidget(
          child: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showDeferredChainAnalysisSheet(
                context,
                database: database,
                crisisKey: '20261109-14',
                dayKey: 20261109,
                hour: 14,
                tension: 8,
                trigger: '14:00 (Spannung 8)',
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open sheet
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // First step: Situation
      expect(find.text('Situation'), findsOneWidget);

      // Enter text and submit (simulating pressing Enter)
      await tester.enterText(find.byType(TextField), 'Erste Antwort');
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();

      // Should advance to step 2: Gedanken
      expect(find.text('Gedanken'), findsOneWidget);

      // The TextField should be focused/selected
      final editableTextFinder = find.byType(EditableText);
      expect(editableTextFinder, findsOneWidget);
      final editableText = tester.widget<EditableText>(editableTextFinder);
      expect(editableText.focusNode.hasFocus, isTrue);
    });
  });

  group('TensionCurve Lock Feature', () {
    test('lock modes default properly and persist in database & snapshot', () async {
      expect(config.curveLockMode, LogbookConfig.curveLockOnIfEntry);
      expect(config.goalsLockMode, LogbookConfig.goalsLockEmptyUnlocked);
      expect(config.logLockMode, LogbookConfig.logLockPastDays);

      config.curveLockMode = LogbookConfig.curveLockAllOn;
      config.goalsLockMode = LogbookConfig.goalsLockStrict;
      config.logLockMode = LogbookConfig.logLockAllOff;
      await database.saveConfig(config);

      final loaded = await database.loadConfig();
      expect(loaded.curveLockMode, LogbookConfig.curveLockAllOn);
      expect(loaded.goalsLockMode, LogbookConfig.goalsLockStrict);
      expect(loaded.logLockMode, LogbookConfig.logLockAllOff);

      final snapshot = await database.exportSnapshot();
      final newDb = LogbookDatabase(NativeDatabase.memory());
      await newDb.restoreSnapshot(snapshot);
      final restored = await newDb.loadConfig();
      expect(restored.curveLockMode, LogbookConfig.curveLockAllOn);
      expect(restored.goalsLockMode, LogbookConfig.goalsLockStrict);
      expect(restored.logLockMode, LogbookConfig.logLockAllOff);
      await newDb.close();
    });

    testWidgets('today starts unlocked even under all_on and cannot be locked', (tester) async {
      config.curveLockMode = LogbookConfig.curveLockAllOn;
      final today = DateTime.now();
      await database.saveTensionPoint(
        dayKeyFromDate(today),
        TensionPoint(hour: 10, tension: 8, loggedAt: today),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: TensionCurveScreen(
            config: config,
            database: database,
            date: today,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      expect(find.byIcon(Icons.lock_rounded), findsNothing);

      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      expect(find.byIcon(Icons.lock_rounded), findsNothing);
    });

    testWidgets('all_off starts unlocked on past days and cannot be locked', (tester) async {
      config.curveLockMode = LogbookConfig.curveLockAllOff;
      final pastDay = DateTime.now().subtract(const Duration(days: 2));
      await database.saveTensionPoint(
        dayKeyFromDate(pastDay),
        TensionPoint(hour: 10, tension: 5, loggedAt: pastDay),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: TensionCurveScreen(
            config: config,
            database: database,
            date: pastDay,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsNothing);
    });

    testWidgets('on_if_entry locks past day with entry, unlocks/relocks on tap, blocks edits & questions, resets on day switch', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.curveLockMode = LogbookConfig.curveLockOnIfEntry;
      final pastWithEntry = DateTime.now().subtract(const Duration(days: 1));
      final pastEmpty = DateTime.now().subtract(const Duration(days: 3));

      await database.saveTensionPoint(
        dayKeyFromDate(pastWithEntry),
        TensionPoint(hour: 10, tension: 8, loggedAt: pastWithEntry),
      );

      DateTime currentDay = pastWithEntry;
      late StateSetter outerSetState;

      await tester.pumpWidget(
        buildTestableWidget(
          child: StatefulBuilder(
            builder: (context, setState) {
              outerSetState = setState;
              return TensionCurveScreen(
                config: config,
                database: database,
                date: currentDay,
                onDateChanged: (_) {},
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
      expect(find.text('1 Punkt'), findsOneWidget);
      final lockedPainter = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((w) => w.painter)
          .whereType<TensionCurvePainter>()
          .single;
      expect(lockedPainter.selectedHour, isNull);

      await tester.tap(find.text('4').last);
      await tester.pumpAndSettle();
      expect(find.text('1 Punkt'), findsOneWidget);

      final analyzeBtn = tester.widget<OutlinedButton>(
        find.ancestor(
          of: find.textContaining('analysieren'),
          matching: find.byType(OutlinedButton),
        ),
      );
      expect(analyzeBtn.onPressed, isNull);

      await tester.tap(find.byIcon(Icons.lock_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      final unlockedPainter = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((w) => w.painter)
          .whereType<TensionCurvePainter>()
          .single;
      expect(unlockedPainter.selectedHour, isNotNull);

      final unlockedBtn = tester.widget<OutlinedButton>(
        find.ancestor(
          of: find.textContaining('analysieren'),
          matching: find.byType(OutlinedButton),
        ),
      );
      expect(unlockedBtn.onPressed, isNotNull);

      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.lock_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);

      outerSetState(() => currentDay = pastEmpty);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsNothing);

      outerSetState(() => currentDay = pastWithEntry);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
    });

    testWidgets('all_on locks empty past day and allows unlocking and relocking', (tester) async {
      config.curveLockMode = LogbookConfig.curveLockAllOn;
      final emptyPast = DateTime.now().subtract(const Duration(days: 2));

      await tester.pumpWidget(
        buildTestableWidget(
          child: TensionCurveScreen(
            config: config,
            database: database,
            date: emptyPast,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.lock_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      final unlockedPainter = tester
          .widgetList<CustomPaint>(find.byType(CustomPaint))
          .map((w) => w.painter)
          .whereType<TensionCurvePainter>()
          .single;
      expect(unlockedPainter.selectedHour, isNotNull);

      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
    });

    testWidgets('adding point to empty past day under on_if_entry stays unlocked until tab or day switch', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.curveLockMode = LogbookConfig.curveLockOnIfEntry;
      final emptyPast = DateTime.now().subtract(const Duration(days: 4));
      bool isActive = true;
      late StateSetter outerSetState;

      await tester.pumpWidget(
        buildTestableWidget(
          child: StatefulBuilder(
            builder: (context, setState) {
              outerSetState = setState;
              return TensionCurveScreen(
                config: config,
                database: database,
                date: emptyPast,
                isActive: isActive,
                onDateChanged: (_) {},
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      expect(find.text('0 Punkte'), findsOneWidget);

      await tester.tap(find.text('5').last);
      await tester.pumpAndSettle();
      expect(find.text('1 Punkt'), findsOneWidget);
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      expect(find.byIcon(Icons.lock_rounded), findsNothing);

      outerSetState(() => isActive = false);
      await tester.pumpAndSettle();
      outerSetState(() => isActive = true);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
    });
  });

  group('Goals & Log Lock Features', () {
    testWidgets('Goals empty_unlocked keeps empty past days open, locks filled past days, and re-lock restores rule', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.goalsLockMode = LogbookConfig.goalsLockEmptyUnlocked;
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final monday = today.subtract(Duration(days: today.weekday - 1));
      final pastWeekDay = monday.subtract(const Duration(days: 7));
      final pastWeekFilledDay = monday.subtract(const Duration(days: 6));

      await database.saveDailyLog(
        DailyProtocolLog(
          dayKey: dayKeyFromDate(pastWeekFilledDay),
          dailyGoal: 'Filled past goal',
        ),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: DailyGoalScreen(
            config: config,
            database: database,
            date: pastWeekDay,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Past week has 1 filled goal -> lock icon is active
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);

      // Filled field is readOnly, empty field is editable
      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      final filledField = fields.firstWhere(
        (f) => f.controller?.text == 'Filled past goal',
      );
      final emptyField = fields.firstWhere(
        (f) => f.controller?.text == '',
      );
      expect(filledField.readOnly, isTrue);
      expect(emptyField.readOnly, isFalse);

      // Unlock temporarily -> filled field becomes editable
      await tester.tap(find.byIcon(Icons.lock_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      final unlockedFields =
          tester.widgetList<TextField>(find.byType(TextField)).toList();
      expect(
        unlockedFields
            .firstWhere((f) => f.controller?.text == 'Filled past goal')
            .readOnly,
        isFalse,
      );

      // Re-lock restores the rule (filled locked, empty still open)
      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
      final relockedFields =
          tester.widgetList<TextField>(find.byType(TextField)).toList();
      expect(
        relockedFields
            .firstWhere((f) => f.controller?.text == 'Filled past goal')
            .readOnly,
        isTrue,
      );
      expect(
        relockedFields.firstWhere((f) => f.controller?.text == '').readOnly,
        isFalse,
      );
    });

    testWidgets('Log past_days locks past days, unlocks on tap, and keeps today open', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      config.logLockMode = LogbookConfig.logLockPastDays;
      final pastDay = DateTime.now().subtract(const Duration(days: 2));

      await tester.pumpWidget(
        buildTestableWidget(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: pastDay,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
      expect(
        find.ancestor(
          of: find.byType(TextField).first,
          matching: find.byType(Opacity),
        ),
        findsOneWidget,
      );
      final lockedTextField =
          tester.widgetList<TextField>(find.byType(TextField)).first;
      expect(lockedTextField.readOnly, isTrue);
      expect(find.byType(ActionChip), findsNothing);

      await tester.tap(find.byIcon(Icons.lock_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      expect(find.byType(ActionChip), findsWidgets);
      expect(
        find.ancestor(
          of: find.byType(TextField).first,
          matching: find.byType(Opacity),
        ),
        findsNothing,
      );
      final unlockedTextField =
          tester.widgetList<TextField>(find.byType(TextField)).first;
      expect(unlockedTextField.readOnly, isFalse);

      await tester.tap(find.byIcon(Icons.lock_open_rounded));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.lock_rounded), findsOneWidget);
    });

    testWidgets('highTensionBanner shows only on today when a point >= 7 is within crisisPopupWindowMinutes', (tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Past day with point >= 7 -> no highTensionBanner, but crisis analysis button still shown
      final pastDay = DateTime.now().subtract(const Duration(days: 1));
      await database.saveTensionPoint(
        dayKeyFromDate(pastDay),
        TensionPoint(hour: 10, tension: 9, loggedAt: pastDay),
      );

      await tester.pumpWidget(
        buildTestableWidget(
          child: TensionCurveScreen(
            config: config,
            database: database,
            date: pastDay,
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.textContaining('Du bist oder warst vor kurzem in Hochspannung'),
        findsNothing,
      );
      expect(find.textContaining('analysieren'), findsOneWidget);
    });
  });
}
