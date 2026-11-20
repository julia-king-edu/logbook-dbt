enum GoalStatus {
  achieved,
  partial,
  notAchieved;

  static GoalStatus? fromValue(Object? value) {
    return switch (value) {
      GoalStatus s => s,
      true || 'achieved' => GoalStatus.achieved,
      'partial' => GoalStatus.partial,
      false || 'notAchieved' => GoalStatus.notAchieved,
      _ => null,
    };
  }

  String get storageValue => name;
}

class WeeklyGoal {
  const WeeklyGoal({
    this.text = '',
    this.status,
  });

  static const Object _sentinel = Object();

  final String text;
  final GoalStatus? status;

  WeeklyGoal copyWith({
    String? text,
    Object? status = _sentinel,
  }) {
    return WeeklyGoal(
      text: text ?? this.text,
      status: identical(status, _sentinel) ? this.status : status as GoalStatus?,
    );
  }

  Map<String, dynamic> toJson() => {
    'text': text,
    if (status != null) 'status': status!.storageValue,
  };

  factory WeeklyGoal.fromJson(Map<String, dynamic> json) => WeeklyGoal(
    text: json['text']?.toString() ?? '',
    status: GoalStatus.fromValue(json['status']),
  );
}

class DailyProtocolLog {
  const DailyProtocolLog({
    required this.dayKey,
    this.dailyGoal = '',
    this.dailyGoalAchieved,
    this.dailyGoalStatus,
    this.weeklyGoals = const [],
    this.pleasantEvents = '',
    this.difficultEvents = '',
    this.selfEfficacyMoment = '',
    this.distress,
    this.selfCompassion,
    this.suicidalIdeation,
    this.dissociation,
    this.sleepQuality,
    this.newWaysData = const {},
    this.skillsApplied,
    this.therapyTrust,
    this.problemBehaviorsData = const {},
    this.pleasantActivities,
    this.exercise,
    this.therapyTasks,
    this.therapyTasksStatus,
    this.fluidIntakeMl = 0,
    this.menstruation,
    this.mostPleasantWeekly = '',
    this.mostUnpleasantWeekly = '',
    this.customValues = const {},
  });

  static const Object _sentinel = Object();

  final int dayKey;

  // 0. Tagesziel & Wochenziele
  final String dailyGoal;
  final bool? dailyGoalAchieved;
  final GoalStatus? dailyGoalStatus;
  final List<WeeklyGoal> weeklyGoals;

  GoalStatus? get effectiveDailyGoalStatus =>
      dailyGoalStatus ?? GoalStatus.fromValue(dailyGoalAchieved);

  // 1. What happened?
  final String pleasantEvents;
  final String difficultEvents;
  final String selfEfficacyMoment;

  // 2. Symptome
  final int? distress;
  final int? selfCompassion;
  final int? suicidalIdeation;
  final int? dissociation;
  final int? sleepQuality;

  // 3. Neue Wege
  // e.g. {'(Selbst-)Akzeptanz üben': {'thought': true, 'tried': 3}}
  final Map<String, dynamic> newWaysData;
  final int? skillsApplied;
  final int? therapyTrust;

  // 4. Problemverhalten
  // e.g. {'Schneiden': {'urge': 4, 'action': false}}
  final Map<String, dynamic> problemBehaviorsData;

  // 5. Tagesprotokoll
  final int? pleasantActivities;
  final int? exercise;
  final bool? therapyTasks;
  final GoalStatus? therapyTasksStatus;
  final int fluidIntakeMl;

  GoalStatus? get effectiveTherapyTasksStatus =>
      therapyTasksStatus ?? GoalStatus.fromValue(therapyTasks);
  final bool? menstruation;

  // Sunday highlights
  final String mostPleasantWeekly;
  final String mostUnpleasantWeekly;

  // Dynamic custom values for user-added fields
  final Map<String, dynamic> customValues;

  DailyProtocolLog copyWith({
    int? dayKey,
    String? dailyGoal,
    Object? dailyGoalAchieved = _sentinel,
    Object? dailyGoalStatus = _sentinel,
    List<WeeklyGoal>? weeklyGoals,
    String? pleasantEvents,
    String? difficultEvents,
    String? selfEfficacyMoment,
    Object? distress = _sentinel,
    Object? selfCompassion = _sentinel,
    Object? suicidalIdeation = _sentinel,
    Object? dissociation = _sentinel,
    Object? sleepQuality = _sentinel,
    Map<String, dynamic>? newWaysData,
    Object? skillsApplied = _sentinel,
    Object? therapyTrust = _sentinel,
    Map<String, dynamic>? problemBehaviorsData,
    Object? pleasantActivities = _sentinel,
    Object? exercise = _sentinel,
    Object? therapyTasks = _sentinel,
    Object? therapyTasksStatus = _sentinel,
    int? fluidIntakeMl,
    Object? menstruation = _sentinel,
    String? mostPleasantWeekly,
    String? mostUnpleasantWeekly,
    Map<String, dynamic>? customValues,
  }) {
    return DailyProtocolLog(
      dayKey: dayKey ?? this.dayKey,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      dailyGoalAchieved: identical(dailyGoalAchieved, _sentinel)
          ? this.dailyGoalAchieved
          : dailyGoalAchieved as bool?,
      dailyGoalStatus: identical(dailyGoalStatus, _sentinel)
          ? this.dailyGoalStatus
          : dailyGoalStatus as GoalStatus?,
      weeklyGoals: weeklyGoals ?? this.weeklyGoals,
      pleasantEvents: pleasantEvents ?? this.pleasantEvents,
      difficultEvents: difficultEvents ?? this.difficultEvents,
      selfEfficacyMoment: selfEfficacyMoment ?? this.selfEfficacyMoment,
      distress: identical(distress, _sentinel)
          ? this.distress
          : distress as int?,
      selfCompassion: identical(selfCompassion, _sentinel)
          ? this.selfCompassion
          : selfCompassion as int?,
      suicidalIdeation: identical(suicidalIdeation, _sentinel)
          ? this.suicidalIdeation
          : suicidalIdeation as int?,
      dissociation: identical(dissociation, _sentinel)
          ? this.dissociation
          : dissociation as int?,
      sleepQuality: identical(sleepQuality, _sentinel)
          ? this.sleepQuality
          : sleepQuality as int?,
      newWaysData: newWaysData ?? this.newWaysData,
      skillsApplied: identical(skillsApplied, _sentinel)
          ? this.skillsApplied
          : skillsApplied as int?,
      therapyTrust: identical(therapyTrust, _sentinel)
          ? this.therapyTrust
          : therapyTrust as int?,
      problemBehaviorsData: problemBehaviorsData ?? this.problemBehaviorsData,
      pleasantActivities: identical(pleasantActivities, _sentinel)
          ? this.pleasantActivities
          : pleasantActivities as int?,
      exercise: identical(exercise, _sentinel)
          ? this.exercise
          : exercise as int?,
      therapyTasks: identical(therapyTasks, _sentinel)
          ? this.therapyTasks
          : therapyTasks as bool?,
      therapyTasksStatus: identical(therapyTasksStatus, _sentinel)
          ? this.therapyTasksStatus
          : therapyTasksStatus as GoalStatus?,
      fluidIntakeMl: fluidIntakeMl ?? this.fluidIntakeMl,
      menstruation: identical(menstruation, _sentinel)
          ? this.menstruation
          : menstruation as bool?,
      mostPleasantWeekly: mostPleasantWeekly ?? this.mostPleasantWeekly,
      mostUnpleasantWeekly: mostUnpleasantWeekly ?? this.mostUnpleasantWeekly,
      customValues: customValues ?? this.customValues,
    );
  }
}
