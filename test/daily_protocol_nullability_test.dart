import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/daily_protocol/daily_protocol_screen.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/l10n/app_localizations.dart';

Widget buildTestApp({required Widget child, Locale locale = const Locale('de')}) {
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

void main() {
  late LogbookDatabase database;
  late LogbookConfig config;

  setUp(() {
    database = LogbookDatabase(NativeDatabase.memory());
    config = LogbookConfig();
    config.logLockMode = LogbookConfig.logLockAllOff;
    config.skills.clear();
    config.skills.add('Gedankenstopp');
    config.targetBehaviors.clear();
    config.targetBehaviors.add('Selbstverletzung');
  });

  tearDown(() async {
    await database.close();
  });

  group('DailyProtocol nullability & Option 2 slider tests', () {
    testWidgets('unselected metrics display em-dash and no thumb initially', (tester) async {
      tester.view.physicalSize = const Size(800, 2500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestApp(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 11),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Sliders should show '—' for unselected metrics (distress, self_compassion, suicidal_ideation, etc.)
      expect(find.text('—'), findsWidgets);

      // Binary toggles should be rendered as cross and checkmark buttons
      expect(find.byIcon(Icons.close_rounded), findsWidgets);
      expect(find.byIcon(Icons.check_rounded), findsWidgets);
    });

    testWidgets('tapping slider activates value and reveals reset button; tapping reset button unselects', (tester) async {
      tester.view.physicalSize = const Size(800, 2500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestApp(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 11),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find the first Slider (distress)
      final sliders = find.byType(Slider);
      expect(sliders, findsWidgets);

      // Tap near the middle of the first slider track to activate it
      final firstSlider = sliders.first;
      final sliderCenter = tester.getCenter(firstSlider);
      await tester.tapAt(sliderCenter);
      await tester.pumpAndSettle();

      // A reset button (Icons.close) next to the value label should now appear
      final closeIcon = find.byIcon(Icons.close);
      expect(closeIcon, findsWidgets);

      // Tap the reset button
      await tester.tap(closeIcon.first);
      await tester.pumpAndSettle();

      // Distress should be unselected again (showing '—')
      expect(find.text('—'), findsWidgets);
    });

    testWidgets('binary buttons: tap checkmark selects true, tap again unselects to null', (tester) async {
      tester.view.physicalSize = const Size(800, 2500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestApp(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 11),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find the checkmark button for therapy tasks
      final checkButtons = find.byIcon(Icons.check_rounded);
      expect(checkButtons, findsWidgets);

      // Tap Gedankenstopp checkmark (after dailyGoalAchieved at index 0)
      await tester.tap(checkButtons.at(1));
      await tester.pumpAndSettle();

      // Check database saved value
      final logAfterCheck = await database.loadDailyLog(20261111);
      expect(logAfterCheck?.newWaysData['Gedankenstopp']?['thought'], true);

      // Tap same checkmark again -> should unselect to null
      await tester.tap(checkButtons.at(1));
      await tester.pumpAndSettle();

      final logAfterUncheck = await database.loadDailyLog(20261111);
      expect(logAfterUncheck?.newWaysData['Gedankenstopp']?['thought'], isNull);
    });

    testWidgets('binary buttons: tap cross selects false, tap again unselects to null', (tester) async {
      tester.view.physicalSize = const Size(800, 2500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestApp(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 11),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find the cross buttons
      final crossButtons = find.byIcon(Icons.close_rounded);
      expect(crossButtons, findsWidgets);

      // Tap Gedankenstopp cross button (after dailyGoalAchieved at index 0)
      await tester.tap(crossButtons.at(1));
      await tester.pumpAndSettle();

      final logAfterCross = await database.loadDailyLog(20261111);
      expect(logAfterCross?.newWaysData['Gedankenstopp']?['thought'], false);

      // Tap same cross button again -> should unselect to null
      await tester.tap(crossButtons.at(1));
      await tester.pumpAndSettle();

      final logAfterUncross = await database.loadDailyLog(20261111);
      expect(logAfterUncross?.newWaysData['Gedankenstopp']?['thought'], isNull);
    });

    testWidgets('weekly table leaves unselected fields empty and only shows deliberately entered values', (tester) async {
      tester.view.physicalSize = const Size(1200, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Prepopulate Monday (2026-11-09) with deliberate values: distress = 3, therapyTasks = true, menstruation = false
      // All other metrics left unselected (null)
      await database.saveDailyLog(
        const DailyProtocolLog(
          dayKey: 20261109,
          distress: 3,
          therapyTasks: true,
          menstruation: false,
        ),
      );

      await tester.pumpWidget(
        buildTestApp(
          child: ReviewScreen(
            config: config,
            database: database,
            initialWeek: DateTime(2026, 11, 09),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final matrixFinder = find.byKey(const Key('review_weekly_matrix'));
      // Distress 3 should be displayed in the matrix
      expect(
        find.descendant(of: matrixFinder, matching: find.text('3')),
        findsOneWidget,
      );
      // therapyTasks true should show ✓ in the matrix
      expect(
        find.descendant(of: matrixFinder, matching: find.text('✓')),
        findsOneWidget,
      );
      // menstruation false should show ✗ in the matrix
      expect(
        find.descendant(of: matrixFinder, matching: find.text('✗')),
        findsOneWidget,
      );

      // Other metrics for Monday (self-compassion, dissociation, sleep, exercise, etc.) must NOT display '0' in the matrix
      expect(
        find.descendant(of: matrixFinder, matching: find.text('0')),
        findsNothing,
      );
    });

    testWidgets('binary buttons always have font color of their interpretation', (tester) async {
      tester.view.physicalSize = const Size(800, 2500);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        buildTestApp(
          child: DailyProtocolScreen(
            config: config,
            database: database,
            date: DateTime(2026, 11, 11),
            onDateChanged: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find icons
      final checkIcons = tester.widgetList<Icon>(find.byIcon(Icons.check_rounded)).toList();
      final crossIcons = tester.widgetList<Icon>(find.byIcon(Icons.close_rounded)).toList();

      // Positive interpretation checkmarks (thoughtOfIt, therapyTasks) are positiveGreen
      expect(checkIcons.any((icon) => icon.color == LogbookColors.positiveGreen), isTrue);
      // Negative interpretation checkmark (problem behavior action) is coral
      expect(checkIcons.any((icon) => icon.color == LogbookColors.coral), isTrue);
      // Neutral interpretation checkmark (menstruation) is aqua
      expect(checkIcons.any((icon) => icon.color == LogbookColors.aqua), isTrue);

      // Positive interpretation cross (thoughtOfIt, therapyTasks) is coral
      expect(crossIcons.any((icon) => icon.color == LogbookColors.coral), isTrue);
      // Negative interpretation cross (problem behavior action) is positiveGreen
      expect(crossIcons.any((icon) => icon.color == LogbookColors.positiveGreen), isTrue);
      // Neutral interpretation cross (menstruation) is aqua
      expect(crossIcons.any((icon) => icon.color == LogbookColors.aqua), isTrue);

      // None of the checkmark/cross icons have muted color even when unselected
      expect(checkIcons.any((icon) => icon.color == LogbookColors.muted), isFalse);
      expect(crossIcons.any((icon) => icon.color == LogbookColors.muted), isFalse);
    });

    testWidgets(
      'disabled menstruation persists across reload and omits trailing divider below fluid intake',
      (tester) async {
        tester.view.physicalSize = const Size(1200, 3000);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final savedConfig = LogbookConfig();
        final idx =
            savedConfig.layoutItems.indexWhere((e) => e.id == 'menstruation');
        savedConfig.layoutItems[idx] =
            savedConfig.layoutItems[idx].copyWith(enabled: false);
        await database.saveConfig(savedConfig);

        final reloaded = await database.loadConfig();
        expect(
          reloaded.layoutItems.firstWhere((e) => e.id == 'menstruation').enabled,
          isFalse,
        );

        await tester.pumpWidget(
          buildTestApp(
            child: DailyProtocolScreen(
              config: reloaded,
              database: database,
              date: DateTime(2026, 11, 09),
              onDateChanged: (_) {},
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Menstruation'), findsNothing);
        expect(find.text('Trinkmenge'), findsOneWidget);

        // In Section 5, only 1 divider (after therapy_tasks) should exist,
        // not 2 (no trailing divider after fluid_intake).
        // Total dividers across the screen: 1 in skill card + 1 in behavior card + 1 after therapy_tasks = 3.
        expect(find.byType(Divider), findsNWidgets(3));
      },
    );
  });
}
