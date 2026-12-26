import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/app/theme/logbook_theme.dart';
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

  Widget buildTestableWidget({
    required Widget child,
    Locale locale = const Locale('de'),
    ThemeData? theme,
  }) {
    return MaterialApp(
      locale: locale,
      theme: theme ?? buildLogbookTheme(),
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

  group('LogbookThemeType and LogbookPalette', () {
    test('fromString parses all theme names and defaults to systemMaterialYou', () {
      expect(
        LogbookThemeType.fromString('system_regular'),
        LogbookThemeType.systemRegular,
      );
      expect(
        LogbookThemeType.fromString('system'),
        LogbookThemeType.systemRegular,
      );
      expect(
        LogbookThemeType.fromString('follow_system_regular'),
        LogbookThemeType.systemRegular,
      );
      expect(
        LogbookThemeType.fromString('system_material_you'),
        LogbookThemeType.systemMaterialYou,
      );
      expect(
        LogbookThemeType.fromString('material_you_system'),
        LogbookThemeType.systemMaterialYou,
      );
      expect(
        LogbookThemeType.fromString('follow_system_material_you'),
        LogbookThemeType.systemMaterialYou,
      );
      expect(LogbookThemeType.fromString('dark'), LogbookThemeType.dark);
      expect(LogbookThemeType.fromString('light'), LogbookThemeType.light);
      expect(
        LogbookThemeType.fromString('material_you_light'),
        LogbookThemeType.materialYouLight,
      );
      expect(
        LogbookThemeType.fromString('materialYouLight'),
        LogbookThemeType.materialYouLight,
      );
      expect(
        LogbookThemeType.fromString('material_you_dark'),
        LogbookThemeType.materialYouDark,
      );
      expect(
        LogbookThemeType.fromString('materialYouDark'),
        LogbookThemeType.materialYouDark,
      );
      expect(
        LogbookThemeType.fromString('unknown'),
        LogbookThemeType.systemMaterialYou,
      );
      expect(
        LogbookThemeType.fromString(null),
        LogbookThemeType.systemMaterialYou,
      );
    });

    test('storageValue matches expected persistence strings', () {
      expect(LogbookThemeType.systemRegular.storageValue, 'system_regular');
      expect(
        LogbookThemeType.systemMaterialYou.storageValue,
        'system_material_you',
      );
      expect(LogbookThemeType.dark.storageValue, 'dark');
      expect(LogbookThemeType.light.storageValue, 'light');
      expect(
        LogbookThemeType.materialYouLight.storageValue,
        'material_you_light',
      );
      expect(
        LogbookThemeType.materialYouDark.storageValue,
        'material_you_dark',
      );
    });

    test('themeMode maps correctly to Flutter ThemeMode', () {
      expect(LogbookThemeType.systemRegular.themeMode, ThemeMode.system);
      expect(LogbookThemeType.systemMaterialYou.themeMode, ThemeMode.system);
      expect(LogbookThemeType.light.themeMode, ThemeMode.light);
      expect(LogbookThemeType.materialYouLight.themeMode, ThemeMode.light);
      expect(LogbookThemeType.dark.themeMode, ThemeMode.dark);
      expect(LogbookThemeType.materialYouDark.themeMode, ThemeMode.dark);
    });

    test('resolve maps system themes based on brightness', () {
      expect(
        LogbookThemeType.systemRegular.resolve(Brightness.dark),
        LogbookThemeType.dark,
      );
      expect(
        LogbookThemeType.systemRegular.resolve(Brightness.light),
        LogbookThemeType.light,
      );
      expect(
        LogbookThemeType.systemMaterialYou.resolve(Brightness.dark),
        LogbookThemeType.materialYouDark,
      );
      expect(
        LogbookThemeType.systemMaterialYou.resolve(Brightness.light),
        LogbookThemeType.materialYouLight,
      );
      expect(
        LogbookThemeType.dark.resolve(Brightness.light),
        LogbookThemeType.dark,
      );
      expect(
        LogbookThemeType.light.resolve(Brightness.dark),
        LogbookThemeType.light,
      );
    });

    test('dark palette has correct brightness and colors', () {
      final palette = LogbookPalette.dark;
      expect(palette.brightness, Brightness.dark);
      expect(palette.ink, const Color(0xFF071C24));
      expect(palette.deepTeal, const Color(0xFF0B3037));
      expect(palette.aqua, const Color(0xFF7DE2D1));
    });

    test('light palette has correct brightness and colors', () {
      final palette = LogbookPalette.light;
      expect(palette.brightness, Brightness.light);
      expect(palette.ink, const Color(0xFFF1F6F6));
      expect(palette.deepTeal, const Color(0xFFFFFFFF));
      expect(palette.aqua, const Color(0xFF00756A));
    });

    test('material you light uses dynamic color when provided', () {
      const dynamicScheme = ColorScheme.light(
        primary: Color(0xFF123456),
        surface: Color(0xFFABCDEF),
      );
      final palette = LogbookPalette.materialYouLight(dynamicScheme);
      expect(palette.brightness, Brightness.light);
      expect(palette.aqua, dynamicScheme.primary);
      expect(palette.ink, dynamicScheme.surface);
    });

    test('material you dark uses dynamic color when provided', () {
      const dynamicScheme = ColorScheme.dark(
        primary: Color(0xFF654321),
        surface: Color(0xFF1A1A1A),
      );
      final palette = LogbookPalette.materialYouDark(dynamicScheme);
      expect(palette.brightness, Brightness.dark);
      expect(palette.aqua, dynamicScheme.primary);
      expect(palette.ink, dynamicScheme.surface);
    });

    test('forTheme resolves system themes according to brightness', () {
      final regDark = LogbookPalette.forTheme(
        LogbookThemeType.systemRegular,
        brightness: Brightness.dark,
      );
      expect(regDark.brightness, Brightness.dark);
      expect(regDark.ink, const Color(0xFF071C24));

      final regLight = LogbookPalette.forTheme(
        LogbookThemeType.systemRegular,
        brightness: Brightness.light,
      );
      expect(regLight.brightness, Brightness.light);
      expect(regLight.ink, const Color(0xFFF1F6F6));

      const dynamicSchemeLight = ColorScheme.light(
        primary: Color(0xFF112233),
        surface: Color(0xFFE0E0E0),
      );
      const dynamicSchemeDark = ColorScheme.dark(
        primary: Color(0xFF445566),
        surface: Color(0xFF202020),
      );

      final myDark = LogbookPalette.forTheme(
        LogbookThemeType.systemMaterialYou,
        brightness: Brightness.dark,
        dynamicDark: dynamicSchemeDark,
      );
      expect(myDark.brightness, Brightness.dark);
      expect(myDark.aqua, const Color(0xFF445566));

      final myLight = LogbookPalette.forTheme(
        LogbookThemeType.systemMaterialYou,
        brightness: Brightness.light,
        dynamicLight: dynamicSchemeLight,
      );
      expect(myLight.brightness, Brightness.light);
      expect(myLight.aqua, const Color(0xFF112233));
    });

    test('buildLogbookTheme configures LogbookColors and ThemeData', () {
      final darkTheme = buildLogbookTheme(type: LogbookThemeType.dark);
      expect(darkTheme.brightness, Brightness.dark);
      expect(LogbookColors.brightness, Brightness.dark);
      expect(LogbookColors.ink, const Color(0xFF071C24));

      final lightTheme = buildLogbookTheme(type: LogbookThemeType.light);
      expect(lightTheme.brightness, Brightness.light);
      expect(LogbookColors.brightness, Brightness.light);
      expect(LogbookColors.ink, const Color(0xFFF1F6F6));
      expect(LogbookColors.deepTeal, const Color(0xFFFFFFFF));
    });
  });

  group('Theme database persistence', () {
    test('database saves and loads themeMode', () async {
      final config = LogbookConfig()..themeMode = 'system_regular';
      await database.saveConfig(config);

      final loaded = await database.loadConfig();
      expect(loaded.themeMode, 'system_regular');
    });

    test('snapshot export and restore preserves themeMode', () async {
      final config = LogbookConfig()..themeMode = 'system_material_you';
      await database.saveConfig(config);

      final snapshot = await database.exportSnapshot();
      expect((snapshot['config'] as Map)['themeMode'], 'system_material_you');

      final newDb = LogbookDatabase(NativeDatabase.memory());
      await newDb.restoreSnapshot(snapshot);
      final loaded = await newDb.loadConfig();
      expect(loaded.themeMode, 'system_material_you');
      await newDb.close();
    });
  });

  group('LogbookHome Theme Settings UI', () {
    testWidgets('inline settings theme icons cycle mode and toggle Material You', (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      String? changedTheme;

      await tester.pumpWidget(
        buildTestableWidget(
          child: LogbookHome(
            database: database,
            promptSetupIfNeeded: false,
            onThemeChanged: (val) => changedTheme = val,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open inline Settings box
      await tester.tap(find.byIcon(Icons.tune_rounded));
      await tester.pumpAndSettle();

      // Default is system_material_you (brightness_auto_rounded + palette_rounded)
      expect(find.byIcon(Icons.brightness_auto_rounded), findsOneWidget);
      expect(find.byIcon(Icons.palette_rounded), findsOneWidget);

      // Cycle system -> dark -> light (preserving Material You)
      await tester.tap(find.byIcon(Icons.brightness_auto_rounded));
      await tester.pumpAndSettle();
      expect(changedTheme, 'material_you_dark');
      expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.dark_mode_rounded));
      await tester.pumpAndSettle();
      expect(changedTheme, 'material_you_light');
      expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);

      // Toggle Material You off -> light
      await tester.tap(find.byIcon(Icons.palette_rounded));
      await tester.pumpAndSettle();
      expect(changedTheme, 'light');
      expect(find.byIcon(Icons.palette_outlined), findsOneWidget);

      // Verify persisted in database
      final savedConfig = await database.loadConfig();
      expect(savedConfig.themeMode, 'light');
    });

    testWidgets('system theme autoswitches between light and dark according to platform brightness', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      final themeType = LogbookThemeType.systemRegular;
      final lightTheme = buildLogbookTheme(
        type: themeType.resolve(Brightness.light),
        brightness: Brightness.light,
        updateStaticPalette: false,
      );
      final darkTheme = buildLogbookTheme(
        type: themeType.resolve(Brightness.dark),
        brightness: Brightness.dark,
        updateStaticPalette: false,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeType.themeMode,
          builder: (context, child) {
            final brightness = Theme.of(context).brightness;
            final effectiveType = themeType.resolve(brightness);
            final palette = LogbookPalette.forTheme(
              effectiveType,
              brightness: brightness,
            );
            LogbookColors.setPalette(palette);
            return child ?? const SizedBox.shrink();
          },
          home: Builder(
            builder: (context) {
              return Scaffold(
                body: Container(
                  color: LogbookColors.ink,
                  child: Text(
                    Theme.of(context).brightness == Brightness.dark
                        ? 'DARK_MODE'
                        : 'LIGHT_MODE',
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('LIGHT_MODE'), findsOneWidget);
      expect(LogbookColors.ink, LogbookPalette.light.ink);
      expect(LogbookColors.brightness, Brightness.light);

      // Now switch platform brightness to dark
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      await tester.pumpAndSettle();

      expect(find.text('DARK_MODE'), findsOneWidget);
      expect(LogbookColors.ink, LogbookPalette.dark.ink);
      expect(LogbookColors.brightness, Brightness.dark);
    });
  });
}
