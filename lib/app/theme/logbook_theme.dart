import 'package:flutter/material.dart';

export 'app_dimensions.dart';

abstract final class LogbookColors {
  static const ink = Color(0xFF071C24);
  static const deepTeal = Color(0xFF0B3037);
  static const panel = Color(0xFF103E43);
  static const panelLight = Color(0xFF164C4D);
  static const aqua = Color(0xFF7DE2D1);
  static const positiveGreen = Color(0xFF76C893);
  static const mint = Color(0xFFB8F3DE);
  static const amber = Color(0xFFFFC56B);
  static const coral = Color(0xFFFF7B72);
  static const muted = Color(0xFF9AB7B6);
}

ThemeData buildLogbookTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: LogbookColors.ink,
    dividerColor: Colors.transparent,
    expansionTileTheme: const ExpansionTileThemeData(
      shape: Border(),
      collapsedShape: Border(),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: LogbookColors.aqua,
      brightness: Brightness.dark,
    ),
    fontFamily: 'Avenir',
    useMaterial3: true,
  );
}
