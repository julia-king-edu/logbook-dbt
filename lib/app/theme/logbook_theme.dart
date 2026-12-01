import 'package:flutter/material.dart';

export 'app_dimensions.dart';

enum LogbookThemeType {
  systemRegular,
  systemMaterialYou,
  dark,
  light,
  materialYouLight,
  materialYouDark;

  static LogbookThemeType fromString(String? value) {
    return switch (value) {
      'system_regular' || 'system' || 'follow_system_regular' =>
        LogbookThemeType.systemRegular,
      'system_material_you' ||
      'material_you_system' ||
      'follow_system_material_you' =>
        LogbookThemeType.systemMaterialYou,
      'light' => LogbookThemeType.light,
      'material_you_light' || 'materialYouLight' =>
        LogbookThemeType.materialYouLight,
      'material_you_dark' || 'materialYouDark' =>
        LogbookThemeType.materialYouDark,
      'dark' => LogbookThemeType.dark,
      _ => LogbookThemeType.systemMaterialYou,
    };
  }

  String get storageValue => switch (this) {
    LogbookThemeType.systemRegular => 'system_regular',
    LogbookThemeType.systemMaterialYou => 'system_material_you',
    LogbookThemeType.light => 'light',
    LogbookThemeType.materialYouLight => 'material_you_light',
    LogbookThemeType.materialYouDark => 'material_you_dark',
    LogbookThemeType.dark => 'dark',
  };

  ThemeMode get themeMode => switch (this) {
    LogbookThemeType.systemRegular ||
    LogbookThemeType.systemMaterialYou =>
      ThemeMode.system,
    LogbookThemeType.light || LogbookThemeType.materialYouLight =>
      ThemeMode.light,
    LogbookThemeType.dark || LogbookThemeType.materialYouDark =>
      ThemeMode.dark,
  };

  LogbookThemeType resolve(Brightness brightness) {
    return switch (this) {
      LogbookThemeType.systemRegular =>
        brightness == Brightness.dark
            ? LogbookThemeType.dark
            : LogbookThemeType.light,
      LogbookThemeType.systemMaterialYou =>
        brightness == Brightness.dark
            ? LogbookThemeType.materialYouDark
            : LogbookThemeType.materialYouLight,
      _ => this,
    };
  }
}

class LogbookPalette extends ThemeExtension<LogbookPalette> {
  const LogbookPalette({
    required this.ink,
    required this.deepTeal,
    required this.panel,
    required this.panelLight,
    required this.aqua,
    required this.positiveGreen,
    required this.mint,
    required this.amber,
    required this.coral,
    required this.muted,
    required this.brightness,
  });

  final Color ink;
  final Color deepTeal;
  final Color panel;
  final Color panelLight;
  final Color aqua;
  final Color positiveGreen;
  final Color mint;
  final Color amber;
  final Color coral;
  final Color muted;
  final Brightness brightness;

  static const dark = LogbookPalette(
    ink: Color(0xFF071C24),
    deepTeal: Color(0xFF0B3037),
    panel: Color(0xFF103E43),
    panelLight: Color(0xFF164C4D),
    aqua: Color(0xFF7DE2D1),
    positiveGreen: Color(0xFF76C893),
    mint: Color(0xFFB8F3DE),
    amber: Color(0xFFFFC56B),
    coral: Color(0xFFFF7B72),
    muted: Color(0xFF9AB7B6),
    brightness: Brightness.dark,
  );

  static const light = LogbookPalette(
    ink: Color(0xFFF1F6F6),
    deepTeal: Color(0xFFFFFFFF),
    panel: Color(0xFFE4EFEF),
    panelLight: Color(0xFFCCE0DF),
    aqua: Color(0xFF00756A),
    positiveGreen: Color(0xFF2E7D32),
    mint: Color(0xFF004D40),
    amber: Color(0xFFD97706),
    coral: Color(0xFFD32F2F),
    muted: Color(0xFF5A7574),
    brightness: Brightness.light,
  );

  static LogbookPalette materialYouLight(ColorScheme? dynamicLight) {
    final scheme =
        dynamicLight ??
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF006A60),
          brightness: Brightness.light,
        );
    return LogbookPalette(
      ink: scheme.surface,
      deepTeal: scheme.surfaceContainer,
      panel: scheme.surfaceContainerHigh,
      panelLight: scheme.outlineVariant,
      aqua: scheme.primary,
      positiveGreen: const Color(0xFF2E7D32),
      mint: scheme.onSurface,
      amber: const Color(0xFFD97706),
      coral: scheme.error,
      muted: scheme.onSurfaceVariant,
      brightness: Brightness.light,
    );
  }

  static LogbookPalette materialYouDark(ColorScheme? dynamicDark) {
    final scheme =
        dynamicDark ??
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF006A60),
          brightness: Brightness.dark,
        );
    return LogbookPalette(
      ink: scheme.surface,
      deepTeal: scheme.surfaceContainer,
      panel: scheme.surfaceContainerHigh,
      panelLight: scheme.outlineVariant,
      aqua: scheme.primary,
      positiveGreen: const Color(0xFF81C784),
      mint: scheme.onSurface,
      amber: const Color(0xFFFFB74D),
      coral: scheme.error,
      muted: scheme.onSurfaceVariant,
      brightness: Brightness.dark,
    );
  }

  static LogbookPalette forTheme(
    LogbookThemeType type, {
    ColorScheme? dynamicLight,
    ColorScheme? dynamicDark,
    Brightness brightness = Brightness.dark,
  }) {
    final resolved = type.resolve(brightness);
    return switch (resolved) {
      LogbookThemeType.dark => dark,
      LogbookThemeType.light => light,
      LogbookThemeType.materialYouLight => materialYouLight(dynamicLight),
      LogbookThemeType.materialYouDark => materialYouDark(dynamicDark),
      _ => dark,
    };
  }

  ColorScheme toColorScheme() {
    return ColorScheme.fromSeed(
      seedColor: aqua,
      brightness: brightness,
      surface: ink,
    );
  }

  @override
  LogbookPalette copyWith({
    Color? ink,
    Color? deepTeal,
    Color? panel,
    Color? panelLight,
    Color? aqua,
    Color? positiveGreen,
    Color? mint,
    Color? amber,
    Color? coral,
    Color? muted,
    Brightness? brightness,
  }) {
    return LogbookPalette(
      ink: ink ?? this.ink,
      deepTeal: deepTeal ?? this.deepTeal,
      panel: panel ?? this.panel,
      panelLight: panelLight ?? this.panelLight,
      aqua: aqua ?? this.aqua,
      positiveGreen: positiveGreen ?? this.positiveGreen,
      mint: mint ?? this.mint,
      amber: amber ?? this.amber,
      coral: coral ?? this.coral,
      muted: muted ?? this.muted,
      brightness: brightness ?? this.brightness,
    );
  }

  @override
  LogbookPalette lerp(covariant ThemeExtension<LogbookPalette>? other, double t) {
    if (other is! LogbookPalette) return this;
    return LogbookPalette(
      ink: Color.lerp(ink, other.ink, t) ?? ink,
      deepTeal: Color.lerp(deepTeal, other.deepTeal, t) ?? deepTeal,
      panel: Color.lerp(panel, other.panel, t) ?? panel,
      panelLight: Color.lerp(panelLight, other.panelLight, t) ?? panelLight,
      aqua: Color.lerp(aqua, other.aqua, t) ?? aqua,
      positiveGreen:
          Color.lerp(positiveGreen, other.positiveGreen, t) ?? positiveGreen,
      mint: Color.lerp(mint, other.mint, t) ?? mint,
      amber: Color.lerp(amber, other.amber, t) ?? amber,
      coral: Color.lerp(coral, other.coral, t) ?? coral,
      muted: Color.lerp(muted, other.muted, t) ?? muted,
      brightness: t < 0.5 ? brightness : other.brightness,
    );
  }
}

abstract final class LogbookColors {
  static LogbookPalette _current = LogbookPalette.dark;

  static void setPalette(LogbookPalette palette) {
    _current = palette;
  }

  static LogbookPalette of(BuildContext context) =>
      Theme.of(context).extension<LogbookPalette>() ?? _current;

  static LogbookPalette get current => _current;

  static Color get ink => _current.ink;
  static Color get deepTeal => _current.deepTeal;
  static Color get panel => _current.panel;
  static Color get panelLight => _current.panelLight;
  static Color get lockedFieldFill => _current.brightness == Brightness.light
      ? Color.lerp(_current.panel, Colors.black, 0.06)!
      : _current.panel;
  static Color get aqua => _current.aqua;
  static Color get positiveGreen => _current.positiveGreen;
  static Color get mint => _current.mint;
  static Color get amber => _current.amber;
  static Color get coral => _current.coral;
  static Color get muted => _current.muted;
  static Brightness get brightness => _current.brightness;
}

ThemeData buildLogbookTheme({
  LogbookThemeType type = LogbookThemeType.dark,
  Brightness? brightness,
  ColorScheme? dynamicLight,
  ColorScheme? dynamicDark,
  bool updateStaticPalette = true,
}) {
  final targetBrightness = brightness ??
      (type == LogbookThemeType.light || type == LogbookThemeType.materialYouLight
          ? Brightness.light
          : Brightness.dark);
  final resolved = type.resolve(targetBrightness);
  final palette = LogbookPalette.forTheme(
    resolved,
    dynamicLight: dynamicLight,
    dynamicDark: dynamicDark,
    brightness: targetBrightness,
  );
  if (updateStaticPalette) {
    LogbookColors.setPalette(palette);
  }

  final colorScheme = palette.toColorScheme();

  return ThemeData(
    brightness: palette.brightness,
    scaffoldBackgroundColor: palette.ink,
    dividerColor: Colors.transparent,
    expansionTileTheme: const ExpansionTileThemeData(
      shape: Border(),
      collapsedShape: Border(),
    ),
    colorScheme: colorScheme,
    fontFamily: 'Avenir',
    useMaterial3: true,
    extensions: <ThemeExtension<dynamic>>[palette],
    cardTheme: CardThemeData(
      color: palette.deepTeal,
      elevation: 0,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: palette.deepTeal,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: palette.ink,
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: palette.muted.withValues(alpha: kHintTextOpacity),
        fontStyle: FontStyle.italic,
      ),
    ),
  );
}

const double kLockedControlOpacity = 0.5;
const double kLockedTextOpacity = 1.0;
const double kHintTextOpacity = 0.6;

/// Softly dims interactive controls when [enabled] is true.
Widget wrapLockedOpacity({
  required bool enabled,
  required Widget child,
  double opacity = kLockedControlOpacity,
}) =>
    enabled ? Opacity(opacity: opacity, child: child) : child;

/// Softly dims locked text fields independently from controls.
Widget wrapLockedTextOpacity({
  required bool enabled,
  required Widget child,
  double opacity = kLockedTextOpacity,
}) =>
    enabled ? Opacity(opacity: opacity, child: child) : child;
