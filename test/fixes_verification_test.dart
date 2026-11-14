import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/crisis/crisis_safety_sheet.dart';
import 'package:logbook/features/reports/logbook_pdf_report.dart';
import 'package:logbook/features/skills/data/predefined_skills.dart';
import 'package:logbook/features/skills/models/skill_models.dart';
import 'package:logbook/features/skills/skills_screen.dart';
import 'package:logbook/features/skills/widgets/skill_guidance_sheet.dart';
import 'package:logbook/l10n/app_localizations.dart';

Widget _wrapWithApp(Widget child, {Locale locale = const Locale('en')}) {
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
  testWidgets('archiving a skill shows snackbar that disappears after 3s',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final db = LogbookDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final config = LogbookConfig();

    await tester.pumpWidget(
      _wrapWithApp(SkillsScreen(config: config, database: db)),
    );
    await tester.pumpAndSettle();

    final enabledArchiveButton = find.byWidgetPredicate(
      (w) =>
          w is IconButton &&
          w.icon is Icon &&
          (w.icon as Icon).icon == Icons.archive_outlined &&
          w.onPressed != null,
    );
    expect(enabledArchiveButton, findsWidgets);

    await tester.ensureVisible(enabledArchiveButton.first);
    await tester.tap(enabledArchiveButton.first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(SnackBar), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets(
      'sensory stimuli defaults to favorites, toggles show all, and updates favorites',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    var currentState = SkillLibraryState.initial();
    final sensorySkill = PredefinedSkills.findById('sensory_stimuli')!;

    await tester.pumpWidget(
      _wrapWithApp(
        Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showSkillGuidanceSheet(
              context,
              skill: sensorySkill,
              libraryState: currentState,
              onSave: (updated) async {
                currentState = updated;
              },
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    // Default: only favorites shown + Show all button visible
    final totalCount = PredefinedSkills.sensoryStimuliItems.length;
    expect(find.text('Show all ($totalCount)'), findsOneWidget);
    expect(
      find.byIcon(Icons.star_rounded),
      findsNWidgets(currentState.favoriteSenseItems.length),
    );
    expect(find.byIcon(Icons.star_border_rounded), findsNothing);

    // Tap Show all
    await tester.ensureVisible(find.text('Show all ($totalCount)'));
    await tester.tap(find.text('Show all ($totalCount)'));
    await tester.pumpAndSettle();
    expect(find.text('Show favorites only'), findsOneWidget);
    expect(find.byIcon(Icons.star_border_rounded), findsWidgets);

    // Favorite an unfavorited item
    final beforeFavCount = currentState.favoriteSenseItems.length;
    await tester.ensureVisible(find.byIcon(Icons.star_border_rounded).first);
    await tester.tap(find.byIcon(Icons.star_border_rounded).first);
    await tester.pumpAndSettle();
    expect(currentState.favoriteSenseItems.length, beforeFavCount + 1);

    // Unfavorite an item
    await tester.ensureVisible(find.byIcon(Icons.star_rounded).first);
    await tester.tap(find.byIcon(Icons.star_rounded).first);
    await tester.pumpAndSettle();
    expect(currentState.favoriteSenseItems.length, beforeFavCount);
  });

  test('LogbookConfig & DB persist trustedContactNumber and crisisHotlineNumber',
      () async {
    final config = LogbookConfig();
    expect(config.trustedContactNumber, '');
    expect(config.effectiveCrisisHotline('en'), '988');
    expect(config.effectiveCrisisHotline('de'), '116 123');

    config.trustedContactNumber = '+49 170 1234567';
    config.crisisHotlineNumber = '0800 111 0 222';
    expect(config.effectiveCrisisHotline('en'), '0800 111 0 222');

    final db = LogbookDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.saveConfig(config);

    final loaded = await db.loadConfig();
    expect(loaded.trustedContactNumber, '+49 170 1234567');
    expect(loaded.crisisHotlineNumber, '0800 111 0 222');

    final snapshot = await db.exportSnapshot();
    final db2 = LogbookDatabase(NativeDatabase.memory());
    addTearDown(db2.close);
    await db2.restoreSnapshot(snapshot);
    final restored = await db2.loadConfig();
    expect(restored.trustedContactNumber, '+49 170 1234567');
    expect(restored.crisisHotlineNumber, '0800 111 0 222');
  });

  testWidgets('CrisisContactButtons hides blank trusted contact and uses language default hotline',
      (tester) async {
    await tester.pumpWidget(
      _wrapWithApp(
        const CrisisContactButtons(
          trustedContactNumber: '',
          crisisHotlineNumber: '',
        ),
        locale: const Locale('de'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Vertrauensperson'), findsNothing);
    expect(find.textContaining('116 123'), findsOneWidget);
  });

  test('buildWeeklyReportBytes generates valid PDF bytes', () async {
    final bytes = await LogbookPdfReport.buildWeeklyReportBytes(
      config: LogbookConfig(),
      pointsByWeekday: const {},
      analysesByWeekday: const {},
      dailyLogsByWeekday: const {},
    );
    expect(bytes.length, greaterThan(100));
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
