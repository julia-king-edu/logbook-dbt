import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';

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
    this.enabled = true,
    this.interpretation = 'neutral',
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
  final bool enabled;
  final String interpretation; // 'positive', 'negative', 'neutral', 'custom'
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
    bool? enabled,
    String? interpretation,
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
      enabled: enabled ?? this.enabled,
      interpretation: interpretation ?? this.interpretation,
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
    'enabled': enabled,
    'interpretation': interpretation,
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

    return LogItemConfig(
      id: json['id'] as String,
      section: json['section'] as String,
      type: LogItemType.values.byName(json['type'] as String),
      titleKey: (json['titleKey'] as String?) ?? '',
      customTitle: json['customTitle'] as String?,
      min: (json['min'] as num?)?.toInt() ?? 0,
      max: (json['max'] as num?)?.toInt() ?? 5,
      unit: (json['unit'] as String?) ?? '',
      enabled: (json['enabled'] as bool?) ?? true,
      interpretation: (json['interpretation'] as String?) ?? 'neutral',
      valueLabels: parseLabels(json['valueLabels']),
      valueColors: parseColors(json['valueColors']),
    );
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
      section: 'problemBehaviors',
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
