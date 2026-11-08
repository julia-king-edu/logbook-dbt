import 'package:flutter/material.dart';

import '../core/database/logbook_database.dart';
import '../features/home/logbook_home.dart';
import '../features/notifications/local_check_in_service.dart';
import 'theme/logbook_theme.dart';

class LogbookApp extends StatefulWidget {
  const LogbookApp({super.key});

  @override
  State<LogbookApp> createState() => _LogbookAppState();
}

class _LogbookAppState extends State<LogbookApp> {
  late final Future<LogbookDatabase> database = openLogbookDatabase();

  @override
  void initState() {
    super.initState();
    LocalCheckInService.instance.initialize();
  }

  @override
  void dispose() {
    database.then((value) => value.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Logbook',
      theme: buildLogbookTheme(),
      home: FutureBuilder<LogbookDatabase>(
        future: database,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              ),
            );
          }
          return LogbookHome(database: snapshot.data!);
        },
      ),
    );
  }
}
