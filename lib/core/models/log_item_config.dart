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
  };

  factory LogItemConfig.fromJson(Map<String, dynamic> json) {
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
    );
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
