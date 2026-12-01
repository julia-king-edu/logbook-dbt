import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../l10n/app_localizations.dart';

enum LogItemType { text, scale, toggle, number, entityGroup }

class LogItemConfig {
  const LogItemConfig({
    required this.id,
    required this.section,
    required this.type,
    this.titleKey = '',
    this.customTitle,
    this.min = 0,
    this.max = 5,
    this.unit = '',
    this.unitPrefix = false,
    this.numberMin,
    this.numberMax,
    this.numberSteps = const [],
    this.hintText = '',
    this.weeklyTitle = '',
    this.enabled = true,
    this.archived = false,
    this.interpretation = 'neutral',
    this.allowPartial = false,
    this.valueLabels = const {},
    this.valueColors = const {},
  });

  final String id;
  final String section;
  final LogItemType type;
  final String titleKey;
  final String? customTitle;
  final int min;
  final int max;
  final String unit;
  final bool unitPrefix;
  final int? numberMin;
  final int? numberMax;
  final List<int> numberSteps;
  final String hintText;
  final String weeklyTitle;
  final bool enabled;

  /// Formats a numeric value with its configured [unit] and [unitPrefix] rule.
  String formatNumberValue(Object? val) {
    final raw = val?.toString() ?? '';
    final trimmedUnit = unit.trim();
    if (raw.isEmpty || trimmedUnit.isEmpty) return raw;
    if (unitPrefix) {
      return trimmedUnit.length > 1 ? '$trimmedUnit $raw' : '$trimmedUnit$raw';
    }
    return trimmedUnit.length > 1 ? '$raw $trimmedUnit' : '$raw$trimmedUnit';
  }
  final bool archived;
  final String interpretation; // 'positive', 'negative', 'neutral', 'custom'
  final bool allowPartial;
  final Map<int, String> valueLabels;
  final Map<int, String> valueColors;

  LogItemConfig copyWith({
    String? id,
    String? section,
    LogItemType? type,
    String? titleKey,
    String? customTitle,
    int? min,
    int? max,
    String? unit,
    bool? unitPrefix,
    int? numberMin,
    int? numberMax,
    List<int>? numberSteps,
    String? hintText,
    String? weeklyTitle,
    bool? enabled,
    bool? archived,
    String? interpretation,
    bool? allowPartial,
    Map<int, String>? valueLabels,
    Map<int, String>? valueColors,
  }) {
    return LogItemConfig(
      id: id ?? this.id,
      section: section ?? this.section,
      type: type ?? this.type,
      titleKey: titleKey ?? this.titleKey,
      customTitle: customTitle ?? this.customTitle,
      min: min ?? this.min,
      max: max ?? this.max,
      unit: unit ?? this.unit,
      unitPrefix: unitPrefix ?? this.unitPrefix,
      numberMin: numberMin ?? this.numberMin,
      numberMax: numberMax ?? this.numberMax,
      numberSteps: numberSteps ?? this.numberSteps,
      hintText: hintText ?? this.hintText,
      weeklyTitle: weeklyTitle ?? this.weeklyTitle,
      enabled: enabled ?? this.enabled,
      archived: archived ?? this.archived,
      interpretation: interpretation ?? this.interpretation,
      allowPartial: allowPartial ?? this.allowPartial,
      valueLabels: valueLabels ?? this.valueLabels,
      valueColors: valueColors ?? this.valueColors,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'section': section,
    'type': type.name,
    'titleKey': titleKey,
    'customTitle': customTitle,
    'min': min,
    'max': max,
    'unit': unit,
    'unitPrefix': unitPrefix,
    if (numberMin != null) 'numberMin': numberMin,
    if (numberMax != null) 'numberMax': numberMax,
    if (numberSteps.isNotEmpty) 'numberSteps': numberSteps,
    if (hintText.isNotEmpty) 'hintText': hintText,
    if (weeklyTitle.isNotEmpty) 'weeklyTitle': weeklyTitle,
    'enabled': enabled,
    'archived': archived,
    'interpretation': interpretation,
    if (allowPartial) 'allowPartial': allowPartial,
    'valueLabels': valueLabels.map((k, v) => MapEntry(k.toString(), v)),
    'valueColors': valueColors.map((k, v) => MapEntry(k.toString(), v)),
  };

  factory LogItemConfig.fromJson(Map<String, dynamic> json) {
    Map<int, String> parseLabels(dynamic map) {
      if (map is Map) {
        return map.map(
          (k, v) => MapEntry(int.tryParse(k.toString()) ?? 0, v.toString()),
        );
      }
      return const {};
    }

    Map<int, String> parseColors(dynamic map) {
      if (map is Map) {
        return map.map(
          (k, v) => MapEntry(int.tryParse(k.toString()) ?? 0, v.toString()),
        );
      }
      return const {};
    }

    final rawSection = json['section'] as String;
    final normalizedSection =
        rawSection == 'problemBehaviors' ? 'problemBehavior' : rawSection;

    return LogItemConfig(
      id: json['id'] as String,
      section: normalizedSection,
      type: LogItemType.values.byName(json['type'] as String),
      titleKey: (json['titleKey'] as String?) ?? '',
      customTitle: json['customTitle'] as String?,
      min: (json['min'] as num?)?.toInt() ?? 0,
      max: (json['max'] as num?)?.toInt() ?? 5,
      unit: (json['unit'] as String?) ?? '',
      unitPrefix: (json['unitPrefix'] as bool?) ?? false,
      numberMin: (json['numberMin'] as num?)?.toInt(),
      numberMax: (json['numberMax'] as num?)?.toInt(),
      numberSteps: (json['numberSteps'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      hintText: (json['hintText'] as String?) ?? '',
      weeklyTitle: (json['weeklyTitle'] as String?) ?? '',
      enabled: (json['enabled'] as bool?) ?? true,
      archived: (json['archived'] as bool?) ?? false,
      interpretation: (json['interpretation'] as String?) ?? 'neutral',
      allowPartial: (json['allowPartial'] as bool?) ?? false,
      valueLabels: parseLabels(json['valueLabels']),
      valueColors: parseColors(json['valueColors']),
    );
  }

  String localizedTitle(AppLocalizations l10n) {
    if (customTitle != null && customTitle!.isNotEmpty) {
      return customTitle!;
    }
    switch (titleKey) {
      case 'pleasantEvents':
        return l10n.pleasantEventsLabel;
      case 'difficultEvents':
        return l10n.difficultEventsLabel;
      case 'selfEfficacy':
        return l10n.selfEfficacyLabel;
      case 'distress':
        return l10n.distressLabel;
      case 'selfCompassion':
        return l10n.selfCompassionLabel;
      case 'suicidalIdeation':
        return l10n.suicidalIdeationLabel;
      case 'dissociation':
        return l10n.dissociationLabel;
      case 'sleepQuality':
        return l10n.sleepQualityLabel;
      case 'newWaysGroup':
        return l10n.newWaysHeader.replaceFirst(RegExp(r'^\d+\.\s*'), '');
      case 'skillsApplied':
        return l10n.skillsAppliedLabel;
      case 'therapyTrust':
        return l10n.therapyTrustLabel;
      case 'problemBehaviorsGroup':
        return l10n.problemBehaviorHeader.replaceFirst(
          RegExp(r'^\d+\.\s*'),
          '',
        );
      case 'pleasantActivities':
        return l10n.pleasantActivitiesLabel;
      case 'exercise':
        return l10n.exerciseLabel;
      case 'therapyTasks':
        return l10n.therapyTasksLabel;
      case 'fluidIntake':
        return l10n.fluidIntakeLabel;
      case 'menstruation':
        return l10n.menstruationLabel;
      default:
        return id;
    }
  }

  Color colorForValue(int value) {
    if (interpretation == 'custom') {
      final colorName = valueColors[value];
      return resolveColor(colorName ?? 'default');
    } else if (interpretation == 'negative') {
      final span = (max - min).clamp(1, 10);
      final normalized = (value - min) / span;
      if (normalized <= 0.05) return LogbookColors.positiveGreen;
      if (normalized <= 0.45) return LogbookColors.aqua;
      if (normalized <= 0.75) return LogbookColors.amber;
      return LogbookColors.coral;
    } else if (interpretation == 'positive') {
      final span = (max - min).clamp(1, 10);
      final normalized = (value - min) / span;
      if (normalized >= 0.8) return LogbookColors.positiveGreen;
      if (normalized >= 0.5) return LogbookColors.aqua;
      if (normalized >= 0.25) return LogbookColors.amber;
      return LogbookColors.coral;
    } else {
      return LogbookColors.aqua;
    }
  }

  static String plannedColorName({
    required String interpretation,
    required int value,
    required int min,
    required int max,
  }) {
    if (interpretation == 'negative') {
      final span = (max - min).clamp(1, 10);
      final normalized = (value - min) / span;
      if (normalized <= 0.05) return 'positiveGreen';
      if (normalized <= 0.45) return 'default';
      if (normalized <= 0.75) return 'amber';
      return 'coral';
    } else if (interpretation == 'positive') {
      final span = (max - min).clamp(1, 10);
      final normalized = (value - min) / span;
      if (normalized >= 0.8) return 'positiveGreen';
      if (normalized >= 0.5) return 'default';
      if (normalized >= 0.25) return 'amber';
      return 'coral';
    } else {
      return 'default';
    }
  }

  static Color resolveColor(String colorName) {
    switch (colorName) {
      case 'positiveGreen':
        return LogbookColors.positiveGreen;
      case 'amber':
        return LogbookColors.amber;
      case 'coral':
        return LogbookColors.coral;
      case 'default':
      default:
        return LogbookColors.aqua;
    }
  }

  static List<LogItemConfig> defaultLayout() => List<LogItemConfig>.of(const [
    // 1. What happened?
    LogItemConfig(
      id: 'pleasant_events',
      section: 'whatHappened',
      type: LogItemType.text,
      titleKey: 'pleasantEvents',
    ),
    LogItemConfig(
      id: 'difficult_events',
      section: 'whatHappened',
      type: LogItemType.text,
      titleKey: 'difficultEvents',
    ),
    LogItemConfig(
      id: 'self_efficacy',
      section: 'whatHappened',
      type: LogItemType.text,
      titleKey: 'selfEfficacy',
    ),

    // 2. Symptome
    LogItemConfig(
      id: 'distress',
      section: 'symptoms',
      type: LogItemType.scale,
      titleKey: 'distress',
      min: 0,
      max: 5,
    ),
    LogItemConfig(
      id: 'self_compassion',
      section: 'symptoms',
      type: LogItemType.scale,
      titleKey: 'selfCompassion',
      min: 0,
      max: 5,
    ),
    LogItemConfig(
      id: 'suicidal_ideation',
      section: 'symptoms',
      type: LogItemType.scale,
      titleKey: 'suicidalIdeation',
      min: 0,
      max: 6,
    ),
    LogItemConfig(
      id: 'dissociation',
      section: 'symptoms',
      type: LogItemType.scale,
      titleKey: 'dissociation',
      min: 0,
      max: 5,
    ),
    LogItemConfig(
      id: 'sleep_quality',
      section: 'symptoms',
      type: LogItemType.scale,
      titleKey: 'sleepQuality',
      min: 0,
      max: 5,
    ),

    // 3. Neue Wege
    LogItemConfig(
      id: 'new_ways_group',
      section: 'newWays',
      type: LogItemType.entityGroup,
      titleKey: 'newWaysGroup',
    ),
    LogItemConfig(
      id: 'skills_applied',
      section: 'newWays',
      type: LogItemType.scale,
      titleKey: 'skillsApplied',
      min: 0,
      max: 5,
    ),
    LogItemConfig(
      id: 'therapy_trust',
      section: 'newWays',
      type: LogItemType.scale,
      titleKey: 'therapyTrust',
      min: 0,
      max: 5,
    ),

    // 4. Problemverhalten
    LogItemConfig(
      id: 'problem_behaviors_group',
      section: 'problemBehavior',
      type: LogItemType.entityGroup,
      titleKey: 'problemBehaviorsGroup',
    ),

    // 5. Tagesprotokoll
    LogItemConfig(
      id: 'pleasant_activities',
      section: 'dailyProtocol',
      type: LogItemType.scale,
      titleKey: 'pleasantActivities',
      min: 0,
      max: 5,
    ),
    LogItemConfig(
      id: 'exercise',
      section: 'dailyProtocol',
      type: LogItemType.scale,
      titleKey: 'exercise',
      min: 0,
      max: 6,
      interpretation: 'custom',
      valueColors: {
        0: 'default',
        1: 'default',
        2: 'default',
        3: 'default',
        4: 'default',
        5: 'default',
        6: 'amber',
      },
    ),
    LogItemConfig(
      id: 'therapy_tasks',
      section: 'dailyProtocol',
      type: LogItemType.toggle,
      titleKey: 'therapyTasks',
    ),
    LogItemConfig(
      id: 'fluid_intake',
      section: 'dailyProtocol',
      type: LogItemType.number,
      titleKey: 'fluidIntake',
      unit: 'ml',
    ),
    LogItemConfig(
      id: 'menstruation',
      section: 'dailyProtocol',
      type: LogItemType.toggle,
      titleKey: 'menstruation',
    ),
  ]);
}
