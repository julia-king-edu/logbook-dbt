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
    required super.child,
  });

  final String? languageCode;
  final ValueChanged<String?> setLanguageCode;

  static LogbookAppController of(BuildContext context) {
    final controller =
        context.dependOnInheritedWidgetOfExactType<LogbookAppController>();
    assert(controller != null, 'No LogbookAppController found in context');
    return controller!;
  }

  @override
  bool updateShouldNotify(LogbookAppController oldWidget) =>
      languageCode != oldWidget.languageCode;
}

class LogbookApp extends StatefulWidget {
  const LogbookApp({super.key});

  @override
  State<LogbookApp> createState() => _LogbookAppState();
}

class _LogbookAppState extends State<LogbookApp> {
  late final Future<LogbookDatabase> database = openLogbookDatabase();
  String? _languageCode;
  bool _initializedLanguage = false;

  @override
  void initState() {
    super.initState();
    LocalCheckInService.instance.initialize();
    _loadInitialLanguage();
  }

  Future<void> _loadInitialLanguage() async {
    final db = await database;
    final config = await db.loadConfig();
    if (mounted) {
      setState(() {
        _languageCode = config.languageCode;
        _initializedLanguage = true;
      });
    }
  }

  void _setLanguageCode(String? code) {
    setState(() {
      _languageCode = code;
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

    return LogbookAppController(
      languageCode: _languageCode,
      setLanguageCode: _setLanguageCode,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Logbook',
        theme: buildLogbookTheme(),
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
        home: FutureBuilder<LogbookDatabase>(
          future: database,
          builder: (context, snapshot) {
            if (!snapshot.hasData || !_initializedLanguage) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(color: LogbookColors.aqua),
                ),
              );
            }
            return LogbookHome(
              database: snapshot.data!,
              onLanguageChanged: _setLanguageCode,
            );
          },
        ),
      ),
    );
  }
}
