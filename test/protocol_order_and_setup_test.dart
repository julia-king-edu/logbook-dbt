import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/core/models/logbook_config.dart';
import 'package:logbook/features/home/logbook_home.dart';
import 'package:logbook/l10n/app_localizations.dart';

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

  test('LogbookDatabase persists logSectionOrder and setupCompleted', () async {
    final config = LogbookConfig()
      ..logSectionOrder[2] = 'dailyProtocol'
      ..logSectionOrder[3] = 'newWays'
      ..logSectionOrder[4] = 'problemBehavior'
      ..setupCompleted = true;
    await database.saveConfig(config);

    final loaded = await database.loadConfig();
    expect(loaded.logSectionOrder, [
      'whatHappened',
      'symptoms',
      'dailyProtocol',
      'newWays',
      'problemBehavior',
    ]);
    expect(loaded.setupCompleted, isTrue);
  });

  testWidgets(
      'Setup wizard appears on launch, localizes English defaults, and persists choices',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      buildApp(LogbookHome(database: database), locale: const Locale('en')),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    // Wizard opens automatically on first launch / post-update
    expect(
      find.byKey(const ValueKey('initial_setup_dialog')),
      findsOneWidget,
    );

    // Step 1: Enter name
    await tester.enterText(find.byKey(const ValueKey('setup_name_input')), 'Alex');
    await tester.tap(find.byKey(const ValueKey('setup_next_button')));
    await tester.pumpAndSettle();

    // Step 2: Turn dissociation off
    await tester.tap(find.byKey(const ValueKey('setup_dissociation_switch')));
    await tester.tap(find.byKey(const ValueKey('setup_next_button')));
    await tester.pumpAndSettle();

    // Step 3: Verify English default items are shown
    expect(find.text('Self-harm'), findsOneWidget);
    expect(find.text('Thought stopping'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('setup_next_button')));
    await tester.pumpAndSettle();

    // Step 4: Set trusted contact and finish
    await tester.enterText(
      find.byKey(const ValueKey('setup_trusted_input')),
      '123456',
    );
    await tester.tap(find.byKey(const ValueKey('setup_finish_button')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('initial_setup_dialog')), findsNothing);

    final saved = await tester.runAsync(() => database.loadConfig());
    expect(saved!.setupCompleted, isTrue);
    expect(saved.userName, 'Alex');
    expect(saved.showDissociationDiary, isFalse);
    expect(saved.targetBehaviors, ['Self-harm']);
    expect(saved.skills, ['Thought stopping']);
    expect(saved.trustedContactNumber, '123456');
  });
}
