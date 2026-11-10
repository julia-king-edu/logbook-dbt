import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/crisis_analysis.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/features/chain_analysis/deferred_chain_analysis_sheet.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/features/tension_curve/tension_curve_screen.dart';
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
      expect(find.text('Erfasste Spannung'), findsOneWidget);
      expect(find.text('Hochspannungs-Schwelle'), findsOneWidget);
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

      // The only export button is the PDF icon button in the week selector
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
}
