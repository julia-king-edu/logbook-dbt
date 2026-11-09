class DailyProtocolLog {
  const DailyProtocolLog({
    required this.dayKey,
    this.pleasantEvents = '',
    this.difficultEvents = '',
    this.selfEfficacyMoment = '',
    this.distress = 0,
    this.selfCompassion = 0,
    this.suicidalIdeation = 0,
    this.dissociation = 0,
    this.sleepQuality = 0,
    this.newWaysData = const {},
    this.skillsApplied = 0,
    this.therapyTrust = 0,
    this.problemBehaviorsData = const {},
    this.pleasantActivities = 0,
    this.exercise = 0,
    this.therapyTasks = false,
    this.fluidIntakeMl = 0,
    this.menstruation = false,
    this.mostPleasantWeekly = '',
    this.mostUnpleasantWeekly = '',
    this.customValues = const {},
  });

  final int dayKey;

  // 1. What happened?
  final String pleasantEvents;
  final String difficultEvents;
  final String selfEfficacyMoment;

  // 2. Symptome
  final int distress;
  final int selfCompassion;
  final int suicidalIdeation;
  final int dissociation;
  final int sleepQuality;

  // 3. Neue Wege
  // e.g. {'(Selbst-)Akzeptanz üben': {'thought': true, 'tried': 3}}
  final Map<String, dynamic> newWaysData;
  final int skillsApplied;
  final int therapyTrust;

  // 4. Problemverhalten
  // e.g. {'Schneiden': {'urge': 4, 'action': false}}
  final Map<String, dynamic> problemBehaviorsData;

  // 5. Tagesprotokoll
  final int pleasantActivities;
  final int exercise;
  final bool therapyTasks;
  final int fluidIntakeMl;
  final bool menstruation;

  // Sunday highlights
  final String mostPleasantWeekly;
  final String mostUnpleasantWeekly;

  // Dynamic custom values for user-added fields
  final Map<String, dynamic> customValues;

  DailyProtocolLog copyWith({
    int? dayKey,
    String? pleasantEvents,
    String? difficultEvents,
    String? selfEfficacyMoment,
    int? distress,
    int? selfCompassion,
    int? suicidalIdeation,
    int? dissociation,
    int? sleepQuality,
    Map<String, dynamic>? newWaysData,
    int? skillsApplied,
    int? therapyTrust,
    Map<String, dynamic>? problemBehaviorsData,
    int? pleasantActivities,
    int? exercise,
    bool? therapyTasks,
    int? fluidIntakeMl,
    bool? menstruation,
    String? mostPleasantWeekly,
    String? mostUnpleasantWeekly,
    Map<String, dynamic>? customValues,
  }) {
    return DailyProtocolLog(
      dayKey: dayKey ?? this.dayKey,
      pleasantEvents: pleasantEvents ?? this.pleasantEvents,
      difficultEvents: difficultEvents ?? this.difficultEvents,
      selfEfficacyMoment: selfEfficacyMoment ?? this.selfEfficacyMoment,
      distress: distress ?? this.distress,
      selfCompassion: selfCompassion ?? this.selfCompassion,
      suicidalIdeation: suicidalIdeation ?? this.suicidalIdeation,
      dissociation: dissociation ?? this.dissociation,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      newWaysData: newWaysData ?? this.newWaysData,
      skillsApplied: skillsApplied ?? this.skillsApplied,
      therapyTrust: therapyTrust ?? this.therapyTrust,
      problemBehaviorsData: problemBehaviorsData ?? this.problemBehaviorsData,
      pleasantActivities: pleasantActivities ?? this.pleasantActivities,
      exercise: exercise ?? this.exercise,
      therapyTasks: therapyTasks ?? this.therapyTasks,
      fluidIntakeMl: fluidIntakeMl ?? this.fluidIntakeMl,
      menstruation: menstruation ?? this.menstruation,
      mostPleasantWeekly: mostPleasantWeekly ?? this.mostPleasantWeekly,
      mostUnpleasantWeekly: mostUnpleasantWeekly ?? this.mostUnpleasantWeekly,
      customValues: customValues ?? this.customValues,
    );
  }
}
