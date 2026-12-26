import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/daily_log.dart';
import 'package:logbook/core/models/dissociation_entry.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/core/models/tension_point.dart';
import 'package:logbook/core/utils/date_key.dart';
import 'package:logbook/features/chain_analysis/dissociation_analysis_sheet.dart';
import 'package:logbook/features/chain_analysis/unified_crisis_analysis_sheet.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/features/review/review_screen.dart';
import 'package:logbook/features/review/widgets/review_summary_cards.dart';
import 'package:logbook/features/shared/day_selector.dart';
import 'package:logbook/features/tension_curve/tension_curve_screen.dart';
import 'package:logbook/features/tension_curve/widgets/crisis_point_card.dart';
import 'package:logbook/features/tension_curve/widgets/curve_control_bar.dart';
import 'package:logbook/features/tension_curve/widgets/dissociation_point_card.dart';
import 'package:logbook/features/tension_curve/widgets/tension_curve_painter.dart';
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

  Widget wrap(Widget child) => MaterialApp(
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

  test(
      'DissociationEntry.hasAnalysis includes intensity and text/helpfulness fields',
      () {
    final emptyEntry = DissociationEntry(
      dayKey: 20261110,
      hour: 6,
      occurredAt: DateTime(2026, 11, 10, 10),
    );
    expect(emptyEntry.hasAnalysis, isFalse);

    expect(emptyEntry.copyWith(intensity: 7).hasAnalysis, isTrue);
    expect(emptyEntry.copyWith(symptoms: 'Tunnelblick').hasAnalysis, isTrue);
    expect(emptyEntry.copyWith(triggers: 'Lärm').hasAnalysis, isTrue);
    expect(emptyEntry.copyWith(vulnerability: 'Schlafmangel').hasAnalysis,
        isTrue);
    expect(emptyEntry.copyWith(earlyWarnings: 'Taubheit').hasAnalysis,
        isTrue);
    expect(emptyEntry.copyWith(skillsTried: 'Eis').hasAnalysis, isTrue);
    expect(
      emptyEntry.copyWith(skillsHelpful: GoalStatus.partial).hasAnalysis,
      isTrue,
    );
    expect(emptyEntry.copyWith(consequences: 'Pause').hasAnalysis, isTrue);
  });

  test(
      'Database preserves DissociationEntry analysis and linkedHighTension across deactivate/reactivate at new intensity and snapshot round-trip',
      () async {
    const dayKey = 20261110;
    const hour = 6;
    await database.activateDissociationPoint(
      dayKey,
      hour,
      dayStartHour: 4,
      intensity: 2,
    );
    final loaded = await database.loadDissociationEntriesForDay(
      dayKey,
      dayStartHour: 4,
    );
    expect(loaded, hasLength(1));
    expect(loaded.first.intensity, 2);

    await database.saveDissociationEntry(
      loaded.first.copyWith(
        linkedHighTension: true,
        symptoms: 'Tunnelblick',
        triggers: 'Lärm',
        vulnerability: 'Wenig Schlaf',
        earlyWarnings: 'Taubheit',
        skillsTried: 'Eiswasser',
        skillsHelpful: GoalStatus.achieved,
        consequences: 'Besser geerdet',
      ),
    );

    // Deactivate dot (simulate missclick delete)
    await database.deactivateDissociationPoint(dayKey, hour, dayStartHour: 4);
    expect(
      await database.loadDissociationEntriesForDay(dayKey, dayStartHour: 4),
      isEmpty,
    );

    // Export snapshot before reactivating and verify active=false, linkedHighTension, and config persist
    final cfg = await database.loadConfig();
    cfg.showDissociationDiary = false;
    cfg.showTensionDotNumbers = false;
    await database.saveConfig(cfg);
    final snapshot = await database.exportSnapshot();

    // Reactivate at a DIFFERENT intensity (4) in original DB and confirm analysis & link stay intact!
    final reactivated = await database.activateDissociationPoint(
      dayKey,
      hour,
      dayStartHour: 4,
      intensity: 4,
    );
    expect(reactivated.active, isTrue);
    expect(reactivated.linkedHighTension, isTrue);
    expect(reactivated.intensity, 4);
    expect(reactivated.symptoms, 'Tunnelblick');
    expect(reactivated.triggers, 'Lärm');
    expect(reactivated.vulnerability, 'Wenig Schlaf');
    expect(reactivated.earlyWarnings, 'Taubheit');
    expect(reactivated.skillsTried, 'Eiswasser');
    expect(reactivated.skillsHelpful, GoalStatus.achieved);
    expect(reactivated.consequences, 'Besser geerdet');

    // Restore snapshot into a fresh DB
    final db2 = LogbookDatabase(NativeDatabase.memory());
    addTearDown(db2.close);
    await db2.restoreSnapshot(snapshot);
    final cfg2 = await db2.loadConfig();
    expect(cfg2.showDissociationDiary, isFalse);
    expect(cfg2.showTensionDotNumbers, isFalse);
    final allDb2 = await db2.loadAllDissociationEntries(
      dayStartHour: 4,
      activeOnly: false,
    );
    expect(allDb2, hasLength(1));
    expect(allDb2.first.active, isFalse);
    expect(allDb2.first.linkedHighTension, isTrue);
    expect(allDb2.first.intensity, 2);
    expect(allDb2.first.symptoms, 'Tunnelblick');
    expect(allDb2.first.skillsHelpful, GoalStatus.achieved);
  });

  testWidgets(
      'TensionCurveControlBar with single 1-10 row and top trash has zero overflow at 360px width',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    var deleteCalled = false;
    await tester.pumpWidget(
      wrap(
        Padding(
          padding: const EdgeInsets.all(16),
          child: TensionCurveControlBar(
            selectedHour: 10,
            hourLabel: '14:00',
            isViewingToday: true,
            currentCycleHour: 8,
            currentTension: 8,
            isLocked: false,
            onStepHour: (_) {},
            onSelectNow: () {},
            onDeletePoint: () => deleteCalled = true,
            onSetPoint: (_) {},
            currentCrisisStatus: CrisisPointStatus.general,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('delete_hour_points')), findsOneWidget);
    expect(find.byKey(const ValueKey('tension_row_indicator')), findsNothing);
    expect(
      find.byKey(const ValueKey('dissociation_row_indicator')),
      findsNothing,
    );
    expect(find.text('8/10'), findsOneWidget);
    // Single 1-10 row (1 and 6 sit on the same horizontal row)
    expect(
      tester.getCenter(find.text('1')).dy,
      equals(tester.getCenter(find.text('6')).dy),
    );

    await tester.tap(find.byKey(const ValueKey('delete_hour_points')));
    await tester.pump();
    expect(deleteCalled, isTrue);
  });

  testWidgets(
      'TensionCurveScreen unified analysis flow chooses category, syncs curve colors/intensity, and supports Back to switch category',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final day = DateTime(2026, 11, 10);
    final dk = dayKeyFromDate(day);
    final cycleHour = ((DateTime.now().hour - 4 + 24) % 24 == 6) ? 12 : 6;
    final actualHour = (4 + cycleHour) % 24;
    final hourStr = '${actualHour.toString().padLeft(2, '0')}:00';
    final occurredAt = DateTime(2026, 11, 10, 4).add(Duration(hours: cycleHour));

    await tester.runAsync(() async {
      await database.saveTensionPoint(
        dk,
        TensionPoint(
          hour: cycleHour,
          tension: 8,
          loggedAt: occurredAt,
          occurredAt: occurredAt,
        ),
        dayStartHour: 4,
      );
    });

    final config = LogbookConfig()..curveLockMode = LogbookConfig.curveLockAllOff;
    await tester.pumpWidget(
      wrap(
        TensionCurveScreen(
          config: config,
          database: database,
          date: day,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    final gridFinder = find.byWidgetPredicate(
      (w) => w is CustomPaint && w.painter is TensionCurvePainter,
    );

    // Initially: single Spannungskurve header, red (coral) unanalyzed >= 7 point
    expect(find.text(l10n.tensionLabel), findsOneWidget);
    expect(find.text(l10n.pointsCount(1)), findsOneWidget);
    expect(find.byType(TensionCrisisPointCard), findsOneWidget);
    expect(find.byType(DissociationPointCard), findsNothing);
    var painter = tester.widget<CustomPaint>(gridFinder).painter
        as TensionCurvePainter;
    expect(painter.crisisStatuses[cycleHour], CrisisPointStatus.unanalyzed);
    var crisisIcon = tester.widget<Icon>(
      find.descendant(
        of: find.byType(TensionCrisisPointCard),
        matching: find.byIcon(Icons.show_chart_rounded),
      ),
    );
    expect(crisisIcon.color, LogbookColors.coral);

    // Open unanalyzed point -> opens category chooser first
    await tester.tap(find.text(l10n.analyzeCrisisPoint(hourStr)));
    await tester.pumpAndSettle();
    expect(find.text(l10n.analysisTypeChooserTitle), findsOneWidget);
    expect(find.byKey(const ValueKey('choose_analysis_general')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('choose_analysis_dissociation')),
      findsOneWidget,
    );

    // Choose Dissociation -> Page 1 has Back to return to chooser and no manual intensity buttons
    await tester.tap(find.byKey(const ValueKey('choose_analysis_dissociation')));
    await tester.pumpAndSettle();
    expect(find.text(l10n.dissociationHeader), findsOneWidget);
    expect(find.text('Intensität (1–10)'), findsNothing);
    expect(find.text(l10n.back), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('dissociation_symptoms')),
      'Depersonalisation',
    );
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text(l10n.continueAction));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text(l10n.finish));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    // Dot turns orange (dissociation), card is DissociationPointCard, intensity == curve point (8)
    painter = tester.widget<CustomPaint>(gridFinder).painter
        as TensionCurvePainter;
    expect(painter.crisisStatuses[cycleHour], CrisisPointStatus.dissociation);
    expect(find.byType(DissociationPointCard), findsOneWidget);
    expect(find.textContaining('Depersonalisation'), findsOneWidget);
    var savedDiss = await tester.runAsync(
      () => database.loadDissociationEntriesForDay(dk, dayStartHour: 4),
    );
    expect(savedDiss, hasLength(1));
    expect(savedDiss!.first.intensity, 8);
    expect(savedDiss.first.linkedHighTension, isTrue);

    // Select cycleHour and change curve number 8 -> 9 -> dissociation intensity syncs to 9
    await tester.tap(find.text(hourStr).last);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(TensionCurveControlBar),
        matching: find.text('9'),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    savedDiss = await tester.runAsync(
      () => database.loadDissociationEntriesForDay(dk, dayStartHour: 4),
    );
    expect(savedDiss!.first.intensity, 9);

    // Edit existing Dissociation -> opens straight on Page 1; Back returns to Chooser to switch to General
    await tester.tap(find.text(l10n.editDissociationAt(hourStr)));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dissociation_symptoms')), findsOneWidget);
    expect(find.text(l10n.analysisTypeChooserTitle), findsNothing);
    await tester.tap(find.text(l10n.back));
    await tester.pumpAndSettle();
    expect(find.text(l10n.analysisTypeChooserTitle), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('choose_analysis_general')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('general_page_0')), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('general_page_0')),
      'Konflikt gelöst',
    );
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text(l10n.continueAction));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text(l10n.finish));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    // Dot turns purple (general), card is TensionCrisisPointCard, dissociation row deactivated but preserved
    painter = tester.widget<CustomPaint>(gridFinder).painter
        as TensionCurvePainter;
    expect(painter.crisisStatuses[cycleHour], CrisisPointStatus.general);
    expect(find.byType(DissociationPointCard), findsNothing);
    expect(find.byType(TensionCrisisPointCard), findsOneWidget);
    expect(find.text('Konflikt gelöst'), findsOneWidget);
    crisisIcon = tester.widget<Icon>(
      find.descendant(
        of: find.byType(TensionCrisisPointCard),
        matching: find.byIcon(Icons.show_chart_rounded),
      ),
    );
    expect(crisisIcon.color, LogbookColors.purple);
    final deactivatedDiss = await tester.runAsync(
      () => database.loadDissociationEntryByMillis(
        occurredAt.millisecondsSinceEpoch,
        dayStartHour: 4,
      ),
    );
    expect(deactivatedDiss?.active, isFalse);
    expect(deactivatedDiss?.symptoms, 'Depersonalisation');

    // Editing General opens straight to Page 1 and Back returns to Chooser
    await tester.tap(find.text(l10n.editCrisisAnalysis(hourStr)));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('general_page_0')), findsOneWidget);
    await tester.tap(find.text(l10n.back));
    await tester.pumpAndSettle();
    expect(find.text(l10n.analysisTypeChooserTitle), findsOneWidget);
    Navigator.of(tester.element(find.text(l10n.analysisTypeChooserTitle))).pop();
    await tester.pumpAndSettle();

    // Delete hour via top trash button removes tension point and preserves General analysis
    await tester.tap(find.byKey(const ValueKey('delete_hour_points')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(TensionCrisisPointCard), findsNothing);
    expect(find.byKey(const ValueKey('delete_hour_points')), findsNothing);
    final preservedCrisis = await tester.runAsync(
      () => database.loadCrisisAnalysis('$dk-$cycleHour', dayStartHour: 4),
    );
    expect(preservedCrisis?.situation, 'Konflikt gelöst');
  });

  testWidgets(
      'TensionCurveScreen skips dissociation choice when disabled and respects Kurvensperre',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final pastDay = DateTime(2026, 11, 2);
    final dk = dayKeyFromDate(pastDay);
    final occurredAt = DateTime(2026, 11, 2, 9);
    await tester.runAsync(() async {
      await database.saveTensionPoint(
        dk,
        TensionPoint(hour: 5, tension: 8, loggedAt: occurredAt, occurredAt: occurredAt),
        dayStartHour: 4,
      );
      final diss = await database.activateDissociationPoint(
        dk,
        5,
        dayStartHour: 4,
        intensity: 8,
      );
      await database.saveDissociationEntry(
        diss.copyWith(symptoms: 'Tunnelblick', linkedHighTension: true),
      );
    });

    final hiddenConfig = LogbookConfig()
      ..showDissociationDiary = false
      ..curveLockMode = LogbookConfig.curveLockAllOff;
    await tester.pumpWidget(
      wrap(
        TensionCurveScreen(
          config: hiddenConfig,
          database: database,
          date: pastDay,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    expect(find.text(l10n.tensionLabel), findsOneWidget);
    expect(find.byType(DissociationPointCard), findsNothing);
    expect(find.byType(TensionCrisisPointCard), findsOneWidget);
    expect(find.text(l10n.curveLegendHighTension), findsNWidgets(2));
    expect(find.text(l10n.curveLegendDissociation), findsNothing);

    // Tapping analyze skips chooser when dissociation diary is disabled (and Page 1 has no Back)
    await tester.tap(find.text(l10n.analyzeCrisisPoint('09:00')));
    await tester.pumpAndSettle();
    expect(find.text(l10n.analysisTypeChooserTitle), findsNothing);
    expect(find.byKey(const ValueKey('general_page_0')), findsOneWidget);
    expect(find.text(l10n.back), findsNothing);
    Navigator.of(tester.element(find.byKey(const ValueKey('general_page_0'))))
        .pop();
    await tester.pumpAndSettle();

    // Enable diary + curveLockAllOn on past day -> DissociationPointCard button is locked
    final lockedConfig = LogbookConfig()
      ..showDissociationDiary = true
      ..curveLockMode = LogbookConfig.curveLockAllOn;
    await tester.pumpWidget(
      wrap(
        TensionCurveScreen(
          config: lockedConfig,
          database: database,
          date: pastDay,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(DissociationPointCard), findsOneWidget);
    final cardButton = tester.widget<OutlinedButton>(
      find.descendant(
        of: find.byType(DissociationPointCard),
        matching: find.byType(OutlinedButton),
      ),
    );
    expect(cardButton.onPressed, isNull);
  });

  testWidgets(
      'showDissociationAnalysisSheet 5 tabs reuse curve intensity and enable helpfulness after Skills text',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    const dk = 20261110;
    final occurredAt = DateTime(2026, 11, 10, 12);
    final initial = DissociationEntry(
      dayKey: dk,
      hour: 8,
      occurredAt: occurredAt,
      linkedHighTension: true,
      intensity: 7,
    );
    await tester.runAsync(() => database.saveDissociationEntry(initial));

    await tester.pumpWidget(
      wrap(
        Builder(
          builder: (context) => Center(
            child: ElevatedButton(
              onPressed: () => showDissociationAnalysisSheet(
                context,
                database: database,
                entry: initial,
                hourLabel: '12:00',
                dayStartHour: 4,
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    expect(find.text(l10n.dissociationTrigger('12:00')), findsOneWidget);
    expect(find.text('Intensität (1–10)'), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('dissociation_symptoms')),
      'Derealisation',
    );
    await tester.tap(find.text(l10n.continueAction));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('dissociation_triggers')),
      'Streit',
    );
    await tester.tap(find.text(l10n.continueAction));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('dissociation_vulnerability')),
      'Müdigkeit',
    );
    await tester.enterText(
      find.byKey(const ValueKey('dissociation_early_warnings')),
      'Tunnelblick',
    );
    await tester.tap(find.text(l10n.continueAction));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.check_rounded));
    await tester.pump();
    await tester.enterText(
      find.byKey(const ValueKey('dissociation_skills_tried')),
      'Atemübung',
    );
    await tester.pump();
    await tester.tap(find.byIcon(Icons.check_rounded));
    await tester.pump();
    await tester.tap(find.text(l10n.continueAction));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('dissociation_consequences')),
      'Ruhiger geworden',
    );
    await tester.tap(find.text(l10n.finish));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final saved = await tester.runAsync(
      () => database.loadDissociationEntryByMillis(
        occurredAt.millisecondsSinceEpoch,
        dayStartHour: 4,
      ),
    );
    expect(saved, isNotNull);
    expect(saved!.symptoms, 'Derealisation');
    expect(saved.intensity, 7);
    expect(saved.linkedHighTension, isTrue);
    expect(saved.triggers, 'Streit');
    expect(saved.vulnerability, 'Müdigkeit');
    expect(saved.earlyWarnings, 'Tunnelblick');
    expect(saved.skillsTried, 'Atemübung');
    expect(saved.skillsHelpful, GoalStatus.achieved);
    expect(saved.consequences, 'Ruhiger geworden');
  });

  testWidgets(
      'ReviewScreen defaults dissociationSummary archived, renders it when unarchived with X/10 badge, and shows linked note in crisis summary',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    expect(
      ReviewBlockConfig.defaultLayout()
          .firstWhere((b) => b.id == ReviewBlockConfig.dissociationSummary)
          .archived,
      isTrue,
    );

    final monday = DateTime(2026, 11, 2);
    final tuesday = DateTime(2026, 11, 3);
    final dk = dayKeyFromDate(tuesday);
    final occ = DateTime(2026, 11, 3, 4).add(const Duration(hours: 6));
    await tester.runAsync(() async {
      await database.saveTensionPoint(
        dk,
        TensionPoint(hour: 6, tension: 8, loggedAt: occ, occurredAt: occ),
        dayStartHour: 4,
      );
      final entry = await database.activateDissociationPoint(
        dk,
        6,
        dayStartHour: 4,
        intensity: 9,
      );
      await database.saveDissociationEntry(
        entry.copyWith(
          symptoms: 'Review-Symptom',
          linkedHighTension: true,
        ),
      );
    });

    final cfg = LogbookConfig()..showDissociationDiary = true;
    cfg.reviewLayout
      ..clear()
      ..addAll([
        const ReviewBlockConfig(id: ReviewBlockConfig.crisisSummary),
        const ReviewBlockConfig(id: ReviewBlockConfig.dissociationSummary),
      ]);

    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: cfg,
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
    expect(find.byType(ReviewCrisisSummaryCard), findsOneWidget);
    expect(find.text('8/10'), findsOneWidget);
    expect(find.text(l10n.seeDissociationDiary), findsOneWidget);
    expect(find.byType(ReviewDissociationSummaryCard), findsOneWidget);
    expect(find.textContaining('Review-Symptom'), findsOneWidget);
    expect(find.text('9/10'), findsOneWidget);

    cfg.showDissociationDiary = false;
    await tester.pumpWidget(
      wrap(
        ReviewScreen(
          database: database,
          config: cfg,
          date: monday,
          onDateChanged: (_) {},
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ReviewDissociationSummaryCard), findsNothing);
    expect(find.text(l10n.seeDissociationDiary), findsNothing);
  });

  test(
      'LogbookPdfReport adds Dissoziationstagebuch page only for active entries when enabled and handles linked high tension',
      () async {
    final monday = DateTime(2026, 11, 2);
    final dk = dayKeyFromDate(monday);
    final occurred = DateTime(2026, 11, 2, 10);
    final entry = DissociationEntry(
      dayKey: dk,
      hour: 6,
      occurredAt: occurred,
      linkedHighTension: true,
      symptoms: 'Tunnelblick',
      intensity: 7,
      vulnerability: 'Schlafmangel',
      triggers: 'Stress',
      earlyWarnings: 'Taubheit',
      consequences: 'Pause gemacht',
      skillsTried: 'Kaltes Wasser',
      skillsHelpful: GoalStatus.achieved,
    );
    final pointsByWeekday = {
      1: [
        TensionPoint(
          hour: 6,
          tension: 9,
          loggedAt: occurred,
          occurredAt: occurred,
        ),
      ],
    };

    final withPage = await LogbookPdfReport.buildWeeklyReportBytes(
      config: LogbookConfig()..showDissociationDiary = true,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
      dissociationEntries: [entry],
      weekMonday: monday,
      l10n: AppLocalizationsDe(),
    );

    final withInactiveOnly = await LogbookPdfReport.buildWeeklyReportBytes(
      config: LogbookConfig()..showDissociationDiary = true,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
      dissociationEntries: [entry.copyWith(active: false)],
      weekMonday: monday,
      l10n: AppLocalizationsDe(),
    );

    final withoutSetting = await LogbookPdfReport.buildWeeklyReportBytes(
      config: LogbookConfig()..showDissociationDiary = false,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
      dissociationEntries: [entry],
      weekMonday: monday,
      l10n: AppLocalizationsDe(),
    );

    final withoutEntries = await LogbookPdfReport.buildWeeklyReportBytes(
      config: LogbookConfig()..showDissociationDiary = true,
      pointsByWeekday: pointsByWeekday,
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
      dissociationEntries: const [],
      weekMonday: monday,
      l10n: AppLocalizationsDe(),
    );

    expect(withPage.length, greaterThan(withoutSetting.length));
    expect(withPage.length, greaterThan(withoutEntries.length));
    expect(withInactiveOnly.length, equals(withoutEntries.length));
    expect(withoutSetting.length, equals(withoutEntries.length));
  });

  testWidgets(
      'WeekSelector jumpToToday and right-arrow select today instead of Monday',
      (tester) async {
    final today = currentCycleDate(4);
    final pastDate = today.subtract(const Duration(days: 7));
    DateTime? selected;

    await tester.pumpWidget(
      wrap(
        WeekSelector(
          date: pastDate,
          dayStartHour: 4,
          onChanged: (d) => selected = d,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    await tester.tap(find.text(l10n.jumpToToday));
    await tester.pump();
    expect(selected, today);

    selected = null;
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pump();
    expect(selected, today);
  });

  testWidgets(
      'Curve inline settings show tension dot-number toggle and dissociation diary toggle without dissociation dot-number toggle',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: LogbookHome(database: database, promptSetupIfNeeded: false),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();
    // Curve tab is default; open its inline settings
    await tester.tap(find.byTooltip(l10n.navSetup).first);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('toggle_tension_dot_numbers')),
      200,
    );
    expect(
      find.byKey(const ValueKey('toggle_tension_dot_numbers')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('toggle_dissociation_dot_numbers')),
      findsNothing,
    );

    // Toggle tension dot numbers off and verify DB persistence
    await tester.tap(find.byKey(const ValueKey('toggle_tension_dot_numbers')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    var saved = await tester.runAsync(() => database.loadConfig());
    expect(saved!.showTensionDotNumbers, isFalse);

    // Dissociation diary toggle now lives in Global Settings
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('toggle_dissociation_diary')),
      200,
    );
    expect(
      find.byKey(const ValueKey('toggle_dissociation_diary')),
      findsOneWidget,
    );
    expect(find.text(l10n.showDissociationDiarySubtitle), findsOneWidget);

    // Disable dissociation diary and verify DB persistence
    await tester.tap(find.byKey(const ValueKey('toggle_dissociation_diary')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    saved = await tester.runAsync(() => database.loadConfig());
    expect(saved!.showDissociationDiary, isFalse);
  });

  testWidgets(
      'showUnifiedCrisisAnalysisSheet clears bottom system navigation SafeArea padding',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    const dk = 20261110;
    final occurredAt = DateTime(2026, 11, 10, 12);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(400, 700),
          padding: EdgeInsets.only(bottom: 48),
          viewPadding: EdgeInsets.only(bottom: 48),
        ),
        child: MaterialApp(
          locale: const Locale('de'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () => showUnifiedCrisisAnalysisSheet(
                  context,
                  database: database,
                  crisisKey: '$dk-8',
                  dayKey: dk,
                  hour: 8,
                  tension: 8,
                  occurredAt: occurredAt,
                  hourLabel: '12:00',
                  dayStartHour: 4,
                  enableDissociationChoice: true,
                ),
                child: const Text('OpenUnified'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('OpenUnified'));
    await tester.pumpAndSettle();

    final bottomOptionRect = tester.getRect(
      find.byKey(const ValueKey('choose_analysis_dissociation')),
    );
    // 700 screen height - 48 Android nav bar padding - padLarge (20) = 632 max bottom
    expect(bottomOptionRect.bottom, lessThanOrEqualTo(700 - 48));
  });

  testWidgets(
      'LogbookHome system Back closes inline settings first, then requires double back to exit',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    var poppedApp = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemNavigator.pop') {
        poppedApp = true;
      }
      return null;
    });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: LogbookHome(database: database, promptSetupIfNeeded: false),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsDe();

    // Open inline settings on the default Curve tab
    await tester.tap(find.byTooltip(l10n.navSetup).first);
    await tester.pumpAndSettle();
    expect(find.text(l10n.globalSettingsTitle), findsOneWidget);

    // 1. Back closes inline settings and returns to regular tab
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(l10n.globalSettingsTitle), findsNothing);
    expect(find.text(l10n.pressBackAgainToExit), findsNothing);
    expect(poppedApp, isFalse);

    // 2. Back on regular tab shows toast/snackbar warning
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text(l10n.pressBackAgainToExit), findsOneWidget);
    expect(poppedApp, isFalse);

    // 3. Second Back within 2s exits the app
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(poppedApp, isTrue);
  });
}
