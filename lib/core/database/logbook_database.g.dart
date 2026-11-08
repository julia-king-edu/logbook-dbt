// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logbook_database.dart';

// ignore_for_file: type=lint
class $LogbookSettingsTable extends LogbookSettings
    with TableInfo<$LogbookSettingsTable, LogbookSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogbookSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayStartHourMeta = const VerificationMeta(
    'dayStartHour',
  );
  @override
  late final GeneratedColumn<int> dayStartHour = GeneratedColumn<int>(
    'day_start_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _targetBehaviorsMeta = const VerificationMeta(
    'targetBehaviors',
  );
  @override
  late final GeneratedColumn<String> targetBehaviors = GeneratedColumn<String>(
    'target_behaviors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["Self-harm urges"]'),
  );
  static const VerificationMeta _skillsMeta = const VerificationMeta('skills');
  @override
  late final GeneratedColumn<String> skills = GeneratedColumn<String>(
    'skills',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["Pause and breathe"]'),
  );
  static const VerificationMeta _hydrationTrackedMeta = const VerificationMeta(
    'hydrationTracked',
  );
  @override
  late final GeneratedColumn<bool> hydrationTracked = GeneratedColumn<bool>(
    'hydration_tracked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hydration_tracked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sleepHoursMeta = const VerificationMeta(
    'sleepHours',
  );
  @override
  late final GeneratedColumn<int> sleepHours = GeneratedColumn<int>(
    'sleep_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _crisisPopupWindowMinutesMeta =
      const VerificationMeta('crisisPopupWindowMinutes');
  @override
  late final GeneratedColumn<int> crisisPopupWindowMinutes =
      GeneratedColumn<int>(
        'crisis_popup_window_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(90),
      );
  static const VerificationMeta _showCrisisContactsMeta =
      const VerificationMeta('showCrisisContacts');
  @override
  late final GeneratedColumn<bool> showCrisisContacts = GeneratedColumn<bool>(
    'show_crisis_contacts',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_crisis_contacts" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayStartHour,
    targetBehaviors,
    skills,
    hydrationTracked,
    sleepHours,
    crisisPopupWindowMinutes,
    showCrisisContacts,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'logbook_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogbookSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('day_start_hour')) {
      context.handle(
        _dayStartHourMeta,
        dayStartHour.isAcceptableOrUnknown(
          data['day_start_hour']!,
          _dayStartHourMeta,
        ),
      );
    }
    if (data.containsKey('target_behaviors')) {
      context.handle(
        _targetBehaviorsMeta,
        targetBehaviors.isAcceptableOrUnknown(
          data['target_behaviors']!,
          _targetBehaviorsMeta,
        ),
      );
    }
    if (data.containsKey('skills')) {
      context.handle(
        _skillsMeta,
        skills.isAcceptableOrUnknown(data['skills']!, _skillsMeta),
      );
    }
    if (data.containsKey('hydration_tracked')) {
      context.handle(
        _hydrationTrackedMeta,
        hydrationTracked.isAcceptableOrUnknown(
          data['hydration_tracked']!,
          _hydrationTrackedMeta,
        ),
      );
    }
    if (data.containsKey('sleep_hours')) {
      context.handle(
        _sleepHoursMeta,
        sleepHours.isAcceptableOrUnknown(data['sleep_hours']!, _sleepHoursMeta),
      );
    }
    if (data.containsKey('crisis_popup_window_minutes')) {
      context.handle(
        _crisisPopupWindowMinutesMeta,
        crisisPopupWindowMinutes.isAcceptableOrUnknown(
          data['crisis_popup_window_minutes']!,
          _crisisPopupWindowMinutesMeta,
        ),
      );
    }
    if (data.containsKey('show_crisis_contacts')) {
      context.handle(
        _showCrisisContactsMeta,
        showCrisisContacts.isAcceptableOrUnknown(
          data['show_crisis_contacts']!,
          _showCrisisContactsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogbookSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogbookSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dayStartHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_start_hour'],
      )!,
      targetBehaviors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_behaviors'],
      )!,
      skills: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skills'],
      )!,
      hydrationTracked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hydration_tracked'],
      )!,
      sleepHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_hours'],
      )!,
      crisisPopupWindowMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crisis_popup_window_minutes'],
      )!,
      showCrisisContacts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_crisis_contacts'],
      )!,
    );
  }

  @override
  $LogbookSettingsTable createAlias(String alias) {
    return $LogbookSettingsTable(attachedDatabase, alias);
  }
}

class LogbookSetting extends DataClass implements Insertable<LogbookSetting> {
  final int id;
  final int dayStartHour;
  final String targetBehaviors;
  final String skills;
  final bool hydrationTracked;
  final int sleepHours;
  final int crisisPopupWindowMinutes;
  final bool showCrisisContacts;
  const LogbookSetting({
    required this.id,
    required this.dayStartHour,
    required this.targetBehaviors,
    required this.skills,
    required this.hydrationTracked,
    required this.sleepHours,
    required this.crisisPopupWindowMinutes,
    required this.showCrisisContacts,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['day_start_hour'] = Variable<int>(dayStartHour);
    map['target_behaviors'] = Variable<String>(targetBehaviors);
    map['skills'] = Variable<String>(skills);
    map['hydration_tracked'] = Variable<bool>(hydrationTracked);
    map['sleep_hours'] = Variable<int>(sleepHours);
    map['crisis_popup_window_minutes'] = Variable<int>(
      crisisPopupWindowMinutes,
    );
    map['show_crisis_contacts'] = Variable<bool>(showCrisisContacts);
    return map;
  }

  LogbookSettingsCompanion toCompanion(bool nullToAbsent) {
    return LogbookSettingsCompanion(
      id: Value(id),
      dayStartHour: Value(dayStartHour),
      targetBehaviors: Value(targetBehaviors),
      skills: Value(skills),
      hydrationTracked: Value(hydrationTracked),
      sleepHours: Value(sleepHours),
      crisisPopupWindowMinutes: Value(crisisPopupWindowMinutes),
      showCrisisContacts: Value(showCrisisContacts),
    );
  }

  factory LogbookSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogbookSetting(
      id: serializer.fromJson<int>(json['id']),
      dayStartHour: serializer.fromJson<int>(json['dayStartHour']),
      targetBehaviors: serializer.fromJson<String>(json['targetBehaviors']),
      skills: serializer.fromJson<String>(json['skills']),
      hydrationTracked: serializer.fromJson<bool>(json['hydrationTracked']),
      sleepHours: serializer.fromJson<int>(json['sleepHours']),
      crisisPopupWindowMinutes: serializer.fromJson<int>(
        json['crisisPopupWindowMinutes'],
      ),
      showCrisisContacts: serializer.fromJson<bool>(json['showCrisisContacts']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dayStartHour': serializer.toJson<int>(dayStartHour),
      'targetBehaviors': serializer.toJson<String>(targetBehaviors),
      'skills': serializer.toJson<String>(skills),
      'hydrationTracked': serializer.toJson<bool>(hydrationTracked),
      'sleepHours': serializer.toJson<int>(sleepHours),
      'crisisPopupWindowMinutes': serializer.toJson<int>(
        crisisPopupWindowMinutes,
      ),
      'showCrisisContacts': serializer.toJson<bool>(showCrisisContacts),
    };
  }

  LogbookSetting copyWith({
    int? id,
    int? dayStartHour,
    String? targetBehaviors,
    String? skills,
    bool? hydrationTracked,
    int? sleepHours,
    int? crisisPopupWindowMinutes,
    bool? showCrisisContacts,
  }) => LogbookSetting(
    id: id ?? this.id,
    dayStartHour: dayStartHour ?? this.dayStartHour,
    targetBehaviors: targetBehaviors ?? this.targetBehaviors,
    skills: skills ?? this.skills,
    hydrationTracked: hydrationTracked ?? this.hydrationTracked,
    sleepHours: sleepHours ?? this.sleepHours,
    crisisPopupWindowMinutes:
        crisisPopupWindowMinutes ?? this.crisisPopupWindowMinutes,
    showCrisisContacts: showCrisisContacts ?? this.showCrisisContacts,
  );
  LogbookSetting copyWithCompanion(LogbookSettingsCompanion data) {
    return LogbookSetting(
      id: data.id.present ? data.id.value : this.id,
      dayStartHour: data.dayStartHour.present
          ? data.dayStartHour.value
          : this.dayStartHour,
      targetBehaviors: data.targetBehaviors.present
          ? data.targetBehaviors.value
          : this.targetBehaviors,
      skills: data.skills.present ? data.skills.value : this.skills,
      hydrationTracked: data.hydrationTracked.present
          ? data.hydrationTracked.value
          : this.hydrationTracked,
      sleepHours: data.sleepHours.present
          ? data.sleepHours.value
          : this.sleepHours,
      crisisPopupWindowMinutes: data.crisisPopupWindowMinutes.present
          ? data.crisisPopupWindowMinutes.value
          : this.crisisPopupWindowMinutes,
      showCrisisContacts: data.showCrisisContacts.present
          ? data.showCrisisContacts.value
          : this.showCrisisContacts,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogbookSetting(')
          ..write('id: $id, ')
          ..write('dayStartHour: $dayStartHour, ')
          ..write('targetBehaviors: $targetBehaviors, ')
          ..write('skills: $skills, ')
          ..write('hydrationTracked: $hydrationTracked, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('crisisPopupWindowMinutes: $crisisPopupWindowMinutes, ')
          ..write('showCrisisContacts: $showCrisisContacts')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dayStartHour,
    targetBehaviors,
    skills,
    hydrationTracked,
    sleepHours,
    crisisPopupWindowMinutes,
    showCrisisContacts,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogbookSetting &&
          other.id == this.id &&
          other.dayStartHour == this.dayStartHour &&
          other.targetBehaviors == this.targetBehaviors &&
          other.skills == this.skills &&
          other.hydrationTracked == this.hydrationTracked &&
          other.sleepHours == this.sleepHours &&
          other.crisisPopupWindowMinutes == this.crisisPopupWindowMinutes &&
          other.showCrisisContacts == this.showCrisisContacts);
}

class LogbookSettingsCompanion extends UpdateCompanion<LogbookSetting> {
  final Value<int> id;
  final Value<int> dayStartHour;
  final Value<String> targetBehaviors;
  final Value<String> skills;
  final Value<bool> hydrationTracked;
  final Value<int> sleepHours;
  final Value<int> crisisPopupWindowMinutes;
  final Value<bool> showCrisisContacts;
  const LogbookSettingsCompanion({
    this.id = const Value.absent(),
    this.dayStartHour = const Value.absent(),
    this.targetBehaviors = const Value.absent(),
    this.skills = const Value.absent(),
    this.hydrationTracked = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.crisisPopupWindowMinutes = const Value.absent(),
    this.showCrisisContacts = const Value.absent(),
  });
  LogbookSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.dayStartHour = const Value.absent(),
    this.targetBehaviors = const Value.absent(),
    this.skills = const Value.absent(),
    this.hydrationTracked = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.crisisPopupWindowMinutes = const Value.absent(),
    this.showCrisisContacts = const Value.absent(),
  });
  static Insertable<LogbookSetting> custom({
    Expression<int>? id,
    Expression<int>? dayStartHour,
    Expression<String>? targetBehaviors,
    Expression<String>? skills,
    Expression<bool>? hydrationTracked,
    Expression<int>? sleepHours,
    Expression<int>? crisisPopupWindowMinutes,
    Expression<bool>? showCrisisContacts,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayStartHour != null) 'day_start_hour': dayStartHour,
      if (targetBehaviors != null) 'target_behaviors': targetBehaviors,
      if (skills != null) 'skills': skills,
      if (hydrationTracked != null) 'hydration_tracked': hydrationTracked,
      if (sleepHours != null) 'sleep_hours': sleepHours,
      if (crisisPopupWindowMinutes != null)
        'crisis_popup_window_minutes': crisisPopupWindowMinutes,
      if (showCrisisContacts != null)
        'show_crisis_contacts': showCrisisContacts,
    });
  }

  LogbookSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? dayStartHour,
    Value<String>? targetBehaviors,
    Value<String>? skills,
    Value<bool>? hydrationTracked,
    Value<int>? sleepHours,
    Value<int>? crisisPopupWindowMinutes,
    Value<bool>? showCrisisContacts,
  }) {
    return LogbookSettingsCompanion(
      id: id ?? this.id,
      dayStartHour: dayStartHour ?? this.dayStartHour,
      targetBehaviors: targetBehaviors ?? this.targetBehaviors,
      skills: skills ?? this.skills,
      hydrationTracked: hydrationTracked ?? this.hydrationTracked,
      sleepHours: sleepHours ?? this.sleepHours,
      crisisPopupWindowMinutes:
          crisisPopupWindowMinutes ?? this.crisisPopupWindowMinutes,
      showCrisisContacts: showCrisisContacts ?? this.showCrisisContacts,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dayStartHour.present) {
      map['day_start_hour'] = Variable<int>(dayStartHour.value);
    }
    if (targetBehaviors.present) {
      map['target_behaviors'] = Variable<String>(targetBehaviors.value);
    }
    if (skills.present) {
      map['skills'] = Variable<String>(skills.value);
    }
    if (hydrationTracked.present) {
      map['hydration_tracked'] = Variable<bool>(hydrationTracked.value);
    }
    if (sleepHours.present) {
      map['sleep_hours'] = Variable<int>(sleepHours.value);
    }
    if (crisisPopupWindowMinutes.present) {
      map['crisis_popup_window_minutes'] = Variable<int>(
        crisisPopupWindowMinutes.value,
      );
    }
    if (showCrisisContacts.present) {
      map['show_crisis_contacts'] = Variable<bool>(showCrisisContacts.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogbookSettingsCompanion(')
          ..write('id: $id, ')
          ..write('dayStartHour: $dayStartHour, ')
          ..write('targetBehaviors: $targetBehaviors, ')
          ..write('skills: $skills, ')
          ..write('hydrationTracked: $hydrationTracked, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('crisisPopupWindowMinutes: $crisisPopupWindowMinutes, ')
          ..write('showCrisisContacts: $showCrisisContacts')
          ..write(')'))
        .toString();
  }
}

class $CrisisAnalysesTable extends CrisisAnalyses
    with TableInfo<$CrisisAnalysesTable, CrisisAnalyse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CrisisAnalysesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _crisisKeyMeta = const VerificationMeta(
    'crisisKey',
  );
  @override
  late final GeneratedColumn<String> crisisKey = GeneratedColumn<String>(
    'crisis_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<int> dayKey = GeneratedColumn<int>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tensionMeta = const VerificationMeta(
    'tension',
  );
  @override
  late final GeneratedColumn<int> tension = GeneratedColumn<int>(
    'tension',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _situationMeta = const VerificationMeta(
    'situation',
  );
  @override
  late final GeneratedColumn<String> situation = GeneratedColumn<String>(
    'situation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _thoughtsMeta = const VerificationMeta(
    'thoughts',
  );
  @override
  late final GeneratedColumn<String> thoughts = GeneratedColumn<String>(
    'thoughts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _feelingsMeta = const VerificationMeta(
    'feelings',
  );
  @override
  late final GeneratedColumn<String> feelings = GeneratedColumn<String>(
    'feelings',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _behaviorMeta = const VerificationMeta(
    'behavior',
  );
  @override
  late final GeneratedColumn<String> behavior = GeneratedColumn<String>(
    'behavior',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _consequencesMeta = const VerificationMeta(
    'consequences',
  );
  @override
  late final GeneratedColumn<String> consequences = GeneratedColumn<String>(
    'consequences',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    crisisKey,
    dayKey,
    hour,
    tension,
    situation,
    thoughts,
    feelings,
    behavior,
    consequences,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crisis_analyses';
  @override
  VerificationContext validateIntegrity(
    Insertable<CrisisAnalyse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('crisis_key')) {
      context.handle(
        _crisisKeyMeta,
        crisisKey.isAcceptableOrUnknown(data['crisis_key']!, _crisisKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_crisisKeyMeta);
    }
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('tension')) {
      context.handle(
        _tensionMeta,
        tension.isAcceptableOrUnknown(data['tension']!, _tensionMeta),
      );
    } else if (isInserting) {
      context.missing(_tensionMeta);
    }
    if (data.containsKey('situation')) {
      context.handle(
        _situationMeta,
        situation.isAcceptableOrUnknown(data['situation']!, _situationMeta),
      );
    }
    if (data.containsKey('thoughts')) {
      context.handle(
        _thoughtsMeta,
        thoughts.isAcceptableOrUnknown(data['thoughts']!, _thoughtsMeta),
      );
    }
    if (data.containsKey('feelings')) {
      context.handle(
        _feelingsMeta,
        feelings.isAcceptableOrUnknown(data['feelings']!, _feelingsMeta),
      );
    }
    if (data.containsKey('behavior')) {
      context.handle(
        _behaviorMeta,
        behavior.isAcceptableOrUnknown(data['behavior']!, _behaviorMeta),
      );
    }
    if (data.containsKey('consequences')) {
      context.handle(
        _consequencesMeta,
        consequences.isAcceptableOrUnknown(
          data['consequences']!,
          _consequencesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {crisisKey};
  @override
  CrisisAnalyse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CrisisAnalyse(
      crisisKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crisis_key'],
      )!,
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_key'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      tension: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tension'],
      )!,
      situation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}situation'],
      )!,
      thoughts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thoughts'],
      )!,
      feelings: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feelings'],
      )!,
      behavior: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}behavior'],
      )!,
      consequences: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consequences'],
      )!,
    );
  }

  @override
  $CrisisAnalysesTable createAlias(String alias) {
    return $CrisisAnalysesTable(attachedDatabase, alias);
  }
}

class CrisisAnalyse extends DataClass implements Insertable<CrisisAnalyse> {
  final String crisisKey;
  final int dayKey;
  final int hour;
  final int tension;
  final String situation;
  final String thoughts;
  final String feelings;
  final String behavior;
  final String consequences;
  const CrisisAnalyse({
    required this.crisisKey,
    required this.dayKey,
    required this.hour,
    required this.tension,
    required this.situation,
    required this.thoughts,
    required this.feelings,
    required this.behavior,
    required this.consequences,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['crisis_key'] = Variable<String>(crisisKey);
    map['day_key'] = Variable<int>(dayKey);
    map['hour'] = Variable<int>(hour);
    map['tension'] = Variable<int>(tension);
    map['situation'] = Variable<String>(situation);
    map['thoughts'] = Variable<String>(thoughts);
    map['feelings'] = Variable<String>(feelings);
    map['behavior'] = Variable<String>(behavior);
    map['consequences'] = Variable<String>(consequences);
    return map;
  }

  CrisisAnalysesCompanion toCompanion(bool nullToAbsent) {
    return CrisisAnalysesCompanion(
      crisisKey: Value(crisisKey),
      dayKey: Value(dayKey),
      hour: Value(hour),
      tension: Value(tension),
      situation: Value(situation),
      thoughts: Value(thoughts),
      feelings: Value(feelings),
      behavior: Value(behavior),
      consequences: Value(consequences),
    );
  }

  factory CrisisAnalyse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CrisisAnalyse(
      crisisKey: serializer.fromJson<String>(json['crisisKey']),
      dayKey: serializer.fromJson<int>(json['dayKey']),
      hour: serializer.fromJson<int>(json['hour']),
      tension: serializer.fromJson<int>(json['tension']),
      situation: serializer.fromJson<String>(json['situation']),
      thoughts: serializer.fromJson<String>(json['thoughts']),
      feelings: serializer.fromJson<String>(json['feelings']),
      behavior: serializer.fromJson<String>(json['behavior']),
      consequences: serializer.fromJson<String>(json['consequences']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'crisisKey': serializer.toJson<String>(crisisKey),
      'dayKey': serializer.toJson<int>(dayKey),
      'hour': serializer.toJson<int>(hour),
      'tension': serializer.toJson<int>(tension),
      'situation': serializer.toJson<String>(situation),
      'thoughts': serializer.toJson<String>(thoughts),
      'feelings': serializer.toJson<String>(feelings),
      'behavior': serializer.toJson<String>(behavior),
      'consequences': serializer.toJson<String>(consequences),
    };
  }

  CrisisAnalyse copyWith({
    String? crisisKey,
    int? dayKey,
    int? hour,
    int? tension,
    String? situation,
    String? thoughts,
    String? feelings,
    String? behavior,
    String? consequences,
  }) => CrisisAnalyse(
    crisisKey: crisisKey ?? this.crisisKey,
    dayKey: dayKey ?? this.dayKey,
    hour: hour ?? this.hour,
    tension: tension ?? this.tension,
    situation: situation ?? this.situation,
    thoughts: thoughts ?? this.thoughts,
    feelings: feelings ?? this.feelings,
    behavior: behavior ?? this.behavior,
    consequences: consequences ?? this.consequences,
  );
  CrisisAnalyse copyWithCompanion(CrisisAnalysesCompanion data) {
    return CrisisAnalyse(
      crisisKey: data.crisisKey.present ? data.crisisKey.value : this.crisisKey,
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      hour: data.hour.present ? data.hour.value : this.hour,
      tension: data.tension.present ? data.tension.value : this.tension,
      situation: data.situation.present ? data.situation.value : this.situation,
      thoughts: data.thoughts.present ? data.thoughts.value : this.thoughts,
      feelings: data.feelings.present ? data.feelings.value : this.feelings,
      behavior: data.behavior.present ? data.behavior.value : this.behavior,
      consequences: data.consequences.present
          ? data.consequences.value
          : this.consequences,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CrisisAnalyse(')
          ..write('crisisKey: $crisisKey, ')
          ..write('dayKey: $dayKey, ')
          ..write('hour: $hour, ')
          ..write('tension: $tension, ')
          ..write('situation: $situation, ')
          ..write('thoughts: $thoughts, ')
          ..write('feelings: $feelings, ')
          ..write('behavior: $behavior, ')
          ..write('consequences: $consequences')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    crisisKey,
    dayKey,
    hour,
    tension,
    situation,
    thoughts,
    feelings,
    behavior,
    consequences,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CrisisAnalyse &&
          other.crisisKey == this.crisisKey &&
          other.dayKey == this.dayKey &&
          other.hour == this.hour &&
          other.tension == this.tension &&
          other.situation == this.situation &&
          other.thoughts == this.thoughts &&
          other.feelings == this.feelings &&
          other.behavior == this.behavior &&
          other.consequences == this.consequences);
}

class CrisisAnalysesCompanion extends UpdateCompanion<CrisisAnalyse> {
  final Value<String> crisisKey;
  final Value<int> dayKey;
  final Value<int> hour;
  final Value<int> tension;
  final Value<String> situation;
  final Value<String> thoughts;
  final Value<String> feelings;
  final Value<String> behavior;
  final Value<String> consequences;
  final Value<int> rowid;
  const CrisisAnalysesCompanion({
    this.crisisKey = const Value.absent(),
    this.dayKey = const Value.absent(),
    this.hour = const Value.absent(),
    this.tension = const Value.absent(),
    this.situation = const Value.absent(),
    this.thoughts = const Value.absent(),
    this.feelings = const Value.absent(),
    this.behavior = const Value.absent(),
    this.consequences = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CrisisAnalysesCompanion.insert({
    required String crisisKey,
    required int dayKey,
    required int hour,
    required int tension,
    this.situation = const Value.absent(),
    this.thoughts = const Value.absent(),
    this.feelings = const Value.absent(),
    this.behavior = const Value.absent(),
    this.consequences = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : crisisKey = Value(crisisKey),
       dayKey = Value(dayKey),
       hour = Value(hour),
       tension = Value(tension);
  static Insertable<CrisisAnalyse> custom({
    Expression<String>? crisisKey,
    Expression<int>? dayKey,
    Expression<int>? hour,
    Expression<int>? tension,
    Expression<String>? situation,
    Expression<String>? thoughts,
    Expression<String>? feelings,
    Expression<String>? behavior,
    Expression<String>? consequences,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (crisisKey != null) 'crisis_key': crisisKey,
      if (dayKey != null) 'day_key': dayKey,
      if (hour != null) 'hour': hour,
      if (tension != null) 'tension': tension,
      if (situation != null) 'situation': situation,
      if (thoughts != null) 'thoughts': thoughts,
      if (feelings != null) 'feelings': feelings,
      if (behavior != null) 'behavior': behavior,
      if (consequences != null) 'consequences': consequences,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CrisisAnalysesCompanion copyWith({
    Value<String>? crisisKey,
    Value<int>? dayKey,
    Value<int>? hour,
    Value<int>? tension,
    Value<String>? situation,
    Value<String>? thoughts,
    Value<String>? feelings,
    Value<String>? behavior,
    Value<String>? consequences,
    Value<int>? rowid,
  }) {
    return CrisisAnalysesCompanion(
      crisisKey: crisisKey ?? this.crisisKey,
      dayKey: dayKey ?? this.dayKey,
      hour: hour ?? this.hour,
      tension: tension ?? this.tension,
      situation: situation ?? this.situation,
      thoughts: thoughts ?? this.thoughts,
      feelings: feelings ?? this.feelings,
      behavior: behavior ?? this.behavior,
      consequences: consequences ?? this.consequences,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (crisisKey.present) {
      map['crisis_key'] = Variable<String>(crisisKey.value);
    }
    if (dayKey.present) {
      map['day_key'] = Variable<int>(dayKey.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (tension.present) {
      map['tension'] = Variable<int>(tension.value);
    }
    if (situation.present) {
      map['situation'] = Variable<String>(situation.value);
    }
    if (thoughts.present) {
      map['thoughts'] = Variable<String>(thoughts.value);
    }
    if (feelings.present) {
      map['feelings'] = Variable<String>(feelings.value);
    }
    if (behavior.present) {
      map['behavior'] = Variable<String>(behavior.value);
    }
    if (consequences.present) {
      map['consequences'] = Variable<String>(consequences.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CrisisAnalysesCompanion(')
          ..write('crisisKey: $crisisKey, ')
          ..write('dayKey: $dayKey, ')
          ..write('hour: $hour, ')
          ..write('tension: $tension, ')
          ..write('situation: $situation, ')
          ..write('thoughts: $thoughts, ')
          ..write('feelings: $feelings, ')
          ..write('behavior: $behavior, ')
          ..write('consequences: $consequences, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyLogsTable extends DailyLogs
    with TableInfo<$DailyLogsTable, DailyLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<int> dayKey = GeneratedColumn<int>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distressMeta = const VerificationMeta(
    'distress',
  );
  @override
  late final GeneratedColumn<int> distress = GeneratedColumn<int>(
    'distress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _selfCompassionMeta = const VerificationMeta(
    'selfCompassion',
  );
  @override
  late final GeneratedColumn<int> selfCompassion = GeneratedColumn<int>(
    'self_compassion',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dissociationMeta = const VerificationMeta(
    'dissociation',
  );
  @override
  late final GeneratedColumn<int> dissociation = GeneratedColumn<int>(
    'dissociation',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _suicidalIdeationMeta = const VerificationMeta(
    'suicidalIdeation',
  );
  @override
  late final GeneratedColumn<int> suicidalIdeation = GeneratedColumn<int>(
    'suicidal_ideation',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pleasantEventsMeta = const VerificationMeta(
    'pleasantEvents',
  );
  @override
  late final GeneratedColumn<String> pleasantEvents = GeneratedColumn<String>(
    'pleasant_events',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _difficultEventsMeta = const VerificationMeta(
    'difficultEvents',
  );
  @override
  late final GeneratedColumn<String> difficultEvents = GeneratedColumn<String>(
    'difficult_events',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    dayKey,
    distress,
    selfCompassion,
    dissociation,
    suicidalIdeation,
    pleasantEvents,
    difficultEvents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    }
    if (data.containsKey('distress')) {
      context.handle(
        _distressMeta,
        distress.isAcceptableOrUnknown(data['distress']!, _distressMeta),
      );
    }
    if (data.containsKey('self_compassion')) {
      context.handle(
        _selfCompassionMeta,
        selfCompassion.isAcceptableOrUnknown(
          data['self_compassion']!,
          _selfCompassionMeta,
        ),
      );
    }
    if (data.containsKey('dissociation')) {
      context.handle(
        _dissociationMeta,
        dissociation.isAcceptableOrUnknown(
          data['dissociation']!,
          _dissociationMeta,
        ),
      );
    }
    if (data.containsKey('suicidal_ideation')) {
      context.handle(
        _suicidalIdeationMeta,
        suicidalIdeation.isAcceptableOrUnknown(
          data['suicidal_ideation']!,
          _suicidalIdeationMeta,
        ),
      );
    }
    if (data.containsKey('pleasant_events')) {
      context.handle(
        _pleasantEventsMeta,
        pleasantEvents.isAcceptableOrUnknown(
          data['pleasant_events']!,
          _pleasantEventsMeta,
        ),
      );
    }
    if (data.containsKey('difficult_events')) {
      context.handle(
        _difficultEventsMeta,
        difficultEvents.isAcceptableOrUnknown(
          data['difficult_events']!,
          _difficultEventsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dayKey};
  @override
  DailyLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyLog(
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_key'],
      )!,
      distress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distress'],
      )!,
      selfCompassion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}self_compassion'],
      )!,
      dissociation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dissociation'],
      )!,
      suicidalIdeation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}suicidal_ideation'],
      )!,
      pleasantEvents: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pleasant_events'],
      )!,
      difficultEvents: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficult_events'],
      )!,
    );
  }

  @override
  $DailyLogsTable createAlias(String alias) {
    return $DailyLogsTable(attachedDatabase, alias);
  }
}

class DailyLog extends DataClass implements Insertable<DailyLog> {
  final int dayKey;
  final int distress;
  final int selfCompassion;
  final int dissociation;
  final int suicidalIdeation;
  final String pleasantEvents;
  final String difficultEvents;
  const DailyLog({
    required this.dayKey,
    required this.distress,
    required this.selfCompassion,
    required this.dissociation,
    required this.suicidalIdeation,
    required this.pleasantEvents,
    required this.difficultEvents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day_key'] = Variable<int>(dayKey);
    map['distress'] = Variable<int>(distress);
    map['self_compassion'] = Variable<int>(selfCompassion);
    map['dissociation'] = Variable<int>(dissociation);
    map['suicidal_ideation'] = Variable<int>(suicidalIdeation);
    map['pleasant_events'] = Variable<String>(pleasantEvents);
    map['difficult_events'] = Variable<String>(difficultEvents);
    return map;
  }

  DailyLogsCompanion toCompanion(bool nullToAbsent) {
    return DailyLogsCompanion(
      dayKey: Value(dayKey),
      distress: Value(distress),
      selfCompassion: Value(selfCompassion),
      dissociation: Value(dissociation),
      suicidalIdeation: Value(suicidalIdeation),
      pleasantEvents: Value(pleasantEvents),
      difficultEvents: Value(difficultEvents),
    );
  }

  factory DailyLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLog(
      dayKey: serializer.fromJson<int>(json['dayKey']),
      distress: serializer.fromJson<int>(json['distress']),
      selfCompassion: serializer.fromJson<int>(json['selfCompassion']),
      dissociation: serializer.fromJson<int>(json['dissociation']),
      suicidalIdeation: serializer.fromJson<int>(json['suicidalIdeation']),
      pleasantEvents: serializer.fromJson<String>(json['pleasantEvents']),
      difficultEvents: serializer.fromJson<String>(json['difficultEvents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dayKey': serializer.toJson<int>(dayKey),
      'distress': serializer.toJson<int>(distress),
      'selfCompassion': serializer.toJson<int>(selfCompassion),
      'dissociation': serializer.toJson<int>(dissociation),
      'suicidalIdeation': serializer.toJson<int>(suicidalIdeation),
      'pleasantEvents': serializer.toJson<String>(pleasantEvents),
      'difficultEvents': serializer.toJson<String>(difficultEvents),
    };
  }

  DailyLog copyWith({
    int? dayKey,
    int? distress,
    int? selfCompassion,
    int? dissociation,
    int? suicidalIdeation,
    String? pleasantEvents,
    String? difficultEvents,
  }) => DailyLog(
    dayKey: dayKey ?? this.dayKey,
    distress: distress ?? this.distress,
    selfCompassion: selfCompassion ?? this.selfCompassion,
    dissociation: dissociation ?? this.dissociation,
    suicidalIdeation: suicidalIdeation ?? this.suicidalIdeation,
    pleasantEvents: pleasantEvents ?? this.pleasantEvents,
    difficultEvents: difficultEvents ?? this.difficultEvents,
  );
  DailyLog copyWithCompanion(DailyLogsCompanion data) {
    return DailyLog(
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      distress: data.distress.present ? data.distress.value : this.distress,
      selfCompassion: data.selfCompassion.present
          ? data.selfCompassion.value
          : this.selfCompassion,
      dissociation: data.dissociation.present
          ? data.dissociation.value
          : this.dissociation,
      suicidalIdeation: data.suicidalIdeation.present
          ? data.suicidalIdeation.value
          : this.suicidalIdeation,
      pleasantEvents: data.pleasantEvents.present
          ? data.pleasantEvents.value
          : this.pleasantEvents,
      difficultEvents: data.difficultEvents.present
          ? data.difficultEvents.value
          : this.difficultEvents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLog(')
          ..write('dayKey: $dayKey, ')
          ..write('distress: $distress, ')
          ..write('selfCompassion: $selfCompassion, ')
          ..write('dissociation: $dissociation, ')
          ..write('suicidalIdeation: $suicidalIdeation, ')
          ..write('pleasantEvents: $pleasantEvents, ')
          ..write('difficultEvents: $difficultEvents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    dayKey,
    distress,
    selfCompassion,
    dissociation,
    suicidalIdeation,
    pleasantEvents,
    difficultEvents,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLog &&
          other.dayKey == this.dayKey &&
          other.distress == this.distress &&
          other.selfCompassion == this.selfCompassion &&
          other.dissociation == this.dissociation &&
          other.suicidalIdeation == this.suicidalIdeation &&
          other.pleasantEvents == this.pleasantEvents &&
          other.difficultEvents == this.difficultEvents);
}

class DailyLogsCompanion extends UpdateCompanion<DailyLog> {
  final Value<int> dayKey;
  final Value<int> distress;
  final Value<int> selfCompassion;
  final Value<int> dissociation;
  final Value<int> suicidalIdeation;
  final Value<String> pleasantEvents;
  final Value<String> difficultEvents;
  const DailyLogsCompanion({
    this.dayKey = const Value.absent(),
    this.distress = const Value.absent(),
    this.selfCompassion = const Value.absent(),
    this.dissociation = const Value.absent(),
    this.suicidalIdeation = const Value.absent(),
    this.pleasantEvents = const Value.absent(),
    this.difficultEvents = const Value.absent(),
  });
  DailyLogsCompanion.insert({
    this.dayKey = const Value.absent(),
    this.distress = const Value.absent(),
    this.selfCompassion = const Value.absent(),
    this.dissociation = const Value.absent(),
    this.suicidalIdeation = const Value.absent(),
    this.pleasantEvents = const Value.absent(),
    this.difficultEvents = const Value.absent(),
  });
  static Insertable<DailyLog> custom({
    Expression<int>? dayKey,
    Expression<int>? distress,
    Expression<int>? selfCompassion,
    Expression<int>? dissociation,
    Expression<int>? suicidalIdeation,
    Expression<String>? pleasantEvents,
    Expression<String>? difficultEvents,
  }) {
    return RawValuesInsertable({
      if (dayKey != null) 'day_key': dayKey,
      if (distress != null) 'distress': distress,
      if (selfCompassion != null) 'self_compassion': selfCompassion,
      if (dissociation != null) 'dissociation': dissociation,
      if (suicidalIdeation != null) 'suicidal_ideation': suicidalIdeation,
      if (pleasantEvents != null) 'pleasant_events': pleasantEvents,
      if (difficultEvents != null) 'difficult_events': difficultEvents,
    });
  }

  DailyLogsCompanion copyWith({
    Value<int>? dayKey,
    Value<int>? distress,
    Value<int>? selfCompassion,
    Value<int>? dissociation,
    Value<int>? suicidalIdeation,
    Value<String>? pleasantEvents,
    Value<String>? difficultEvents,
  }) {
    return DailyLogsCompanion(
      dayKey: dayKey ?? this.dayKey,
      distress: distress ?? this.distress,
      selfCompassion: selfCompassion ?? this.selfCompassion,
      dissociation: dissociation ?? this.dissociation,
      suicidalIdeation: suicidalIdeation ?? this.suicidalIdeation,
      pleasantEvents: pleasantEvents ?? this.pleasantEvents,
      difficultEvents: difficultEvents ?? this.difficultEvents,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dayKey.present) {
      map['day_key'] = Variable<int>(dayKey.value);
    }
    if (distress.present) {
      map['distress'] = Variable<int>(distress.value);
    }
    if (selfCompassion.present) {
      map['self_compassion'] = Variable<int>(selfCompassion.value);
    }
    if (dissociation.present) {
      map['dissociation'] = Variable<int>(dissociation.value);
    }
    if (suicidalIdeation.present) {
      map['suicidal_ideation'] = Variable<int>(suicidalIdeation.value);
    }
    if (pleasantEvents.present) {
      map['pleasant_events'] = Variable<String>(pleasantEvents.value);
    }
    if (difficultEvents.present) {
      map['difficult_events'] = Variable<String>(difficultEvents.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogsCompanion(')
          ..write('dayKey: $dayKey, ')
          ..write('distress: $distress, ')
          ..write('selfCompassion: $selfCompassion, ')
          ..write('dissociation: $dissociation, ')
          ..write('suicidalIdeation: $suicidalIdeation, ')
          ..write('pleasantEvents: $pleasantEvents, ')
          ..write('difficultEvents: $difficultEvents')
          ..write(')'))
        .toString();
  }
}

class $TensionLogsTable extends TensionLogs
    with TableInfo<$TensionLogsTable, TensionLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TensionLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayKeyMeta = const VerificationMeta('dayKey');
  @override
  late final GeneratedColumn<int> dayKey = GeneratedColumn<int>(
    'day_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tensionMeta = const VerificationMeta(
    'tension',
  );
  @override
  late final GeneratedColumn<int> tension = GeneratedColumn<int>(
    'tension',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedAtMillisMeta = const VerificationMeta(
    'loggedAtMillis',
  );
  @override
  late final GeneratedColumn<int> loggedAtMillis = GeneratedColumn<int>(
    'logged_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [dayKey, hour, tension, loggedAtMillis];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tension_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TensionLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day_key')) {
      context.handle(
        _dayKeyMeta,
        dayKey.isAcceptableOrUnknown(data['day_key']!, _dayKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dayKeyMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('tension')) {
      context.handle(
        _tensionMeta,
        tension.isAcceptableOrUnknown(data['tension']!, _tensionMeta),
      );
    } else if (isInserting) {
      context.missing(_tensionMeta);
    }
    if (data.containsKey('logged_at_millis')) {
      context.handle(
        _loggedAtMillisMeta,
        loggedAtMillis.isAcceptableOrUnknown(
          data['logged_at_millis']!,
          _loggedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dayKey, hour};
  @override
  TensionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TensionLog(
      dayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_key'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      tension: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tension'],
      )!,
      loggedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at_millis'],
      )!,
    );
  }

  @override
  $TensionLogsTable createAlias(String alias) {
    return $TensionLogsTable(attachedDatabase, alias);
  }
}

class TensionLog extends DataClass implements Insertable<TensionLog> {
  final int dayKey;
  final int hour;
  final int tension;
  final int loggedAtMillis;
  const TensionLog({
    required this.dayKey,
    required this.hour,
    required this.tension,
    required this.loggedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day_key'] = Variable<int>(dayKey);
    map['hour'] = Variable<int>(hour);
    map['tension'] = Variable<int>(tension);
    map['logged_at_millis'] = Variable<int>(loggedAtMillis);
    return map;
  }

  TensionLogsCompanion toCompanion(bool nullToAbsent) {
    return TensionLogsCompanion(
      dayKey: Value(dayKey),
      hour: Value(hour),
      tension: Value(tension),
      loggedAtMillis: Value(loggedAtMillis),
    );
  }

  factory TensionLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TensionLog(
      dayKey: serializer.fromJson<int>(json['dayKey']),
      hour: serializer.fromJson<int>(json['hour']),
      tension: serializer.fromJson<int>(json['tension']),
      loggedAtMillis: serializer.fromJson<int>(json['loggedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dayKey': serializer.toJson<int>(dayKey),
      'hour': serializer.toJson<int>(hour),
      'tension': serializer.toJson<int>(tension),
      'loggedAtMillis': serializer.toJson<int>(loggedAtMillis),
    };
  }

  TensionLog copyWith({
    int? dayKey,
    int? hour,
    int? tension,
    int? loggedAtMillis,
  }) => TensionLog(
    dayKey: dayKey ?? this.dayKey,
    hour: hour ?? this.hour,
    tension: tension ?? this.tension,
    loggedAtMillis: loggedAtMillis ?? this.loggedAtMillis,
  );
  TensionLog copyWithCompanion(TensionLogsCompanion data) {
    return TensionLog(
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      hour: data.hour.present ? data.hour.value : this.hour,
      tension: data.tension.present ? data.tension.value : this.tension,
      loggedAtMillis: data.loggedAtMillis.present
          ? data.loggedAtMillis.value
          : this.loggedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TensionLog(')
          ..write('dayKey: $dayKey, ')
          ..write('hour: $hour, ')
          ..write('tension: $tension, ')
          ..write('loggedAtMillis: $loggedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dayKey, hour, tension, loggedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TensionLog &&
          other.dayKey == this.dayKey &&
          other.hour == this.hour &&
          other.tension == this.tension &&
          other.loggedAtMillis == this.loggedAtMillis);
}

class TensionLogsCompanion extends UpdateCompanion<TensionLog> {
  final Value<int> dayKey;
  final Value<int> hour;
  final Value<int> tension;
  final Value<int> loggedAtMillis;
  final Value<int> rowid;
  const TensionLogsCompanion({
    this.dayKey = const Value.absent(),
    this.hour = const Value.absent(),
    this.tension = const Value.absent(),
    this.loggedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TensionLogsCompanion.insert({
    required int dayKey,
    required int hour,
    required int tension,
    required int loggedAtMillis,
    this.rowid = const Value.absent(),
  }) : dayKey = Value(dayKey),
       hour = Value(hour),
       tension = Value(tension),
       loggedAtMillis = Value(loggedAtMillis);
  static Insertable<TensionLog> custom({
    Expression<int>? dayKey,
    Expression<int>? hour,
    Expression<int>? tension,
    Expression<int>? loggedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dayKey != null) 'day_key': dayKey,
      if (hour != null) 'hour': hour,
      if (tension != null) 'tension': tension,
      if (loggedAtMillis != null) 'logged_at_millis': loggedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TensionLogsCompanion copyWith({
    Value<int>? dayKey,
    Value<int>? hour,
    Value<int>? tension,
    Value<int>? loggedAtMillis,
    Value<int>? rowid,
  }) {
    return TensionLogsCompanion(
      dayKey: dayKey ?? this.dayKey,
      hour: hour ?? this.hour,
      tension: tension ?? this.tension,
      loggedAtMillis: loggedAtMillis ?? this.loggedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dayKey.present) {
      map['day_key'] = Variable<int>(dayKey.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (tension.present) {
      map['tension'] = Variable<int>(tension.value);
    }
    if (loggedAtMillis.present) {
      map['logged_at_millis'] = Variable<int>(loggedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TensionLogsCompanion(')
          ..write('dayKey: $dayKey, ')
          ..write('hour: $hour, ')
          ..write('tension: $tension, ')
          ..write('loggedAtMillis: $loggedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$LogbookDatabase extends GeneratedDatabase {
  _$LogbookDatabase(QueryExecutor e) : super(e);
  $LogbookDatabaseManager get managers => $LogbookDatabaseManager(this);
  late final $LogbookSettingsTable logbookSettings = $LogbookSettingsTable(
    this,
  );
  late final $CrisisAnalysesTable crisisAnalyses = $CrisisAnalysesTable(this);
  late final $DailyLogsTable dailyLogs = $DailyLogsTable(this);
  late final $TensionLogsTable tensionLogs = $TensionLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    logbookSettings,
    crisisAnalyses,
    dailyLogs,
    tensionLogs,
  ];
}

typedef $$LogbookSettingsTableCreateCompanionBuilder =
    LogbookSettingsCompanion Function({
      Value<int> id,
      Value<int> dayStartHour,
      Value<String> targetBehaviors,
      Value<String> skills,
      Value<bool> hydrationTracked,
      Value<int> sleepHours,
      Value<int> crisisPopupWindowMinutes,
      Value<bool> showCrisisContacts,
    });
typedef $$LogbookSettingsTableUpdateCompanionBuilder =
    LogbookSettingsCompanion Function({
      Value<int> id,
      Value<int> dayStartHour,
      Value<String> targetBehaviors,
      Value<String> skills,
      Value<bool> hydrationTracked,
      Value<int> sleepHours,
      Value<int> crisisPopupWindowMinutes,
      Value<bool> showCrisisContacts,
    });

class $$LogbookSettingsTableFilterComposer
    extends Composer<_$LogbookDatabase, $LogbookSettingsTable> {
  $$LogbookSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayStartHour => $composableBuilder(
    column: $table.dayStartHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetBehaviors => $composableBuilder(
    column: $table.targetBehaviors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skills => $composableBuilder(
    column: $table.skills,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hydrationTracked => $composableBuilder(
    column: $table.hydrationTracked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get crisisPopupWindowMinutes => $composableBuilder(
    column: $table.crisisPopupWindowMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showCrisisContacts => $composableBuilder(
    column: $table.showCrisisContacts,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LogbookSettingsTableOrderingComposer
    extends Composer<_$LogbookDatabase, $LogbookSettingsTable> {
  $$LogbookSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayStartHour => $composableBuilder(
    column: $table.dayStartHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetBehaviors => $composableBuilder(
    column: $table.targetBehaviors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skills => $composableBuilder(
    column: $table.skills,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hydrationTracked => $composableBuilder(
    column: $table.hydrationTracked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get crisisPopupWindowMinutes => $composableBuilder(
    column: $table.crisisPopupWindowMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showCrisisContacts => $composableBuilder(
    column: $table.showCrisisContacts,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LogbookSettingsTableAnnotationComposer
    extends Composer<_$LogbookDatabase, $LogbookSettingsTable> {
  $$LogbookSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dayStartHour => $composableBuilder(
    column: $table.dayStartHour,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetBehaviors => $composableBuilder(
    column: $table.targetBehaviors,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skills =>
      $composableBuilder(column: $table.skills, builder: (column) => column);

  GeneratedColumn<bool> get hydrationTracked => $composableBuilder(
    column: $table.hydrationTracked,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => column,
  );

  GeneratedColumn<int> get crisisPopupWindowMinutes => $composableBuilder(
    column: $table.crisisPopupWindowMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showCrisisContacts => $composableBuilder(
    column: $table.showCrisisContacts,
    builder: (column) => column,
  );
}

class $$LogbookSettingsTableTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          $LogbookSettingsTable,
          LogbookSetting,
          $$LogbookSettingsTableFilterComposer,
          $$LogbookSettingsTableOrderingComposer,
          $$LogbookSettingsTableAnnotationComposer,
          $$LogbookSettingsTableCreateCompanionBuilder,
          $$LogbookSettingsTableUpdateCompanionBuilder,
          (
            LogbookSetting,
            BaseReferences<
              _$LogbookDatabase,
              $LogbookSettingsTable,
              LogbookSetting
            >,
          ),
          LogbookSetting,
          PrefetchHooks Function()
        > {
  $$LogbookSettingsTableTableManager(
    _$LogbookDatabase db,
    $LogbookSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogbookSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogbookSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogbookSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dayStartHour = const Value.absent(),
                Value<String> targetBehaviors = const Value.absent(),
                Value<String> skills = const Value.absent(),
                Value<bool> hydrationTracked = const Value.absent(),
                Value<int> sleepHours = const Value.absent(),
                Value<int> crisisPopupWindowMinutes = const Value.absent(),
                Value<bool> showCrisisContacts = const Value.absent(),
              }) => LogbookSettingsCompanion(
                id: id,
                dayStartHour: dayStartHour,
                targetBehaviors: targetBehaviors,
                skills: skills,
                hydrationTracked: hydrationTracked,
                sleepHours: sleepHours,
                crisisPopupWindowMinutes: crisisPopupWindowMinutes,
                showCrisisContacts: showCrisisContacts,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dayStartHour = const Value.absent(),
                Value<String> targetBehaviors = const Value.absent(),
                Value<String> skills = const Value.absent(),
                Value<bool> hydrationTracked = const Value.absent(),
                Value<int> sleepHours = const Value.absent(),
                Value<int> crisisPopupWindowMinutes = const Value.absent(),
                Value<bool> showCrisisContacts = const Value.absent(),
              }) => LogbookSettingsCompanion.insert(
                id: id,
                dayStartHour: dayStartHour,
                targetBehaviors: targetBehaviors,
                skills: skills,
                hydrationTracked: hydrationTracked,
                sleepHours: sleepHours,
                crisisPopupWindowMinutes: crisisPopupWindowMinutes,
                showCrisisContacts: showCrisisContacts,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LogbookSettingsTable, LogbookSetting>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    $LogbookSettingsTable,
                    LogbookSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LogbookSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      $LogbookSettingsTable,
      LogbookSetting,
      $$LogbookSettingsTableFilterComposer,
      $$LogbookSettingsTableOrderingComposer,
      $$LogbookSettingsTableAnnotationComposer,
      $$LogbookSettingsTableCreateCompanionBuilder,
      $$LogbookSettingsTableUpdateCompanionBuilder,
      (
        LogbookSetting,
        BaseReferences<
          _$LogbookDatabase,
          $LogbookSettingsTable,
          LogbookSetting
        >,
      ),
      LogbookSetting,
      PrefetchHooks Function()
    >;
typedef $$CrisisAnalysesTableCreateCompanionBuilder =
    CrisisAnalysesCompanion Function({
      required String crisisKey,
      required int dayKey,
      required int hour,
      required int tension,
      Value<String> situation,
      Value<String> thoughts,
      Value<String> feelings,
      Value<String> behavior,
      Value<String> consequences,
      Value<int> rowid,
    });
typedef $$CrisisAnalysesTableUpdateCompanionBuilder =
    CrisisAnalysesCompanion Function({
      Value<String> crisisKey,
      Value<int> dayKey,
      Value<int> hour,
      Value<int> tension,
      Value<String> situation,
      Value<String> thoughts,
      Value<String> feelings,
      Value<String> behavior,
      Value<String> consequences,
      Value<int> rowid,
    });

class $$CrisisAnalysesTableFilterComposer
    extends Composer<_$LogbookDatabase, $CrisisAnalysesTable> {
  $$CrisisAnalysesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get crisisKey => $composableBuilder(
    column: $table.crisisKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tension => $composableBuilder(
    column: $table.tension,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get situation => $composableBuilder(
    column: $table.situation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thoughts => $composableBuilder(
    column: $table.thoughts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feelings => $composableBuilder(
    column: $table.feelings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get behavior => $composableBuilder(
    column: $table.behavior,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consequences => $composableBuilder(
    column: $table.consequences,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CrisisAnalysesTableOrderingComposer
    extends Composer<_$LogbookDatabase, $CrisisAnalysesTable> {
  $$CrisisAnalysesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get crisisKey => $composableBuilder(
    column: $table.crisisKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tension => $composableBuilder(
    column: $table.tension,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get situation => $composableBuilder(
    column: $table.situation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thoughts => $composableBuilder(
    column: $table.thoughts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feelings => $composableBuilder(
    column: $table.feelings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get behavior => $composableBuilder(
    column: $table.behavior,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consequences => $composableBuilder(
    column: $table.consequences,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CrisisAnalysesTableAnnotationComposer
    extends Composer<_$LogbookDatabase, $CrisisAnalysesTable> {
  $$CrisisAnalysesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get crisisKey =>
      $composableBuilder(column: $table.crisisKey, builder: (column) => column);

  GeneratedColumn<int> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get tension =>
      $composableBuilder(column: $table.tension, builder: (column) => column);

  GeneratedColumn<String> get situation =>
      $composableBuilder(column: $table.situation, builder: (column) => column);

  GeneratedColumn<String> get thoughts =>
      $composableBuilder(column: $table.thoughts, builder: (column) => column);

  GeneratedColumn<String> get feelings =>
      $composableBuilder(column: $table.feelings, builder: (column) => column);

  GeneratedColumn<String> get behavior =>
      $composableBuilder(column: $table.behavior, builder: (column) => column);

  GeneratedColumn<String> get consequences => $composableBuilder(
    column: $table.consequences,
    builder: (column) => column,
  );
}

class $$CrisisAnalysesTableTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          $CrisisAnalysesTable,
          CrisisAnalyse,
          $$CrisisAnalysesTableFilterComposer,
          $$CrisisAnalysesTableOrderingComposer,
          $$CrisisAnalysesTableAnnotationComposer,
          $$CrisisAnalysesTableCreateCompanionBuilder,
          $$CrisisAnalysesTableUpdateCompanionBuilder,
          (
            CrisisAnalyse,
            BaseReferences<
              _$LogbookDatabase,
              $CrisisAnalysesTable,
              CrisisAnalyse
            >,
          ),
          CrisisAnalyse,
          PrefetchHooks Function()
        > {
  $$CrisisAnalysesTableTableManager(
    _$LogbookDatabase db,
    $CrisisAnalysesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CrisisAnalysesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CrisisAnalysesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CrisisAnalysesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> crisisKey = const Value.absent(),
                Value<int> dayKey = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> tension = const Value.absent(),
                Value<String> situation = const Value.absent(),
                Value<String> thoughts = const Value.absent(),
                Value<String> feelings = const Value.absent(),
                Value<String> behavior = const Value.absent(),
                Value<String> consequences = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CrisisAnalysesCompanion(
                crisisKey: crisisKey,
                dayKey: dayKey,
                hour: hour,
                tension: tension,
                situation: situation,
                thoughts: thoughts,
                feelings: feelings,
                behavior: behavior,
                consequences: consequences,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String crisisKey,
                required int dayKey,
                required int hour,
                required int tension,
                Value<String> situation = const Value.absent(),
                Value<String> thoughts = const Value.absent(),
                Value<String> feelings = const Value.absent(),
                Value<String> behavior = const Value.absent(),
                Value<String> consequences = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CrisisAnalysesCompanion.insert(
                crisisKey: crisisKey,
                dayKey: dayKey,
                hour: hour,
                tension: tension,
                situation: situation,
                thoughts: thoughts,
                feelings: feelings,
                behavior: behavior,
                consequences: consequences,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CrisisAnalysesTable, CrisisAnalyse>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    $CrisisAnalysesTable,
                    CrisisAnalyse
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CrisisAnalysesTableProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      $CrisisAnalysesTable,
      CrisisAnalyse,
      $$CrisisAnalysesTableFilterComposer,
      $$CrisisAnalysesTableOrderingComposer,
      $$CrisisAnalysesTableAnnotationComposer,
      $$CrisisAnalysesTableCreateCompanionBuilder,
      $$CrisisAnalysesTableUpdateCompanionBuilder,
      (
        CrisisAnalyse,
        BaseReferences<_$LogbookDatabase, $CrisisAnalysesTable, CrisisAnalyse>,
      ),
      CrisisAnalyse,
      PrefetchHooks Function()
    >;
typedef $$DailyLogsTableCreateCompanionBuilder = DailyLogsCompanion Function({
  Value<int> dayKey,
  Value<int> distress,
  Value<int> selfCompassion,
  Value<int> dissociation,
  Value<int> suicidalIdeation,
  Value<String> pleasantEvents,
  Value<String> difficultEvents,
});
typedef $$DailyLogsTableUpdateCompanionBuilder = DailyLogsCompanion Function({
  Value<int> dayKey,
  Value<int> distress,
  Value<int> selfCompassion,
  Value<int> dissociation,
  Value<int> suicidalIdeation,
  Value<String> pleasantEvents,
  Value<String> difficultEvents,
});

class $$DailyLogsTableFilterComposer
    extends Composer<_$LogbookDatabase, $DailyLogsTable> {
  $$DailyLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distress => $composableBuilder(
    column: $table.distress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selfCompassion => $composableBuilder(
    column: $table.selfCompassion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dissociation => $composableBuilder(
    column: $table.dissociation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get suicidalIdeation => $composableBuilder(
    column: $table.suicidalIdeation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pleasantEvents => $composableBuilder(
    column: $table.pleasantEvents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficultEvents => $composableBuilder(
    column: $table.difficultEvents,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyLogsTableOrderingComposer
    extends Composer<_$LogbookDatabase, $DailyLogsTable> {
  $$DailyLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distress => $composableBuilder(
    column: $table.distress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selfCompassion => $composableBuilder(
    column: $table.selfCompassion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dissociation => $composableBuilder(
    column: $table.dissociation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get suicidalIdeation => $composableBuilder(
    column: $table.suicidalIdeation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pleasantEvents => $composableBuilder(
    column: $table.pleasantEvents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficultEvents => $composableBuilder(
    column: $table.difficultEvents,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyLogsTableAnnotationComposer
    extends Composer<_$LogbookDatabase, $DailyLogsTable> {
  $$DailyLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<int> get distress =>
      $composableBuilder(column: $table.distress, builder: (column) => column);

  GeneratedColumn<int> get selfCompassion => $composableBuilder(
    column: $table.selfCompassion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dissociation => $composableBuilder(
    column: $table.dissociation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get suicidalIdeation => $composableBuilder(
    column: $table.suicidalIdeation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pleasantEvents => $composableBuilder(
    column: $table.pleasantEvents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get difficultEvents => $composableBuilder(
    column: $table.difficultEvents,
    builder: (column) => column,
  );
}

class $$DailyLogsTableTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          $DailyLogsTable,
          DailyLog,
          $$DailyLogsTableFilterComposer,
          $$DailyLogsTableOrderingComposer,
          $$DailyLogsTableAnnotationComposer,
          $$DailyLogsTableCreateCompanionBuilder,
          $$DailyLogsTableUpdateCompanionBuilder,
          (
            DailyLog,
            BaseReferences<_$LogbookDatabase, $DailyLogsTable, DailyLog>,
          ),
          DailyLog,
          PrefetchHooks Function()
        > {
  $$DailyLogsTableTableManager(_$LogbookDatabase db, $DailyLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dayKey = const Value.absent(),
                Value<int> distress = const Value.absent(),
                Value<int> selfCompassion = const Value.absent(),
                Value<int> dissociation = const Value.absent(),
                Value<int> suicidalIdeation = const Value.absent(),
                Value<String> pleasantEvents = const Value.absent(),
                Value<String> difficultEvents = const Value.absent(),
              }) => DailyLogsCompanion(
                dayKey: dayKey,
                distress: distress,
                selfCompassion: selfCompassion,
                dissociation: dissociation,
                suicidalIdeation: suicidalIdeation,
                pleasantEvents: pleasantEvents,
                difficultEvents: difficultEvents,
              ),
          createCompanionCallback:
              ({
                Value<int> dayKey = const Value.absent(),
                Value<int> distress = const Value.absent(),
                Value<int> selfCompassion = const Value.absent(),
                Value<int> dissociation = const Value.absent(),
                Value<int> suicidalIdeation = const Value.absent(),
                Value<String> pleasantEvents = const Value.absent(),
                Value<String> difficultEvents = const Value.absent(),
              }) => DailyLogsCompanion.insert(
                dayKey: dayKey,
                distress: distress,
                selfCompassion: selfCompassion,
                dissociation: dissociation,
                suicidalIdeation: suicidalIdeation,
                pleasantEvents: pleasantEvents,
                difficultEvents: difficultEvents,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailyLogsTable, DailyLog>(table),
                  BaseReferences<_$LogbookDatabase, $DailyLogsTable, DailyLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      $DailyLogsTable,
      DailyLog,
      $$DailyLogsTableFilterComposer,
      $$DailyLogsTableOrderingComposer,
      $$DailyLogsTableAnnotationComposer,
      $$DailyLogsTableCreateCompanionBuilder,
      $$DailyLogsTableUpdateCompanionBuilder,
      (DailyLog, BaseReferences<_$LogbookDatabase, $DailyLogsTable, DailyLog>),
      DailyLog,
      PrefetchHooks Function()
    >;
typedef $$TensionLogsTableCreateCompanionBuilder =
    TensionLogsCompanion Function({
      required int dayKey,
      required int hour,
      required int tension,
      required int loggedAtMillis,
      Value<int> rowid,
    });
typedef $$TensionLogsTableUpdateCompanionBuilder =
    TensionLogsCompanion Function({
      Value<int> dayKey,
      Value<int> hour,
      Value<int> tension,
      Value<int> loggedAtMillis,
      Value<int> rowid,
    });

class $$TensionLogsTableFilterComposer
    extends Composer<_$LogbookDatabase, $TensionLogsTable> {
  $$TensionLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tension => $composableBuilder(
    column: $table.tension,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loggedAtMillis => $composableBuilder(
    column: $table.loggedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TensionLogsTableOrderingComposer
    extends Composer<_$LogbookDatabase, $TensionLogsTable> {
  $$TensionLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dayKey => $composableBuilder(
    column: $table.dayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tension => $composableBuilder(
    column: $table.tension,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loggedAtMillis => $composableBuilder(
    column: $table.loggedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TensionLogsTableAnnotationComposer
    extends Composer<_$LogbookDatabase, $TensionLogsTable> {
  $$TensionLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dayKey =>
      $composableBuilder(column: $table.dayKey, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get tension =>
      $composableBuilder(column: $table.tension, builder: (column) => column);

  GeneratedColumn<int> get loggedAtMillis => $composableBuilder(
    column: $table.loggedAtMillis,
    builder: (column) => column,
  );
}

class $$TensionLogsTableTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          $TensionLogsTable,
          TensionLog,
          $$TensionLogsTableFilterComposer,
          $$TensionLogsTableOrderingComposer,
          $$TensionLogsTableAnnotationComposer,
          $$TensionLogsTableCreateCompanionBuilder,
          $$TensionLogsTableUpdateCompanionBuilder,
          (
            TensionLog,
            BaseReferences<_$LogbookDatabase, $TensionLogsTable, TensionLog>,
          ),
          TensionLog,
          PrefetchHooks Function()
        > {
  $$TensionLogsTableTableManager(_$LogbookDatabase db, $TensionLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TensionLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TensionLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TensionLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dayKey = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> tension = const Value.absent(),
                Value<int> loggedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TensionLogsCompanion(
                dayKey: dayKey,
                hour: hour,
                tension: tension,
                loggedAtMillis: loggedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int dayKey,
                required int hour,
                required int tension,
                required int loggedAtMillis,
                Value<int> rowid = const Value.absent(),
              }) => TensionLogsCompanion.insert(
                dayKey: dayKey,
                hour: hour,
                tension: tension,
                loggedAtMillis: loggedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TensionLogsTable, TensionLog>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    $TensionLogsTable,
                    TensionLog
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TensionLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      $TensionLogsTable,
      TensionLog,
      $$TensionLogsTableFilterComposer,
      $$TensionLogsTableOrderingComposer,
      $$TensionLogsTableAnnotationComposer,
      $$TensionLogsTableCreateCompanionBuilder,
      $$TensionLogsTableUpdateCompanionBuilder,
      (
        TensionLog,
        BaseReferences<_$LogbookDatabase, $TensionLogsTable, TensionLog>,
      ),
      TensionLog,
      PrefetchHooks Function()
    >;

class $LogbookDatabaseManager {
  final _$LogbookDatabase _db;
  $LogbookDatabaseManager(this._db);
  $$LogbookSettingsTableTableManager get logbookSettings =>
      $$LogbookSettingsTableTableManager(_db, _db.logbookSettings);
  $$CrisisAnalysesTableTableManager get crisisAnalyses =>
      $$CrisisAnalysesTableTableManager(_db, _db.crisisAnalyses);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db, _db.dailyLogs);
  $$TensionLogsTableTableManager get tensionLogs =>
      $$TensionLogsTableTableManager(_db, _db.tensionLogs);
}
