import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/database/logbook_database.dart';
import '../features/home/logbook_home.dart';
import '../features/notifications/local_check_in_service.dart';
import '../l10n/app_localizations.dart';
import 'theme/logbook_theme.dart';

class LogbookAppController extends InheritedWidget {
  const LogbookAppController({
    super.key,
    required this.languageCode,
    required this.setLanguageCode,
    required this.themeMode,
    required this.setThemeMode,
    required super.child,
  });

  final String? languageCode;
  final ValueChanged<String?> setLanguageCode;
  final String themeMode;
  final ValueChanged<String> setThemeMode;

  static LogbookAppController of(BuildContext context) {
    final controller =
        context.dependOnInheritedWidgetOfExactType<LogbookAppController>();
    assert(controller != null, 'No LogbookAppController found in context');
    return controller!;
  }

  @override
  bool updateShouldNotify(LogbookAppController oldWidget) =>
      languageCode != oldWidget.languageCode ||
      themeMode != oldWidget.themeMode;
}

class LogbookApp extends StatefulWidget {
  const LogbookApp({super.key});

  @override
  State<LogbookApp> createState() => _LogbookAppState();
}

class _LogbookAppState extends State<LogbookApp> {
  late final Future<LogbookDatabase> database = openLogbookDatabase();
  String? _languageCode;
  String _themeMode = 'system_material_you';
  bool _initialized = false;
  bool _isFirstBoot = false;
  bool _didResolveInitialMaterialYou = false;

  @override
  void initState() {
    super.initState();
    LocalCheckInService.instance.initialize();
    _loadInitialSettings();
  }

  Future<void> _loadInitialSettings() async {
    final db = await database;
    final existingRow = await db.select(db.logbookSettings).getSingleOrNull();
    _isFirstBoot = existingRow == null;
    final config = await db.loadConfig();
    final langCode =
        config.languageCode ??
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    final l10n = await AppLocalizations.delegate.load(Locale(langCode));
    if (config.checkInTimes.isNotEmpty) {
      try {
        await LocalCheckInService.instance
            .scheduleDailyCheckIns(config.checkInTimes, l10n: l10n);
      } catch (_) {}
    }
    if (config.dailyGoalMorningTimes.isNotEmpty) {
      try {
        await LocalCheckInService.instance.scheduleDailyGoalReminders(
          morningTimes: config.dailyGoalMorningTimes,
          l10n: l10n,
        );
      } catch (_) {}
    }
    if (config.curveReminderTimes.isNotEmpty) {
      try {
        await LocalCheckInService.instance
            .scheduleCurveReminders(config.curveReminderTimes, l10n: l10n);
      } catch (_) {}
    }
    if (mounted) {
      setState(() {
        _languageCode = config.languageCode;
        _themeMode = config.themeMode;
        _initialized = true;
      });
    }
  }

  void _setLanguageCode(String? code) {
    setState(() {
      _languageCode = code;
    });
  }

  void _setThemeMode(String mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  void dispose() {
    database.then((value) => value.close());
    super.dispose();
  }

  Locale? _resolveLocale(String? code) {
    if (code == null || code == 'system') {
      return null;
    }
    return Locale(code);
  }

  @override
  Widget build(BuildContext context) {
    final targetLocale = _resolveLocale(_languageCode);

    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        final supportsMaterialYou =
            lightDynamic != null || darkDynamic != null;
        if (_initialized && _isFirstBoot && !_didResolveInitialMaterialYou) {
          _didResolveInitialMaterialYou = true;
          if (!supportsMaterialYou && _themeMode == 'system_material_you') {
            _themeMode = 'system_regular';
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              final db = await database;
              final config = await db.loadConfig();
              if (config.themeMode == 'system_material_you') {
                config.themeMode = 'system_regular';
                await db.saveConfig(config);
              }
            });
          }
        }
        final effectiveMode =
            (_isFirstBoot &&
                !supportsMaterialYou &&
                _themeMode == 'system_material_you')
            ? 'system_regular'
            : _themeMode;
        final themeType = LogbookThemeType.fromString(effectiveMode);

        final lightTheme = buildLogbookTheme(
          type: themeType.resolve(Brightness.light),
          brightness: Brightness.light,
          dynamicLight: lightDynamic,
          dynamicDark: darkDynamic,
          updateStaticPalette: false,
        );

        final darkTheme = buildLogbookTheme(
          type: themeType.resolve(Brightness.dark),
          brightness: Brightness.dark,
          dynamicLight: lightDynamic,
          dynamicDark: darkDynamic,
          updateStaticPalette: false,
        );

        final platformBrightness =
            WidgetsBinding.instance.platformDispatcher.platformBrightness;
        LogbookColors.setPalette(
          LogbookPalette.forTheme(
            themeType.resolve(platformBrightness),
            dynamicLight: lightDynamic,
            dynamicDark: darkDynamic,
            brightness: platformBrightness,
          ),
        );

        return LogbookAppController(
          languageCode: _languageCode,
          setLanguageCode: _setLanguageCode,
          themeMode: _themeMode,
          setThemeMode: _setThemeMode,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Logbook',
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeType.themeMode,
            locale: targetLocale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            localeResolutionCallback: (deviceLocale, supportedLocales) {
              if (deviceLocale != null && deviceLocale.languageCode == 'de') {
                return const Locale('de');
              }
              return const Locale('en');
            },
            builder: (context, child) {
              final brightness = Theme.of(context).brightness;
              final effectiveType = themeType.resolve(brightness);
              final palette = LogbookPalette.forTheme(
                effectiveType,
                dynamicLight: lightDynamic,
                dynamicDark: darkDynamic,
                brightness: brightness,
              );
              LogbookColors.setPalette(palette);
              return child ?? const SizedBox.shrink();
            },
            home: FutureBuilder<LogbookDatabase>(
              future: database,
              builder: (context, snapshot) {
                if (!snapshot.hasData || !_initialized) {
                  return Scaffold(
                    body: Center(
                      child: CircularProgressIndicator(color: LogbookColors.aqua),
                    ),
                  );
                }
                return LogbookHome(
                  database: snapshot.data!,
                  onLanguageChanged: _setLanguageCode,
                  onThemeChanged: _setThemeMode,
                );
              },
            ),
          ),
        );
      },
    );
  }
}
