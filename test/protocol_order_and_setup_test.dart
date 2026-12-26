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
      'Welcome setup screen appears on launch and persists completion',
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

    expect(
      find.byKey(const ValueKey('initial_setup_dialog')),
      findsOneWidget,
    );
    expect(find.text('Got it'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('setup_finish_button')));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('initial_setup_dialog')), findsNothing);

    final saved = await tester.runAsync(() => database.loadConfig());
    expect(saved!.setupCompleted, isTrue);
    expect(saved.targetBehaviors, ['Self-harm']);
    expect(saved.skills, ['Thought stopping']);
  });
}
