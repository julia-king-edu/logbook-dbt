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
    defaultValue: const Constant('["Selbstverletzung"]'),
  );
  static const VerificationMeta _skillsMeta = const VerificationMeta('skills');
  @override
  late final GeneratedColumn<String> skills = GeneratedColumn<String>(
    'skills',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('["Gedankenstopp"]'),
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
  static const VerificationMeta _trustedContactNumberMeta =
      const VerificationMeta('trustedContactNumber');
  @override
  late final GeneratedColumn<String> trustedContactNumber =
      GeneratedColumn<String>(
        'trusted_contact_number',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _crisisHotlineNumberMeta =
      const VerificationMeta('crisisHotlineNumber');
  @override
  late final GeneratedColumn<String> crisisHotlineNumber =
      GeneratedColumn<String>(
        'crisis_hotline_number',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system_material_you'),
  );
  static const VerificationMeta _logLayoutJsonMeta = const VerificationMeta(
    'logLayoutJson',
  );
  @override
  late final GeneratedColumn<String> logLayoutJson = GeneratedColumn<String>(
    'log_layout_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _skillsLibraryJsonMeta = const VerificationMeta(
    'skillsLibraryJson',
  );
  @override
  late final GeneratedColumn<String> skillsLibraryJson =
      GeneratedColumn<String>(
        'skills_library_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _checkInTimesJsonMeta = const VerificationMeta(
    'checkInTimesJson',
  );
  @override
  late final GeneratedColumn<String> checkInTimesJson = GeneratedColumn<String>(
    'check_in_times_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyGoalMorningTimesMeta =
      const VerificationMeta('dailyGoalMorningTimes');
  @override
  late final GeneratedColumn<String> dailyGoalMorningTimes =
      GeneratedColumn<String>(
        'daily_goal_morning_times',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('["06:00"]'),
      );
  static const VerificationMeta _dailyGoalEveningTimesMeta =
      const VerificationMeta('dailyGoalEveningTimes');
  @override
  late final GeneratedColumn<String> dailyGoalEveningTimes =
      GeneratedColumn<String>(
        'daily_goal_evening_times',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _curveReminderTimesMeta =
      const VerificationMeta('curveReminderTimes');
  @override
  late final GeneratedColumn<String> curveReminderTimes =
      GeneratedColumn<String>(
        'curve_reminder_times',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('["10:00","17:00"]'),
      );
  static const VerificationMeta _defaultTabMeta = const VerificationMeta(
    'defaultTab',
  );
  @override
  late final GeneratedColumn<String> defaultTab = GeneratedColumn<String>(
    'default_tab',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('curve'),
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _userNamePromptedMeta = const VerificationMeta(
    'userNamePrompted',
  );
  @override
  late final GeneratedColumn<bool> userNamePrompted = GeneratedColumn<bool>(
    'user_name_prompted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("user_name_prompted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _curveLockModeMeta = const VerificationMeta(
    'curveLockMode',
  );
  @override
  late final GeneratedColumn<String> curveLockMode = GeneratedColumn<String>(
    'curve_lock_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('on_if_entry'),
  );
  static const VerificationMeta _goalsLockModeMeta = const VerificationMeta(
    'goalsLockMode',
  );
  @override
  late final GeneratedColumn<String> goalsLockMode = GeneratedColumn<String>(
    'goals_lock_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('empty_unlocked'),
  );
  static const VerificationMeta _logLockModeMeta = const VerificationMeta(
    'logLockMode',
  );
  @override
  late final GeneratedColumn<String> logLockMode = GeneratedColumn<String>(
    'log_lock_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('past_days'),
  );
  static const VerificationMeta _reviewSettingsJsonMeta =
      const VerificationMeta('reviewSettingsJson');
  @override
  late final GeneratedColumn<String> reviewSettingsJson =
      GeneratedColumn<String>(
        'review_settings_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayStartHour,
    targetBehaviors,
    skills,
    crisisPopupWindowMinutes,
    showCrisisContacts,
    trustedContactNumber,
    crisisHotlineNumber,
    languageCode,
    themeMode,
    logLayoutJson,
    skillsLibraryJson,
    checkInTimesJson,
    dailyGoalMorningTimes,
    dailyGoalEveningTimes,
    curveReminderTimes,
    defaultTab,
    userName,
    userNamePrompted,
    curveLockMode,
    goalsLockMode,
    logLockMode,
    reviewSettingsJson,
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
    if (data.containsKey('trusted_contact_number')) {
      context.handle(
        _trustedContactNumberMeta,
        trustedContactNumber.isAcceptableOrUnknown(
          data['trusted_contact_number']!,
          _trustedContactNumberMeta,
        ),
      );
    }
    if (data.containsKey('crisis_hotline_number')) {
      context.handle(
        _crisisHotlineNumberMeta,
        crisisHotlineNumber.isAcceptableOrUnknown(
          data['crisis_hotline_number']!,
          _crisisHotlineNumberMeta,
        ),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('log_layout_json')) {
      context.handle(
        _logLayoutJsonMeta,
        logLayoutJson.isAcceptableOrUnknown(
          data['log_layout_json']!,
          _logLayoutJsonMeta,
        ),
      );
    }
    if (data.containsKey('skills_library_json')) {
      context.handle(
        _skillsLibraryJsonMeta,
        skillsLibraryJson.isAcceptableOrUnknown(
          data['skills_library_json']!,
          _skillsLibraryJsonMeta,
        ),
      );
    }
    if (data.containsKey('check_in_times_json')) {
      context.handle(
        _checkInTimesJsonMeta,
        checkInTimesJson.isAcceptableOrUnknown(
          data['check_in_times_json']!,
          _checkInTimesJsonMeta,
        ),
      );
    }
    if (data.containsKey('daily_goal_morning_times')) {
      context.handle(
        _dailyGoalMorningTimesMeta,
        dailyGoalMorningTimes.isAcceptableOrUnknown(
          data['daily_goal_morning_times']!,
          _dailyGoalMorningTimesMeta,
        ),
      );
    }
    if (data.containsKey('daily_goal_evening_times')) {
      context.handle(
        _dailyGoalEveningTimesMeta,
        dailyGoalEveningTimes.isAcceptableOrUnknown(
          data['daily_goal_evening_times']!,
          _dailyGoalEveningTimesMeta,
        ),
      );
    }
    if (data.containsKey('curve_reminder_times')) {
      context.handle(
        _curveReminderTimesMeta,
        curveReminderTimes.isAcceptableOrUnknown(
          data['curve_reminder_times']!,
          _curveReminderTimesMeta,
        ),
      );
    }
    if (data.containsKey('default_tab')) {
      context.handle(
        _defaultTabMeta,
        defaultTab.isAcceptableOrUnknown(data['default_tab']!, _defaultTabMeta),
      );
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    }
    if (data.containsKey('user_name_prompted')) {
      context.handle(
        _userNamePromptedMeta,
        userNamePrompted.isAcceptableOrUnknown(
          data['user_name_prompted']!,
          _userNamePromptedMeta,
        ),
      );
    }
    if (data.containsKey('curve_lock_mode')) {
      context.handle(
        _curveLockModeMeta,
        curveLockMode.isAcceptableOrUnknown(
          data['curve_lock_mode']!,
          _curveLockModeMeta,
        ),
      );
    }
    if (data.containsKey('goals_lock_mode')) {
      context.handle(
        _goalsLockModeMeta,
        goalsLockMode.isAcceptableOrUnknown(
          data['goals_lock_mode']!,
          _goalsLockModeMeta,
        ),
      );
    }
    if (data.containsKey('log_lock_mode')) {
      context.handle(
        _logLockModeMeta,
        logLockMode.isAcceptableOrUnknown(
          data['log_lock_mode']!,
          _logLockModeMeta,
        ),
      );
    }
    if (data.containsKey('review_settings_json')) {
      context.handle(
        _reviewSettingsJsonMeta,
        reviewSettingsJson.isAcceptableOrUnknown(
          data['review_settings_json']!,
          _reviewSettingsJsonMeta,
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
      crisisPopupWindowMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crisis_popup_window_minutes'],
      )!,
      showCrisisContacts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_crisis_contacts'],
      )!,
      trustedContactNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trusted_contact_number'],
      )!,
      crisisHotlineNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crisis_hotline_number'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      ),
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      logLayoutJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_layout_json'],
      )!,
      skillsLibraryJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skills_library_json'],
      )!,
      checkInTimesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_in_times_json'],
      ),
      dailyGoalMorningTimes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_goal_morning_times'],
      )!,
      dailyGoalEveningTimes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_goal_evening_times'],
      )!,
      curveReminderTimes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}curve_reminder_times'],
      )!,
      defaultTab: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_tab'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      userNamePrompted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}user_name_prompted'],
      )!,
      curveLockMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}curve_lock_mode'],
      )!,
      goalsLockMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goals_lock_mode'],
      )!,
      logLockMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_lock_mode'],
      )!,
      reviewSettingsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_settings_json'],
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
  final int crisisPopupWindowMinutes;
  final bool showCrisisContacts;
  final String trustedContactNumber;
  final String crisisHotlineNumber;
  final String? languageCode;
  final String themeMode;
  final String logLayoutJson;
  final String skillsLibraryJson;
  final String? checkInTimesJson;
  final String dailyGoalMorningTimes;
  final String dailyGoalEveningTimes;
  final String curveReminderTimes;
  final String defaultTab;
  final String userName;
  final bool userNamePrompted;
  final String curveLockMode;
  final String goalsLockMode;
  final String logLockMode;
  final String reviewSettingsJson;
  const LogbookSetting({
    required this.id,
    required this.dayStartHour,
    required this.targetBehaviors,
    required this.skills,
    required this.crisisPopupWindowMinutes,
    required this.showCrisisContacts,
    required this.trustedContactNumber,
    required this.crisisHotlineNumber,
    this.languageCode,
    required this.themeMode,
    required this.logLayoutJson,
    required this.skillsLibraryJson,
    this.checkInTimesJson,
    required this.dailyGoalMorningTimes,
    required this.dailyGoalEveningTimes,
    required this.curveReminderTimes,
    required this.defaultTab,
    required this.userName,
    required this.userNamePrompted,
    required this.curveLockMode,
    required this.goalsLockMode,
    required this.logLockMode,
    required this.reviewSettingsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['day_start_hour'] = Variable<int>(dayStartHour);
    map['target_behaviors'] = Variable<String>(targetBehaviors);
    map['skills'] = Variable<String>(skills);
    map['crisis_popup_window_minutes'] = Variable<int>(
      crisisPopupWindowMinutes,
    );
    map['show_crisis_contacts'] = Variable<bool>(showCrisisContacts);
    map['trusted_contact_number'] = Variable<String>(trustedContactNumber);
    map['crisis_hotline_number'] = Variable<String>(crisisHotlineNumber);
    if (!nullToAbsent || languageCode != null) {
      map['language_code'] = Variable<String>(languageCode);
    }
    map['theme_mode'] = Variable<String>(themeMode);
    map['log_layout_json'] = Variable<String>(logLayoutJson);
    map['skills_library_json'] = Variable<String>(skillsLibraryJson);
    if (!nullToAbsent || checkInTimesJson != null) {
      map['check_in_times_json'] = Variable<String>(checkInTimesJson);
    }
    map['daily_goal_morning_times'] = Variable<String>(dailyGoalMorningTimes);
    map['daily_goal_evening_times'] = Variable<String>(dailyGoalEveningTimes);
    map['curve_reminder_times'] = Variable<String>(curveReminderTimes);
    map['default_tab'] = Variable<String>(defaultTab);
    map['user_name'] = Variable<String>(userName);
    map['user_name_prompted'] = Variable<bool>(userNamePrompted);
    map['curve_lock_mode'] = Variable<String>(curveLockMode);
    map['goals_lock_mode'] = Variable<String>(goalsLockMode);
    map['log_lock_mode'] = Variable<String>(logLockMode);
    map['review_settings_json'] = Variable<String>(reviewSettingsJson);
    return map;
  }

  LogbookSettingsCompanion toCompanion(bool nullToAbsent) {
    return LogbookSettingsCompanion(
      id: Value(id),
      dayStartHour: Value(dayStartHour),
      targetBehaviors: Value(targetBehaviors),
      skills: Value(skills),
      crisisPopupWindowMinutes: Value(crisisPopupWindowMinutes),
      showCrisisContacts: Value(showCrisisContacts),
      trustedContactNumber: Value(trustedContactNumber),
      crisisHotlineNumber: Value(crisisHotlineNumber),
      languageCode: languageCode == null && nullToAbsent
          ? const Value.absent()
          : Value(languageCode),
      themeMode: Value(themeMode),
      logLayoutJson: Value(logLayoutJson),
      skillsLibraryJson: Value(skillsLibraryJson),
      checkInTimesJson: checkInTimesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(checkInTimesJson),
      dailyGoalMorningTimes: Value(dailyGoalMorningTimes),
      dailyGoalEveningTimes: Value(dailyGoalEveningTimes),
      curveReminderTimes: Value(curveReminderTimes),
      defaultTab: Value(defaultTab),
      userName: Value(userName),
      userNamePrompted: Value(userNamePrompted),
      curveLockMode: Value(curveLockMode),
      goalsLockMode: Value(goalsLockMode),
      logLockMode: Value(logLockMode),
      reviewSettingsJson: Value(reviewSettingsJson),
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
      crisisPopupWindowMinutes: serializer.fromJson<int>(
        json['crisisPopupWindowMinutes'],
      ),
      showCrisisContacts: serializer.fromJson<bool>(json['showCrisisContacts']),
      trustedContactNumber: serializer.fromJson<String>(
        json['trustedContactNumber'],
      ),
      crisisHotlineNumber: serializer.fromJson<String>(
        json['crisisHotlineNumber'],
      ),
      languageCode: serializer.fromJson<String?>(json['languageCode']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      logLayoutJson: serializer.fromJson<String>(json['logLayoutJson']),
      skillsLibraryJson: serializer.fromJson<String>(json['skillsLibraryJson']),
      checkInTimesJson: serializer.fromJson<String?>(json['checkInTimesJson']),
      dailyGoalMorningTimes: serializer.fromJson<String>(
        json['dailyGoalMorningTimes'],
      ),
      dailyGoalEveningTimes: serializer.fromJson<String>(
        json['dailyGoalEveningTimes'],
      ),
      curveReminderTimes: serializer.fromJson<String>(
        json['curveReminderTimes'],
      ),
      defaultTab: serializer.fromJson<String>(json['defaultTab']),
      userName: serializer.fromJson<String>(json['userName']),
      userNamePrompted: serializer.fromJson<bool>(json['userNamePrompted']),
      curveLockMode: serializer.fromJson<String>(json['curveLockMode']),
      goalsLockMode: serializer.fromJson<String>(json['goalsLockMode']),
      logLockMode: serializer.fromJson<String>(json['logLockMode']),
      reviewSettingsJson: serializer.fromJson<String>(
        json['reviewSettingsJson'],
      ),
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
      'crisisPopupWindowMinutes': serializer.toJson<int>(
        crisisPopupWindowMinutes,
      ),
      'showCrisisContacts': serializer.toJson<bool>(showCrisisContacts),
      'trustedContactNumber': serializer.toJson<String>(trustedContactNumber),
      'crisisHotlineNumber': serializer.toJson<String>(crisisHotlineNumber),
      'languageCode': serializer.toJson<String?>(languageCode),
      'themeMode': serializer.toJson<String>(themeMode),
      'logLayoutJson': serializer.toJson<String>(logLayoutJson),
      'skillsLibraryJson': serializer.toJson<String>(skillsLibraryJson),
      'checkInTimesJson': serializer.toJson<String?>(checkInTimesJson),
      'dailyGoalMorningTimes': serializer.toJson<String>(dailyGoalMorningTimes),
      'dailyGoalEveningTimes': serializer.toJson<String>(dailyGoalEveningTimes),
      'curveReminderTimes': serializer.toJson<String>(curveReminderTimes),
      'defaultTab': serializer.toJson<String>(defaultTab),
      'userName': serializer.toJson<String>(userName),
      'userNamePrompted': serializer.toJson<bool>(userNamePrompted),
      'curveLockMode': serializer.toJson<String>(curveLockMode),
      'goalsLockMode': serializer.toJson<String>(goalsLockMode),
      'logLockMode': serializer.toJson<String>(logLockMode),
      'reviewSettingsJson': serializer.toJson<String>(reviewSettingsJson),
    };
  }

  LogbookSetting copyWith({
    int? id,
    int? dayStartHour,
    String? targetBehaviors,
    String? skills,
    int? crisisPopupWindowMinutes,
    bool? showCrisisContacts,
    String? trustedContactNumber,
    String? crisisHotlineNumber,
    Value<String?> languageCode = const Value.absent(),
    String? themeMode,
    String? logLayoutJson,
    String? skillsLibraryJson,
    Value<String?> checkInTimesJson = const Value.absent(),
    String? dailyGoalMorningTimes,
    String? dailyGoalEveningTimes,
    String? curveReminderTimes,
    String? defaultTab,
    String? userName,
    bool? userNamePrompted,
    String? curveLockMode,
    String? goalsLockMode,
    String? logLockMode,
    String? reviewSettingsJson,
  }) => LogbookSetting(
    id: id ?? this.id,
    dayStartHour: dayStartHour ?? this.dayStartHour,
    targetBehaviors: targetBehaviors ?? this.targetBehaviors,
    skills: skills ?? this.skills,
    crisisPopupWindowMinutes:
        crisisPopupWindowMinutes ?? this.crisisPopupWindowMinutes,
    showCrisisContacts: showCrisisContacts ?? this.showCrisisContacts,
    trustedContactNumber: trustedContactNumber ?? this.trustedContactNumber,
    crisisHotlineNumber: crisisHotlineNumber ?? this.crisisHotlineNumber,
    languageCode: languageCode.present ? languageCode.value : this.languageCode,
    themeMode: themeMode ?? this.themeMode,
    logLayoutJson: logLayoutJson ?? this.logLayoutJson,
    skillsLibraryJson: skillsLibraryJson ?? this.skillsLibraryJson,
    checkInTimesJson: checkInTimesJson.present
        ? checkInTimesJson.value
        : this.checkInTimesJson,
    dailyGoalMorningTimes: dailyGoalMorningTimes ?? this.dailyGoalMorningTimes,
    dailyGoalEveningTimes: dailyGoalEveningTimes ?? this.dailyGoalEveningTimes,
    curveReminderTimes: curveReminderTimes ?? this.curveReminderTimes,
    defaultTab: defaultTab ?? this.defaultTab,
    userName: userName ?? this.userName,
    userNamePrompted: userNamePrompted ?? this.userNamePrompted,
    curveLockMode: curveLockMode ?? this.curveLockMode,
    goalsLockMode: goalsLockMode ?? this.goalsLockMode,
    logLockMode: logLockMode ?? this.logLockMode,
    reviewSettingsJson: reviewSettingsJson ?? this.reviewSettingsJson,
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
      crisisPopupWindowMinutes: data.crisisPopupWindowMinutes.present
          ? data.crisisPopupWindowMinutes.value
          : this.crisisPopupWindowMinutes,
      showCrisisContacts: data.showCrisisContacts.present
          ? data.showCrisisContacts.value
          : this.showCrisisContacts,
      trustedContactNumber: data.trustedContactNumber.present
          ? data.trustedContactNumber.value
          : this.trustedContactNumber,
      crisisHotlineNumber: data.crisisHotlineNumber.present
          ? data.crisisHotlineNumber.value
          : this.crisisHotlineNumber,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      logLayoutJson: data.logLayoutJson.present
          ? data.logLayoutJson.value
          : this.logLayoutJson,
      skillsLibraryJson: data.skillsLibraryJson.present
          ? data.skillsLibraryJson.value
          : this.skillsLibraryJson,
      checkInTimesJson: data.checkInTimesJson.present
          ? data.checkInTimesJson.value
          : this.checkInTimesJson,
      dailyGoalMorningTimes: data.dailyGoalMorningTimes.present
          ? data.dailyGoalMorningTimes.value
          : this.dailyGoalMorningTimes,
      dailyGoalEveningTimes: data.dailyGoalEveningTimes.present
          ? data.dailyGoalEveningTimes.value
          : this.dailyGoalEveningTimes,
      curveReminderTimes: data.curveReminderTimes.present
          ? data.curveReminderTimes.value
          : this.curveReminderTimes,
      defaultTab: data.defaultTab.present
          ? data.defaultTab.value
          : this.defaultTab,
      userName: data.userName.present ? data.userName.value : this.userName,
      userNamePrompted: data.userNamePrompted.present
          ? data.userNamePrompted.value
          : this.userNamePrompted,
      curveLockMode: data.curveLockMode.present
          ? data.curveLockMode.value
          : this.curveLockMode,
      goalsLockMode: data.goalsLockMode.present
          ? data.goalsLockMode.value
          : this.goalsLockMode,
      logLockMode: data.logLockMode.present
          ? data.logLockMode.value
          : this.logLockMode,
      reviewSettingsJson: data.reviewSettingsJson.present
          ? data.reviewSettingsJson.value
          : this.reviewSettingsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogbookSetting(')
          ..write('id: $id, ')
          ..write('dayStartHour: $dayStartHour, ')
          ..write('targetBehaviors: $targetBehaviors, ')
          ..write('skills: $skills, ')
          ..write('crisisPopupWindowMinutes: $crisisPopupWindowMinutes, ')
          ..write('showCrisisContacts: $showCrisisContacts, ')
          ..write('trustedContactNumber: $trustedContactNumber, ')
          ..write('crisisHotlineNumber: $crisisHotlineNumber, ')
          ..write('languageCode: $languageCode, ')
          ..write('themeMode: $themeMode, ')
          ..write('logLayoutJson: $logLayoutJson, ')
          ..write('skillsLibraryJson: $skillsLibraryJson, ')
          ..write('checkInTimesJson: $checkInTimesJson, ')
          ..write('dailyGoalMorningTimes: $dailyGoalMorningTimes, ')
          ..write('dailyGoalEveningTimes: $dailyGoalEveningTimes, ')
          ..write('curveReminderTimes: $curveReminderTimes, ')
          ..write('defaultTab: $defaultTab, ')
          ..write('userName: $userName, ')
          ..write('userNamePrompted: $userNamePrompted, ')
          ..write('curveLockMode: $curveLockMode, ')
          ..write('goalsLockMode: $goalsLockMode, ')
          ..write('logLockMode: $logLockMode, ')
          ..write('reviewSettingsJson: $reviewSettingsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    dayStartHour,
    targetBehaviors,
    skills,
    crisisPopupWindowMinutes,
    showCrisisContacts,
    trustedContactNumber,
    crisisHotlineNumber,
    languageCode,
    themeMode,
    logLayoutJson,
    skillsLibraryJson,
    checkInTimesJson,
    dailyGoalMorningTimes,
    dailyGoalEveningTimes,
    curveReminderTimes,
    defaultTab,
    userName,
    userNamePrompted,
    curveLockMode,
    goalsLockMode,
    logLockMode,
    reviewSettingsJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogbookSetting &&
          other.id == this.id &&
          other.dayStartHour == this.dayStartHour &&
          other.targetBehaviors == this.targetBehaviors &&
          other.skills == this.skills &&
          other.crisisPopupWindowMinutes == this.crisisPopupWindowMinutes &&
          other.showCrisisContacts == this.showCrisisContacts &&
          other.trustedContactNumber == this.trustedContactNumber &&
          other.crisisHotlineNumber == this.crisisHotlineNumber &&
          other.languageCode == this.languageCode &&
          other.themeMode == this.themeMode &&
          other.logLayoutJson == this.logLayoutJson &&
          other.skillsLibraryJson == this.skillsLibraryJson &&
          other.checkInTimesJson == this.checkInTimesJson &&
          other.dailyGoalMorningTimes == this.dailyGoalMorningTimes &&
          other.dailyGoalEveningTimes == this.dailyGoalEveningTimes &&
          other.curveReminderTimes == this.curveReminderTimes &&
          other.defaultTab == this.defaultTab &&
          other.userName == this.userName &&
          other.userNamePrompted == this.userNamePrompted &&
          other.curveLockMode == this.curveLockMode &&
          other.goalsLockMode == this.goalsLockMode &&
          other.logLockMode == this.logLockMode &&
          other.reviewSettingsJson == this.reviewSettingsJson);
}

class LogbookSettingsCompanion extends UpdateCompanion<LogbookSetting> {
  final Value<int> id;
  final Value<int> dayStartHour;
  final Value<String> targetBehaviors;
  final Value<String> skills;
  final Value<int> crisisPopupWindowMinutes;
  final Value<bool> showCrisisContacts;
  final Value<String> trustedContactNumber;
  final Value<String> crisisHotlineNumber;
  final Value<String?> languageCode;
  final Value<String> themeMode;
  final Value<String> logLayoutJson;
  final Value<String> skillsLibraryJson;
  final Value<String?> checkInTimesJson;
  final Value<String> dailyGoalMorningTimes;
  final Value<String> dailyGoalEveningTimes;
  final Value<String> curveReminderTimes;
  final Value<String> defaultTab;
  final Value<String> userName;
  final Value<bool> userNamePrompted;
  final Value<String> curveLockMode;
  final Value<String> goalsLockMode;
  final Value<String> logLockMode;
  final Value<String> reviewSettingsJson;
  const LogbookSettingsCompanion({
    this.id = const Value.absent(),
    this.dayStartHour = const Value.absent(),
    this.targetBehaviors = const Value.absent(),
    this.skills = const Value.absent(),
    this.crisisPopupWindowMinutes = const Value.absent(),
    this.showCrisisContacts = const Value.absent(),
    this.trustedContactNumber = const Value.absent(),
    this.crisisHotlineNumber = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.logLayoutJson = const Value.absent(),
    this.skillsLibraryJson = const Value.absent(),
    this.checkInTimesJson = const Value.absent(),
    this.dailyGoalMorningTimes = const Value.absent(),
    this.dailyGoalEveningTimes = const Value.absent(),
    this.curveReminderTimes = const Value.absent(),
    this.defaultTab = const Value.absent(),
    this.userName = const Value.absent(),
    this.userNamePrompted = const Value.absent(),
    this.curveLockMode = const Value.absent(),
    this.goalsLockMode = const Value.absent(),
    this.logLockMode = const Value.absent(),
    this.reviewSettingsJson = const Value.absent(),
  });
  LogbookSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.dayStartHour = const Value.absent(),
    this.targetBehaviors = const Value.absent(),
    this.skills = const Value.absent(),
    this.crisisPopupWindowMinutes = const Value.absent(),
    this.showCrisisContacts = const Value.absent(),
    this.trustedContactNumber = const Value.absent(),
    this.crisisHotlineNumber = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.logLayoutJson = const Value.absent(),
    this.skillsLibraryJson = const Value.absent(),
    this.checkInTimesJson = const Value.absent(),
    this.dailyGoalMorningTimes = const Value.absent(),
    this.dailyGoalEveningTimes = const Value.absent(),
    this.curveReminderTimes = const Value.absent(),
    this.defaultTab = const Value.absent(),
    this.userName = const Value.absent(),
    this.userNamePrompted = const Value.absent(),
    this.curveLockMode = const Value.absent(),
    this.goalsLockMode = const Value.absent(),
    this.logLockMode = const Value.absent(),
    this.reviewSettingsJson = const Value.absent(),
  });
  static Insertable<LogbookSetting> custom({
    Expression<int>? id,
    Expression<int>? dayStartHour,
    Expression<String>? targetBehaviors,
    Expression<String>? skills,
    Expression<int>? crisisPopupWindowMinutes,
    Expression<bool>? showCrisisContacts,
    Expression<String>? trustedContactNumber,
    Expression<String>? crisisHotlineNumber,
    Expression<String>? languageCode,
    Expression<String>? themeMode,
    Expression<String>? logLayoutJson,
    Expression<String>? skillsLibraryJson,
    Expression<String>? checkInTimesJson,
    Expression<String>? dailyGoalMorningTimes,
    Expression<String>? dailyGoalEveningTimes,
    Expression<String>? curveReminderTimes,
    Expression<String>? defaultTab,
    Expression<String>? userName,
    Expression<bool>? userNamePrompted,
    Expression<String>? curveLockMode,
    Expression<String>? goalsLockMode,
    Expression<String>? logLockMode,
    Expression<String>? reviewSettingsJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayStartHour != null) 'day_start_hour': dayStartHour,
      if (targetBehaviors != null) 'target_behaviors': targetBehaviors,
      if (skills != null) 'skills': skills,
      if (crisisPopupWindowMinutes != null)
        'crisis_popup_window_minutes': crisisPopupWindowMinutes,
      if (showCrisisContacts != null)
        'show_crisis_contacts': showCrisisContacts,
      if (trustedContactNumber != null)
        'trusted_contact_number': trustedContactNumber,
      if (crisisHotlineNumber != null)
        'crisis_hotline_number': crisisHotlineNumber,
      if (languageCode != null) 'language_code': languageCode,
      if (themeMode != null) 'theme_mode': themeMode,
      if (logLayoutJson != null) 'log_layout_json': logLayoutJson,
      if (skillsLibraryJson != null) 'skills_library_json': skillsLibraryJson,
      if (checkInTimesJson != null) 'check_in_times_json': checkInTimesJson,
      if (dailyGoalMorningTimes != null)
        'daily_goal_morning_times': dailyGoalMorningTimes,
      if (dailyGoalEveningTimes != null)
        'daily_goal_evening_times': dailyGoalEveningTimes,
      if (curveReminderTimes != null)
        'curve_reminder_times': curveReminderTimes,
      if (defaultTab != null) 'default_tab': defaultTab,
      if (userName != null) 'user_name': userName,
      if (userNamePrompted != null) 'user_name_prompted': userNamePrompted,
      if (curveLockMode != null) 'curve_lock_mode': curveLockMode,
      if (goalsLockMode != null) 'goals_lock_mode': goalsLockMode,
      if (logLockMode != null) 'log_lock_mode': logLockMode,
      if (reviewSettingsJson != null)
        'review_settings_json': reviewSettingsJson,
    });
  }

  LogbookSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? dayStartHour,
    Value<String>? targetBehaviors,
    Value<String>? skills,
    Value<int>? crisisPopupWindowMinutes,
    Value<bool>? showCrisisContacts,
    Value<String>? trustedContactNumber,
    Value<String>? crisisHotlineNumber,
    Value<String?>? languageCode,
    Value<String>? themeMode,
    Value<String>? logLayoutJson,
    Value<String>? skillsLibraryJson,
    Value<String?>? checkInTimesJson,
    Value<String>? dailyGoalMorningTimes,
    Value<String>? dailyGoalEveningTimes,
    Value<String>? curveReminderTimes,
    Value<String>? defaultTab,
    Value<String>? userName,
    Value<bool>? userNamePrompted,
    Value<String>? curveLockMode,
    Value<String>? goalsLockMode,
    Value<String>? logLockMode,
    Value<String>? reviewSettingsJson,
  }) {
    return LogbookSettingsCompanion(
      id: id ?? this.id,
      dayStartHour: dayStartHour ?? this.dayStartHour,
      targetBehaviors: targetBehaviors ?? this.targetBehaviors,
      skills: skills ?? this.skills,
      crisisPopupWindowMinutes:
          crisisPopupWindowMinutes ?? this.crisisPopupWindowMinutes,
      showCrisisContacts: showCrisisContacts ?? this.showCrisisContacts,
      trustedContactNumber: trustedContactNumber ?? this.trustedContactNumber,
      crisisHotlineNumber: crisisHotlineNumber ?? this.crisisHotlineNumber,
      languageCode: languageCode ?? this.languageCode,
      themeMode: themeMode ?? this.themeMode,
      logLayoutJson: logLayoutJson ?? this.logLayoutJson,
      skillsLibraryJson: skillsLibraryJson ?? this.skillsLibraryJson,
      checkInTimesJson: checkInTimesJson ?? this.checkInTimesJson,
      dailyGoalMorningTimes:
          dailyGoalMorningTimes ?? this.dailyGoalMorningTimes,
      dailyGoalEveningTimes:
          dailyGoalEveningTimes ?? this.dailyGoalEveningTimes,
      curveReminderTimes: curveReminderTimes ?? this.curveReminderTimes,
      defaultTab: defaultTab ?? this.defaultTab,
      userName: userName ?? this.userName,
      userNamePrompted: userNamePrompted ?? this.userNamePrompted,
      curveLockMode: curveLockMode ?? this.curveLockMode,
      goalsLockMode: goalsLockMode ?? this.goalsLockMode,
      logLockMode: logLockMode ?? this.logLockMode,
      reviewSettingsJson: reviewSettingsJson ?? this.reviewSettingsJson,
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
    if (crisisPopupWindowMinutes.present) {
      map['crisis_popup_window_minutes'] = Variable<int>(
        crisisPopupWindowMinutes.value,
      );
    }
    if (showCrisisContacts.present) {
      map['show_crisis_contacts'] = Variable<bool>(showCrisisContacts.value);
    }
    if (trustedContactNumber.present) {
      map['trusted_contact_number'] = Variable<String>(
        trustedContactNumber.value,
      );
    }
    if (crisisHotlineNumber.present) {
      map['crisis_hotline_number'] = Variable<String>(
        crisisHotlineNumber.value,
      );
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (logLayoutJson.present) {
      map['log_layout_json'] = Variable<String>(logLayoutJson.value);
    }
    if (skillsLibraryJson.present) {
      map['skills_library_json'] = Variable<String>(skillsLibraryJson.value);
    }
    if (checkInTimesJson.present) {
      map['check_in_times_json'] = Variable<String>(checkInTimesJson.value);
    }
    if (dailyGoalMorningTimes.present) {
      map['daily_goal_morning_times'] = Variable<String>(
        dailyGoalMorningTimes.value,
      );
    }
    if (dailyGoalEveningTimes.present) {
      map['daily_goal_evening_times'] = Variable<String>(
        dailyGoalEveningTimes.value,
      );
    }
    if (curveReminderTimes.present) {
      map['curve_reminder_times'] = Variable<String>(curveReminderTimes.value);
    }
    if (defaultTab.present) {
      map['default_tab'] = Variable<String>(defaultTab.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (userNamePrompted.present) {
      map['user_name_prompted'] = Variable<bool>(userNamePrompted.value);
    }
    if (curveLockMode.present) {
      map['curve_lock_mode'] = Variable<String>(curveLockMode.value);
    }
    if (goalsLockMode.present) {
      map['goals_lock_mode'] = Variable<String>(goalsLockMode.value);
    }
    if (logLockMode.present) {
      map['log_lock_mode'] = Variable<String>(logLockMode.value);
    }
    if (reviewSettingsJson.present) {
      map['review_settings_json'] = Variable<String>(reviewSettingsJson.value);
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
          ..write('crisisPopupWindowMinutes: $crisisPopupWindowMinutes, ')
          ..write('showCrisisContacts: $showCrisisContacts, ')
          ..write('trustedContactNumber: $trustedContactNumber, ')
          ..write('crisisHotlineNumber: $crisisHotlineNumber, ')
          ..write('languageCode: $languageCode, ')
          ..write('themeMode: $themeMode, ')
          ..write('logLayoutJson: $logLayoutJson, ')
          ..write('skillsLibraryJson: $skillsLibraryJson, ')
          ..write('checkInTimesJson: $checkInTimesJson, ')
          ..write('dailyGoalMorningTimes: $dailyGoalMorningTimes, ')
          ..write('dailyGoalEveningTimes: $dailyGoalEveningTimes, ')
          ..write('curveReminderTimes: $curveReminderTimes, ')
          ..write('defaultTab: $defaultTab, ')
          ..write('userName: $userName, ')
          ..write('userNamePrompted: $userNamePrompted, ')
          ..write('curveLockMode: $curveLockMode, ')
          ..write('goalsLockMode: $goalsLockMode, ')
          ..write('logLockMode: $logLockMode, ')
          ..write('reviewSettingsJson: $reviewSettingsJson')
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
  static const VerificationMeta _dailyGoalMeta = const VerificationMeta(
    'dailyGoal',
  );
  @override
  late final GeneratedColumn<String> dailyGoal = GeneratedColumn<String>(
    'daily_goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dailyGoalAchievedMeta = const VerificationMeta(
    'dailyGoalAchieved',
  );
  @override
  late final GeneratedColumn<bool> dailyGoalAchieved = GeneratedColumn<bool>(
    'daily_goal_achieved',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("daily_goal_achieved" IN (0, 1))',
    ),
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
    defaultValue: const Constant(''),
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
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _selfEfficacyMomentMeta =
      const VerificationMeta('selfEfficacyMoment');
  @override
  late final GeneratedColumn<String> selfEfficacyMoment =
      GeneratedColumn<String>(
        'self_efficacy_moment',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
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
  static const VerificationMeta _sleepQualityMeta = const VerificationMeta(
    'sleepQuality',
  );
  @override
  late final GeneratedColumn<int> sleepQuality = GeneratedColumn<int>(
    'sleep_quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _newWaysJsonMeta = const VerificationMeta(
    'newWaysJson',
  );
  @override
  late final GeneratedColumn<String> newWaysJson = GeneratedColumn<String>(
    'new_ways_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _skillsAppliedMeta = const VerificationMeta(
    'skillsApplied',
  );
  @override
  late final GeneratedColumn<int> skillsApplied = GeneratedColumn<int>(
    'skills_applied',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _therapyTrustMeta = const VerificationMeta(
    'therapyTrust',
  );
  @override
  late final GeneratedColumn<int> therapyTrust = GeneratedColumn<int>(
    'therapy_trust',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _problemBehaviorsJsonMeta =
      const VerificationMeta('problemBehaviorsJson');
  @override
  late final GeneratedColumn<String> problemBehaviorsJson =
      GeneratedColumn<String>(
        'problem_behaviors_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _pleasantActivitiesMeta =
      const VerificationMeta('pleasantActivities');
  @override
  late final GeneratedColumn<int> pleasantActivities = GeneratedColumn<int>(
    'pleasant_activities',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _exerciseLevelMeta = const VerificationMeta(
    'exerciseLevel',
  );
  @override
  late final GeneratedColumn<int> exerciseLevel = GeneratedColumn<int>(
    'exercise_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _therapyTasksDoneMeta = const VerificationMeta(
    'therapyTasksDone',
  );
  @override
  late final GeneratedColumn<bool> therapyTasksDone = GeneratedColumn<bool>(
    'therapy_tasks_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("therapy_tasks_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _fluidIntakeMlMeta = const VerificationMeta(
    'fluidIntakeMl',
  );
  @override
  late final GeneratedColumn<int> fluidIntakeMl = GeneratedColumn<int>(
    'fluid_intake_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _menstruationMeta = const VerificationMeta(
    'menstruation',
  );
  @override
  late final GeneratedColumn<bool> menstruation = GeneratedColumn<bool>(
    'menstruation',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("menstruation" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _mostPleasantWeeklyMeta =
      const VerificationMeta('mostPleasantWeekly');
  @override
  late final GeneratedColumn<String> mostPleasantWeekly =
      GeneratedColumn<String>(
        'most_pleasant_weekly',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _mostUnpleasantWeeklyMeta =
      const VerificationMeta('mostUnpleasantWeekly');
  @override
  late final GeneratedColumn<String> mostUnpleasantWeekly =
      GeneratedColumn<String>(
        'most_unpleasant_weekly',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _customValuesJsonMeta = const VerificationMeta(
    'customValuesJson',
  );
  @override
  late final GeneratedColumn<String> customValuesJson = GeneratedColumn<String>(
    'custom_values_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    dayKey,
    dailyGoal,
    dailyGoalAchieved,
    pleasantEvents,
    difficultEvents,
    selfEfficacyMoment,
    distress,
    selfCompassion,
    suicidalIdeation,
    dissociation,
    sleepQuality,
    newWaysJson,
    skillsApplied,
    therapyTrust,
    problemBehaviorsJson,
    pleasantActivities,
    exerciseLevel,
    therapyTasksDone,
    fluidIntakeMl,
    menstruation,
    mostPleasantWeekly,
    mostUnpleasantWeekly,
    customValuesJson,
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
    if (data.containsKey('daily_goal')) {
      context.handle(
        _dailyGoalMeta,
        dailyGoal.isAcceptableOrUnknown(data['daily_goal']!, _dailyGoalMeta),
      );
    }
    if (data.containsKey('daily_goal_achieved')) {
      context.handle(
        _dailyGoalAchievedMeta,
        dailyGoalAchieved.isAcceptableOrUnknown(
          data['daily_goal_achieved']!,
          _dailyGoalAchievedMeta,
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
    if (data.containsKey('self_efficacy_moment')) {
      context.handle(
        _selfEfficacyMomentMeta,
        selfEfficacyMoment.isAcceptableOrUnknown(
          data['self_efficacy_moment']!,
          _selfEfficacyMomentMeta,
        ),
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
    if (data.containsKey('suicidal_ideation')) {
      context.handle(
        _suicidalIdeationMeta,
        suicidalIdeation.isAcceptableOrUnknown(
          data['suicidal_ideation']!,
          _suicidalIdeationMeta,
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
    if (data.containsKey('sleep_quality')) {
      context.handle(
        _sleepQualityMeta,
        sleepQuality.isAcceptableOrUnknown(
          data['sleep_quality']!,
          _sleepQualityMeta,
        ),
      );
    }
    if (data.containsKey('new_ways_json')) {
      context.handle(
        _newWaysJsonMeta,
        newWaysJson.isAcceptableOrUnknown(
          data['new_ways_json']!,
          _newWaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('skills_applied')) {
      context.handle(
        _skillsAppliedMeta,
        skillsApplied.isAcceptableOrUnknown(
          data['skills_applied']!,
          _skillsAppliedMeta,
        ),
      );
    }
    if (data.containsKey('therapy_trust')) {
      context.handle(
        _therapyTrustMeta,
        therapyTrust.isAcceptableOrUnknown(
          data['therapy_trust']!,
          _therapyTrustMeta,
        ),
      );
    }
    if (data.containsKey('problem_behaviors_json')) {
      context.handle(
        _problemBehaviorsJsonMeta,
        problemBehaviorsJson.isAcceptableOrUnknown(
          data['problem_behaviors_json']!,
          _problemBehaviorsJsonMeta,
        ),
      );
    }
    if (data.containsKey('pleasant_activities')) {
      context.handle(
        _pleasantActivitiesMeta,
        pleasantActivities.isAcceptableOrUnknown(
          data['pleasant_activities']!,
          _pleasantActivitiesMeta,
        ),
      );
    }
    if (data.containsKey('exercise_level')) {
      context.handle(
        _exerciseLevelMeta,
        exerciseLevel.isAcceptableOrUnknown(
          data['exercise_level']!,
          _exerciseLevelMeta,
        ),
      );
    }
    if (data.containsKey('therapy_tasks_done')) {
      context.handle(
        _therapyTasksDoneMeta,
        therapyTasksDone.isAcceptableOrUnknown(
          data['therapy_tasks_done']!,
          _therapyTasksDoneMeta,
        ),
      );
    }
    if (data.containsKey('fluid_intake_ml')) {
      context.handle(
        _fluidIntakeMlMeta,
        fluidIntakeMl.isAcceptableOrUnknown(
          data['fluid_intake_ml']!,
          _fluidIntakeMlMeta,
        ),
      );
    }
    if (data.containsKey('menstruation')) {
      context.handle(
        _menstruationMeta,
        menstruation.isAcceptableOrUnknown(
          data['menstruation']!,
          _menstruationMeta,
        ),
      );
    }
    if (data.containsKey('most_pleasant_weekly')) {
      context.handle(
        _mostPleasantWeeklyMeta,
        mostPleasantWeekly.isAcceptableOrUnknown(
          data['most_pleasant_weekly']!,
          _mostPleasantWeeklyMeta,
        ),
      );
    }
    if (data.containsKey('most_unpleasant_weekly')) {
      context.handle(
        _mostUnpleasantWeeklyMeta,
        mostUnpleasantWeekly.isAcceptableOrUnknown(
          data['most_unpleasant_weekly']!,
          _mostUnpleasantWeeklyMeta,
        ),
      );
    }
    if (data.containsKey('custom_values_json')) {
      context.handle(
        _customValuesJsonMeta,
        customValuesJson.isAcceptableOrUnknown(
          data['custom_values_json']!,
          _customValuesJsonMeta,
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
      dailyGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_goal'],
      )!,
      dailyGoalAchieved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}daily_goal_achieved'],
      ),
      pleasantEvents: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pleasant_events'],
      )!,
      difficultEvents: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficult_events'],
      )!,
      selfEfficacyMoment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}self_efficacy_moment'],
      )!,
      distress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distress'],
      )!,
      selfCompassion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}self_compassion'],
      )!,
      suicidalIdeation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}suicidal_ideation'],
      )!,
      dissociation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dissociation'],
      )!,
      sleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_quality'],
      )!,
      newWaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_ways_json'],
      )!,
      skillsApplied: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skills_applied'],
      )!,
      therapyTrust: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}therapy_trust'],
      )!,
      problemBehaviorsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}problem_behaviors_json'],
      )!,
      pleasantActivities: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pleasant_activities'],
      )!,
      exerciseLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_level'],
      )!,
      therapyTasksDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}therapy_tasks_done'],
      )!,
      fluidIntakeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fluid_intake_ml'],
      )!,
      menstruation: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}menstruation'],
      )!,
      mostPleasantWeekly: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}most_pleasant_weekly'],
      )!,
      mostUnpleasantWeekly: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}most_unpleasant_weekly'],
      )!,
      customValuesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_values_json'],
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
  final String dailyGoal;
  final bool? dailyGoalAchieved;
  final String pleasantEvents;
  final String difficultEvents;
  final String selfEfficacyMoment;
  final int distress;
  final int selfCompassion;
  final int suicidalIdeation;
  final int dissociation;
  final int sleepQuality;
  final String newWaysJson;
  final int skillsApplied;
  final int therapyTrust;
  final String problemBehaviorsJson;
  final int pleasantActivities;
  final int exerciseLevel;
  final bool therapyTasksDone;
  final int fluidIntakeMl;
  final bool menstruation;
  final String mostPleasantWeekly;
  final String mostUnpleasantWeekly;
  final String customValuesJson;
  const DailyLog({
    required this.dayKey,
    required this.dailyGoal,
    this.dailyGoalAchieved,
    required this.pleasantEvents,
    required this.difficultEvents,
    required this.selfEfficacyMoment,
    required this.distress,
    required this.selfCompassion,
    required this.suicidalIdeation,
    required this.dissociation,
    required this.sleepQuality,
    required this.newWaysJson,
    required this.skillsApplied,
    required this.therapyTrust,
    required this.problemBehaviorsJson,
    required this.pleasantActivities,
    required this.exerciseLevel,
    required this.therapyTasksDone,
    required this.fluidIntakeMl,
    required this.menstruation,
    required this.mostPleasantWeekly,
    required this.mostUnpleasantWeekly,
    required this.customValuesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day_key'] = Variable<int>(dayKey);
    map['daily_goal'] = Variable<String>(dailyGoal);
    if (!nullToAbsent || dailyGoalAchieved != null) {
      map['daily_goal_achieved'] = Variable<bool>(dailyGoalAchieved);
    }
    map['pleasant_events'] = Variable<String>(pleasantEvents);
    map['difficult_events'] = Variable<String>(difficultEvents);
    map['self_efficacy_moment'] = Variable<String>(selfEfficacyMoment);
    map['distress'] = Variable<int>(distress);
    map['self_compassion'] = Variable<int>(selfCompassion);
    map['suicidal_ideation'] = Variable<int>(suicidalIdeation);
    map['dissociation'] = Variable<int>(dissociation);
    map['sleep_quality'] = Variable<int>(sleepQuality);
    map['new_ways_json'] = Variable<String>(newWaysJson);
    map['skills_applied'] = Variable<int>(skillsApplied);
    map['therapy_trust'] = Variable<int>(therapyTrust);
    map['problem_behaviors_json'] = Variable<String>(problemBehaviorsJson);
    map['pleasant_activities'] = Variable<int>(pleasantActivities);
    map['exercise_level'] = Variable<int>(exerciseLevel);
    map['therapy_tasks_done'] = Variable<bool>(therapyTasksDone);
    map['fluid_intake_ml'] = Variable<int>(fluidIntakeMl);
    map['menstruation'] = Variable<bool>(menstruation);
    map['most_pleasant_weekly'] = Variable<String>(mostPleasantWeekly);
    map['most_unpleasant_weekly'] = Variable<String>(mostUnpleasantWeekly);
    map['custom_values_json'] = Variable<String>(customValuesJson);
    return map;
  }

  DailyLogsCompanion toCompanion(bool nullToAbsent) {
    return DailyLogsCompanion(
      dayKey: Value(dayKey),
      dailyGoal: Value(dailyGoal),
      dailyGoalAchieved: dailyGoalAchieved == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyGoalAchieved),
      pleasantEvents: Value(pleasantEvents),
      difficultEvents: Value(difficultEvents),
      selfEfficacyMoment: Value(selfEfficacyMoment),
      distress: Value(distress),
      selfCompassion: Value(selfCompassion),
      suicidalIdeation: Value(suicidalIdeation),
      dissociation: Value(dissociation),
      sleepQuality: Value(sleepQuality),
      newWaysJson: Value(newWaysJson),
      skillsApplied: Value(skillsApplied),
      therapyTrust: Value(therapyTrust),
      problemBehaviorsJson: Value(problemBehaviorsJson),
      pleasantActivities: Value(pleasantActivities),
      exerciseLevel: Value(exerciseLevel),
      therapyTasksDone: Value(therapyTasksDone),
      fluidIntakeMl: Value(fluidIntakeMl),
      menstruation: Value(menstruation),
      mostPleasantWeekly: Value(mostPleasantWeekly),
      mostUnpleasantWeekly: Value(mostUnpleasantWeekly),
      customValuesJson: Value(customValuesJson),
    );
  }

  factory DailyLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLog(
      dayKey: serializer.fromJson<int>(json['dayKey']),
      dailyGoal: serializer.fromJson<String>(json['dailyGoal']),
      dailyGoalAchieved: serializer.fromJson<bool?>(json['dailyGoalAchieved']),
      pleasantEvents: serializer.fromJson<String>(json['pleasantEvents']),
      difficultEvents: serializer.fromJson<String>(json['difficultEvents']),
      selfEfficacyMoment: serializer.fromJson<String>(
        json['selfEfficacyMoment'],
      ),
      distress: serializer.fromJson<int>(json['distress']),
      selfCompassion: serializer.fromJson<int>(json['selfCompassion']),
      suicidalIdeation: serializer.fromJson<int>(json['suicidalIdeation']),
      dissociation: serializer.fromJson<int>(json['dissociation']),
      sleepQuality: serializer.fromJson<int>(json['sleepQuality']),
      newWaysJson: serializer.fromJson<String>(json['newWaysJson']),
      skillsApplied: serializer.fromJson<int>(json['skillsApplied']),
      therapyTrust: serializer.fromJson<int>(json['therapyTrust']),
      problemBehaviorsJson: serializer.fromJson<String>(
        json['problemBehaviorsJson'],
      ),
      pleasantActivities: serializer.fromJson<int>(json['pleasantActivities']),
      exerciseLevel: serializer.fromJson<int>(json['exerciseLevel']),
      therapyTasksDone: serializer.fromJson<bool>(json['therapyTasksDone']),
      fluidIntakeMl: serializer.fromJson<int>(json['fluidIntakeMl']),
      menstruation: serializer.fromJson<bool>(json['menstruation']),
      mostPleasantWeekly: serializer.fromJson<String>(
        json['mostPleasantWeekly'],
      ),
      mostUnpleasantWeekly: serializer.fromJson<String>(
        json['mostUnpleasantWeekly'],
      ),
      customValuesJson: serializer.fromJson<String>(json['customValuesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dayKey': serializer.toJson<int>(dayKey),
      'dailyGoal': serializer.toJson<String>(dailyGoal),
      'dailyGoalAchieved': serializer.toJson<bool?>(dailyGoalAchieved),
      'pleasantEvents': serializer.toJson<String>(pleasantEvents),
      'difficultEvents': serializer.toJson<String>(difficultEvents),
      'selfEfficacyMoment': serializer.toJson<String>(selfEfficacyMoment),
      'distress': serializer.toJson<int>(distress),
      'selfCompassion': serializer.toJson<int>(selfCompassion),
      'suicidalIdeation': serializer.toJson<int>(suicidalIdeation),
      'dissociation': serializer.toJson<int>(dissociation),
      'sleepQuality': serializer.toJson<int>(sleepQuality),
      'newWaysJson': serializer.toJson<String>(newWaysJson),
      'skillsApplied': serializer.toJson<int>(skillsApplied),
      'therapyTrust': serializer.toJson<int>(therapyTrust),
      'problemBehaviorsJson': serializer.toJson<String>(problemBehaviorsJson),
      'pleasantActivities': serializer.toJson<int>(pleasantActivities),
      'exerciseLevel': serializer.toJson<int>(exerciseLevel),
      'therapyTasksDone': serializer.toJson<bool>(therapyTasksDone),
      'fluidIntakeMl': serializer.toJson<int>(fluidIntakeMl),
      'menstruation': serializer.toJson<bool>(menstruation),
      'mostPleasantWeekly': serializer.toJson<String>(mostPleasantWeekly),
      'mostUnpleasantWeekly': serializer.toJson<String>(mostUnpleasantWeekly),
      'customValuesJson': serializer.toJson<String>(customValuesJson),
    };
  }

  DailyLog copyWith({
    int? dayKey,
    String? dailyGoal,
    Value<bool?> dailyGoalAchieved = const Value.absent(),
    String? pleasantEvents,
    String? difficultEvents,
    String? selfEfficacyMoment,
    int? distress,
    int? selfCompassion,
    int? suicidalIdeation,
    int? dissociation,
    int? sleepQuality,
    String? newWaysJson,
    int? skillsApplied,
    int? therapyTrust,
    String? problemBehaviorsJson,
    int? pleasantActivities,
    int? exerciseLevel,
    bool? therapyTasksDone,
    int? fluidIntakeMl,
    bool? menstruation,
    String? mostPleasantWeekly,
    String? mostUnpleasantWeekly,
    String? customValuesJson,
  }) => DailyLog(
    dayKey: dayKey ?? this.dayKey,
    dailyGoal: dailyGoal ?? this.dailyGoal,
    dailyGoalAchieved: dailyGoalAchieved.present
        ? dailyGoalAchieved.value
        : this.dailyGoalAchieved,
    pleasantEvents: pleasantEvents ?? this.pleasantEvents,
    difficultEvents: difficultEvents ?? this.difficultEvents,
    selfEfficacyMoment: selfEfficacyMoment ?? this.selfEfficacyMoment,
    distress: distress ?? this.distress,
    selfCompassion: selfCompassion ?? this.selfCompassion,
    suicidalIdeation: suicidalIdeation ?? this.suicidalIdeation,
    dissociation: dissociation ?? this.dissociation,
    sleepQuality: sleepQuality ?? this.sleepQuality,
    newWaysJson: newWaysJson ?? this.newWaysJson,
    skillsApplied: skillsApplied ?? this.skillsApplied,
    therapyTrust: therapyTrust ?? this.therapyTrust,
    problemBehaviorsJson: problemBehaviorsJson ?? this.problemBehaviorsJson,
    pleasantActivities: pleasantActivities ?? this.pleasantActivities,
    exerciseLevel: exerciseLevel ?? this.exerciseLevel,
    therapyTasksDone: therapyTasksDone ?? this.therapyTasksDone,
    fluidIntakeMl: fluidIntakeMl ?? this.fluidIntakeMl,
    menstruation: menstruation ?? this.menstruation,
    mostPleasantWeekly: mostPleasantWeekly ?? this.mostPleasantWeekly,
    mostUnpleasantWeekly: mostUnpleasantWeekly ?? this.mostUnpleasantWeekly,
    customValuesJson: customValuesJson ?? this.customValuesJson,
  );
  DailyLog copyWithCompanion(DailyLogsCompanion data) {
    return DailyLog(
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      dailyGoal: data.dailyGoal.present ? data.dailyGoal.value : this.dailyGoal,
      dailyGoalAchieved: data.dailyGoalAchieved.present
          ? data.dailyGoalAchieved.value
          : this.dailyGoalAchieved,
      pleasantEvents: data.pleasantEvents.present
          ? data.pleasantEvents.value
          : this.pleasantEvents,
      difficultEvents: data.difficultEvents.present
          ? data.difficultEvents.value
          : this.difficultEvents,
      selfEfficacyMoment: data.selfEfficacyMoment.present
          ? data.selfEfficacyMoment.value
          : this.selfEfficacyMoment,
      distress: data.distress.present ? data.distress.value : this.distress,
      selfCompassion: data.selfCompassion.present
          ? data.selfCompassion.value
          : this.selfCompassion,
      suicidalIdeation: data.suicidalIdeation.present
          ? data.suicidalIdeation.value
          : this.suicidalIdeation,
      dissociation: data.dissociation.present
          ? data.dissociation.value
          : this.dissociation,
      sleepQuality: data.sleepQuality.present
          ? data.sleepQuality.value
          : this.sleepQuality,
      newWaysJson: data.newWaysJson.present
          ? data.newWaysJson.value
          : this.newWaysJson,
      skillsApplied: data.skillsApplied.present
          ? data.skillsApplied.value
          : this.skillsApplied,
      therapyTrust: data.therapyTrust.present
          ? data.therapyTrust.value
          : this.therapyTrust,
      problemBehaviorsJson: data.problemBehaviorsJson.present
          ? data.problemBehaviorsJson.value
          : this.problemBehaviorsJson,
      pleasantActivities: data.pleasantActivities.present
          ? data.pleasantActivities.value
          : this.pleasantActivities,
      exerciseLevel: data.exerciseLevel.present
          ? data.exerciseLevel.value
          : this.exerciseLevel,
      therapyTasksDone: data.therapyTasksDone.present
          ? data.therapyTasksDone.value
          : this.therapyTasksDone,
      fluidIntakeMl: data.fluidIntakeMl.present
          ? data.fluidIntakeMl.value
          : this.fluidIntakeMl,
      menstruation: data.menstruation.present
          ? data.menstruation.value
          : this.menstruation,
      mostPleasantWeekly: data.mostPleasantWeekly.present
          ? data.mostPleasantWeekly.value
          : this.mostPleasantWeekly,
      mostUnpleasantWeekly: data.mostUnpleasantWeekly.present
          ? data.mostUnpleasantWeekly.value
          : this.mostUnpleasantWeekly,
      customValuesJson: data.customValuesJson.present
          ? data.customValuesJson.value
          : this.customValuesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLog(')
          ..write('dayKey: $dayKey, ')
          ..write('dailyGoal: $dailyGoal, ')
          ..write('dailyGoalAchieved: $dailyGoalAchieved, ')
          ..write('pleasantEvents: $pleasantEvents, ')
          ..write('difficultEvents: $difficultEvents, ')
          ..write('selfEfficacyMoment: $selfEfficacyMoment, ')
          ..write('distress: $distress, ')
          ..write('selfCompassion: $selfCompassion, ')
          ..write('suicidalIdeation: $suicidalIdeation, ')
          ..write('dissociation: $dissociation, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('newWaysJson: $newWaysJson, ')
          ..write('skillsApplied: $skillsApplied, ')
          ..write('therapyTrust: $therapyTrust, ')
          ..write('problemBehaviorsJson: $problemBehaviorsJson, ')
          ..write('pleasantActivities: $pleasantActivities, ')
          ..write('exerciseLevel: $exerciseLevel, ')
          ..write('therapyTasksDone: $therapyTasksDone, ')
          ..write('fluidIntakeMl: $fluidIntakeMl, ')
          ..write('menstruation: $menstruation, ')
          ..write('mostPleasantWeekly: $mostPleasantWeekly, ')
          ..write('mostUnpleasantWeekly: $mostUnpleasantWeekly, ')
          ..write('customValuesJson: $customValuesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    dayKey,
    dailyGoal,
    dailyGoalAchieved,
    pleasantEvents,
    difficultEvents,
    selfEfficacyMoment,
    distress,
    selfCompassion,
    suicidalIdeation,
    dissociation,
    sleepQuality,
    newWaysJson,
    skillsApplied,
    therapyTrust,
    problemBehaviorsJson,
    pleasantActivities,
    exerciseLevel,
    therapyTasksDone,
    fluidIntakeMl,
    menstruation,
    mostPleasantWeekly,
    mostUnpleasantWeekly,
    customValuesJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLog &&
          other.dayKey == this.dayKey &&
          other.dailyGoal == this.dailyGoal &&
          other.dailyGoalAchieved == this.dailyGoalAchieved &&
          other.pleasantEvents == this.pleasantEvents &&
          other.difficultEvents == this.difficultEvents &&
          other.selfEfficacyMoment == this.selfEfficacyMoment &&
          other.distress == this.distress &&
          other.selfCompassion == this.selfCompassion &&
          other.suicidalIdeation == this.suicidalIdeation &&
          other.dissociation == this.dissociation &&
          other.sleepQuality == this.sleepQuality &&
          other.newWaysJson == this.newWaysJson &&
          other.skillsApplied == this.skillsApplied &&
          other.therapyTrust == this.therapyTrust &&
          other.problemBehaviorsJson == this.problemBehaviorsJson &&
          other.pleasantActivities == this.pleasantActivities &&
          other.exerciseLevel == this.exerciseLevel &&
          other.therapyTasksDone == this.therapyTasksDone &&
          other.fluidIntakeMl == this.fluidIntakeMl &&
          other.menstruation == this.menstruation &&
          other.mostPleasantWeekly == this.mostPleasantWeekly &&
          other.mostUnpleasantWeekly == this.mostUnpleasantWeekly &&
          other.customValuesJson == this.customValuesJson);
}

class DailyLogsCompanion extends UpdateCompanion<DailyLog> {
  final Value<int> dayKey;
  final Value<String> dailyGoal;
  final Value<bool?> dailyGoalAchieved;
  final Value<String> pleasantEvents;
  final Value<String> difficultEvents;
  final Value<String> selfEfficacyMoment;
  final Value<int> distress;
  final Value<int> selfCompassion;
  final Value<int> suicidalIdeation;
  final Value<int> dissociation;
  final Value<int> sleepQuality;
  final Value<String> newWaysJson;
  final Value<int> skillsApplied;
  final Value<int> therapyTrust;
  final Value<String> problemBehaviorsJson;
  final Value<int> pleasantActivities;
  final Value<int> exerciseLevel;
  final Value<bool> therapyTasksDone;
  final Value<int> fluidIntakeMl;
  final Value<bool> menstruation;
  final Value<String> mostPleasantWeekly;
  final Value<String> mostUnpleasantWeekly;
  final Value<String> customValuesJson;
  const DailyLogsCompanion({
    this.dayKey = const Value.absent(),
    this.dailyGoal = const Value.absent(),
    this.dailyGoalAchieved = const Value.absent(),
    this.pleasantEvents = const Value.absent(),
    this.difficultEvents = const Value.absent(),
    this.selfEfficacyMoment = const Value.absent(),
    this.distress = const Value.absent(),
    this.selfCompassion = const Value.absent(),
    this.suicidalIdeation = const Value.absent(),
    this.dissociation = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.newWaysJson = const Value.absent(),
    this.skillsApplied = const Value.absent(),
    this.therapyTrust = const Value.absent(),
    this.problemBehaviorsJson = const Value.absent(),
    this.pleasantActivities = const Value.absent(),
    this.exerciseLevel = const Value.absent(),
    this.therapyTasksDone = const Value.absent(),
    this.fluidIntakeMl = const Value.absent(),
    this.menstruation = const Value.absent(),
    this.mostPleasantWeekly = const Value.absent(),
    this.mostUnpleasantWeekly = const Value.absent(),
    this.customValuesJson = const Value.absent(),
  });
  DailyLogsCompanion.insert({
    this.dayKey = const Value.absent(),
    this.dailyGoal = const Value.absent(),
    this.dailyGoalAchieved = const Value.absent(),
    this.pleasantEvents = const Value.absent(),
    this.difficultEvents = const Value.absent(),
    this.selfEfficacyMoment = const Value.absent(),
    this.distress = const Value.absent(),
    this.selfCompassion = const Value.absent(),
    this.suicidalIdeation = const Value.absent(),
    this.dissociation = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.newWaysJson = const Value.absent(),
    this.skillsApplied = const Value.absent(),
    this.therapyTrust = const Value.absent(),
    this.problemBehaviorsJson = const Value.absent(),
    this.pleasantActivities = const Value.absent(),
    this.exerciseLevel = const Value.absent(),
    this.therapyTasksDone = const Value.absent(),
    this.fluidIntakeMl = const Value.absent(),
    this.menstruation = const Value.absent(),
    this.mostPleasantWeekly = const Value.absent(),
    this.mostUnpleasantWeekly = const Value.absent(),
    this.customValuesJson = const Value.absent(),
  });
  static Insertable<DailyLog> custom({
    Expression<int>? dayKey,
    Expression<String>? dailyGoal,
    Expression<bool>? dailyGoalAchieved,
    Expression<String>? pleasantEvents,
    Expression<String>? difficultEvents,
    Expression<String>? selfEfficacyMoment,
    Expression<int>? distress,
    Expression<int>? selfCompassion,
    Expression<int>? suicidalIdeation,
    Expression<int>? dissociation,
    Expression<int>? sleepQuality,
    Expression<String>? newWaysJson,
    Expression<int>? skillsApplied,
    Expression<int>? therapyTrust,
    Expression<String>? problemBehaviorsJson,
    Expression<int>? pleasantActivities,
    Expression<int>? exerciseLevel,
    Expression<bool>? therapyTasksDone,
    Expression<int>? fluidIntakeMl,
    Expression<bool>? menstruation,
    Expression<String>? mostPleasantWeekly,
    Expression<String>? mostUnpleasantWeekly,
    Expression<String>? customValuesJson,
  }) {
    return RawValuesInsertable({
      if (dayKey != null) 'day_key': dayKey,
      if (dailyGoal != null) 'daily_goal': dailyGoal,
      if (dailyGoalAchieved != null) 'daily_goal_achieved': dailyGoalAchieved,
      if (pleasantEvents != null) 'pleasant_events': pleasantEvents,
      if (difficultEvents != null) 'difficult_events': difficultEvents,
      if (selfEfficacyMoment != null)
        'self_efficacy_moment': selfEfficacyMoment,
      if (distress != null) 'distress': distress,
      if (selfCompassion != null) 'self_compassion': selfCompassion,
      if (suicidalIdeation != null) 'suicidal_ideation': suicidalIdeation,
      if (dissociation != null) 'dissociation': dissociation,
      if (sleepQuality != null) 'sleep_quality': sleepQuality,
      if (newWaysJson != null) 'new_ways_json': newWaysJson,
      if (skillsApplied != null) 'skills_applied': skillsApplied,
      if (therapyTrust != null) 'therapy_trust': therapyTrust,
      if (problemBehaviorsJson != null)
        'problem_behaviors_json': problemBehaviorsJson,
      if (pleasantActivities != null) 'pleasant_activities': pleasantActivities,
      if (exerciseLevel != null) 'exercise_level': exerciseLevel,
      if (therapyTasksDone != null) 'therapy_tasks_done': therapyTasksDone,
      if (fluidIntakeMl != null) 'fluid_intake_ml': fluidIntakeMl,
      if (menstruation != null) 'menstruation': menstruation,
      if (mostPleasantWeekly != null)
        'most_pleasant_weekly': mostPleasantWeekly,
      if (mostUnpleasantWeekly != null)
        'most_unpleasant_weekly': mostUnpleasantWeekly,
      if (customValuesJson != null) 'custom_values_json': customValuesJson,
    });
  }

  DailyLogsCompanion copyWith({
    Value<int>? dayKey,
    Value<String>? dailyGoal,
    Value<bool?>? dailyGoalAchieved,
    Value<String>? pleasantEvents,
    Value<String>? difficultEvents,
    Value<String>? selfEfficacyMoment,
    Value<int>? distress,
    Value<int>? selfCompassion,
    Value<int>? suicidalIdeation,
    Value<int>? dissociation,
    Value<int>? sleepQuality,
    Value<String>? newWaysJson,
    Value<int>? skillsApplied,
    Value<int>? therapyTrust,
    Value<String>? problemBehaviorsJson,
    Value<int>? pleasantActivities,
    Value<int>? exerciseLevel,
    Value<bool>? therapyTasksDone,
    Value<int>? fluidIntakeMl,
    Value<bool>? menstruation,
    Value<String>? mostPleasantWeekly,
    Value<String>? mostUnpleasantWeekly,
    Value<String>? customValuesJson,
  }) {
    return DailyLogsCompanion(
      dayKey: dayKey ?? this.dayKey,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      dailyGoalAchieved: dailyGoalAchieved ?? this.dailyGoalAchieved,
      pleasantEvents: pleasantEvents ?? this.pleasantEvents,
      difficultEvents: difficultEvents ?? this.difficultEvents,
      selfEfficacyMoment: selfEfficacyMoment ?? this.selfEfficacyMoment,
      distress: distress ?? this.distress,
      selfCompassion: selfCompassion ?? this.selfCompassion,
      suicidalIdeation: suicidalIdeation ?? this.suicidalIdeation,
      dissociation: dissociation ?? this.dissociation,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      newWaysJson: newWaysJson ?? this.newWaysJson,
      skillsApplied: skillsApplied ?? this.skillsApplied,
      therapyTrust: therapyTrust ?? this.therapyTrust,
      problemBehaviorsJson: problemBehaviorsJson ?? this.problemBehaviorsJson,
      pleasantActivities: pleasantActivities ?? this.pleasantActivities,
      exerciseLevel: exerciseLevel ?? this.exerciseLevel,
      therapyTasksDone: therapyTasksDone ?? this.therapyTasksDone,
      fluidIntakeMl: fluidIntakeMl ?? this.fluidIntakeMl,
      menstruation: menstruation ?? this.menstruation,
      mostPleasantWeekly: mostPleasantWeekly ?? this.mostPleasantWeekly,
      mostUnpleasantWeekly: mostUnpleasantWeekly ?? this.mostUnpleasantWeekly,
      customValuesJson: customValuesJson ?? this.customValuesJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dayKey.present) {
      map['day_key'] = Variable<int>(dayKey.value);
    }
    if (dailyGoal.present) {
      map['daily_goal'] = Variable<String>(dailyGoal.value);
    }
    if (dailyGoalAchieved.present) {
      map['daily_goal_achieved'] = Variable<bool>(dailyGoalAchieved.value);
    }
    if (pleasantEvents.present) {
      map['pleasant_events'] = Variable<String>(pleasantEvents.value);
    }
    if (difficultEvents.present) {
      map['difficult_events'] = Variable<String>(difficultEvents.value);
    }
    if (selfEfficacyMoment.present) {
      map['self_efficacy_moment'] = Variable<String>(selfEfficacyMoment.value);
    }
    if (distress.present) {
      map['distress'] = Variable<int>(distress.value);
    }
    if (selfCompassion.present) {
      map['self_compassion'] = Variable<int>(selfCompassion.value);
    }
    if (suicidalIdeation.present) {
      map['suicidal_ideation'] = Variable<int>(suicidalIdeation.value);
    }
    if (dissociation.present) {
      map['dissociation'] = Variable<int>(dissociation.value);
    }
    if (sleepQuality.present) {
      map['sleep_quality'] = Variable<int>(sleepQuality.value);
    }
    if (newWaysJson.present) {
      map['new_ways_json'] = Variable<String>(newWaysJson.value);
    }
    if (skillsApplied.present) {
      map['skills_applied'] = Variable<int>(skillsApplied.value);
    }
    if (therapyTrust.present) {
      map['therapy_trust'] = Variable<int>(therapyTrust.value);
    }
    if (problemBehaviorsJson.present) {
      map['problem_behaviors_json'] = Variable<String>(
        problemBehaviorsJson.value,
      );
    }
    if (pleasantActivities.present) {
      map['pleasant_activities'] = Variable<int>(pleasantActivities.value);
    }
    if (exerciseLevel.present) {
      map['exercise_level'] = Variable<int>(exerciseLevel.value);
    }
    if (therapyTasksDone.present) {
      map['therapy_tasks_done'] = Variable<bool>(therapyTasksDone.value);
    }
    if (fluidIntakeMl.present) {
      map['fluid_intake_ml'] = Variable<int>(fluidIntakeMl.value);
    }
    if (menstruation.present) {
      map['menstruation'] = Variable<bool>(menstruation.value);
    }
    if (mostPleasantWeekly.present) {
      map['most_pleasant_weekly'] = Variable<String>(mostPleasantWeekly.value);
    }
    if (mostUnpleasantWeekly.present) {
      map['most_unpleasant_weekly'] = Variable<String>(
        mostUnpleasantWeekly.value,
      );
    }
    if (customValuesJson.present) {
      map['custom_values_json'] = Variable<String>(customValuesJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogsCompanion(')
          ..write('dayKey: $dayKey, ')
          ..write('dailyGoal: $dailyGoal, ')
          ..write('dailyGoalAchieved: $dailyGoalAchieved, ')
          ..write('pleasantEvents: $pleasantEvents, ')
          ..write('difficultEvents: $difficultEvents, ')
          ..write('selfEfficacyMoment: $selfEfficacyMoment, ')
          ..write('distress: $distress, ')
          ..write('selfCompassion: $selfCompassion, ')
          ..write('suicidalIdeation: $suicidalIdeation, ')
          ..write('dissociation: $dissociation, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('newWaysJson: $newWaysJson, ')
          ..write('skillsApplied: $skillsApplied, ')
          ..write('therapyTrust: $therapyTrust, ')
          ..write('problemBehaviorsJson: $problemBehaviorsJson, ')
          ..write('pleasantActivities: $pleasantActivities, ')
          ..write('exerciseLevel: $exerciseLevel, ')
          ..write('therapyTasksDone: $therapyTasksDone, ')
          ..write('fluidIntakeMl: $fluidIntakeMl, ')
          ..write('menstruation: $menstruation, ')
          ..write('mostPleasantWeekly: $mostPleasantWeekly, ')
          ..write('mostUnpleasantWeekly: $mostUnpleasantWeekly, ')
          ..write('customValuesJson: $customValuesJson')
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
      Value<int> crisisPopupWindowMinutes,
      Value<bool> showCrisisContacts,
      Value<String> trustedContactNumber,
      Value<String> crisisHotlineNumber,
      Value<String?> languageCode,
      Value<String> themeMode,
      Value<String> logLayoutJson,
      Value<String> skillsLibraryJson,
      Value<String?> checkInTimesJson,
      Value<String> dailyGoalMorningTimes,
      Value<String> dailyGoalEveningTimes,
      Value<String> curveReminderTimes,
      Value<String> defaultTab,
      Value<String> userName,
      Value<bool> userNamePrompted,
      Value<String> curveLockMode,
      Value<String> goalsLockMode,
      Value<String> logLockMode,
      Value<String> reviewSettingsJson,
    });
typedef $$LogbookSettingsTableUpdateCompanionBuilder =
    LogbookSettingsCompanion Function({
      Value<int> id,
      Value<int> dayStartHour,
      Value<String> targetBehaviors,
      Value<String> skills,
      Value<int> crisisPopupWindowMinutes,
      Value<bool> showCrisisContacts,
      Value<String> trustedContactNumber,
      Value<String> crisisHotlineNumber,
      Value<String?> languageCode,
      Value<String> themeMode,
      Value<String> logLayoutJson,
      Value<String> skillsLibraryJson,
      Value<String?> checkInTimesJson,
      Value<String> dailyGoalMorningTimes,
      Value<String> dailyGoalEveningTimes,
      Value<String> curveReminderTimes,
      Value<String> defaultTab,
      Value<String> userName,
      Value<bool> userNamePrompted,
      Value<String> curveLockMode,
      Value<String> goalsLockMode,
      Value<String> logLockMode,
      Value<String> reviewSettingsJson,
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

  ColumnFilters<int> get crisisPopupWindowMinutes => $composableBuilder(
    column: $table.crisisPopupWindowMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showCrisisContacts => $composableBuilder(
    column: $table.showCrisisContacts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trustedContactNumber => $composableBuilder(
    column: $table.trustedContactNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crisisHotlineNumber => $composableBuilder(
    column: $table.crisisHotlineNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logLayoutJson => $composableBuilder(
    column: $table.logLayoutJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillsLibraryJson => $composableBuilder(
    column: $table.skillsLibraryJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkInTimesJson => $composableBuilder(
    column: $table.checkInTimesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dailyGoalMorningTimes => $composableBuilder(
    column: $table.dailyGoalMorningTimes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dailyGoalEveningTimes => $composableBuilder(
    column: $table.dailyGoalEveningTimes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get curveReminderTimes => $composableBuilder(
    column: $table.curveReminderTimes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultTab => $composableBuilder(
    column: $table.defaultTab,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get userNamePrompted => $composableBuilder(
    column: $table.userNamePrompted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get curveLockMode => $composableBuilder(
    column: $table.curveLockMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalsLockMode => $composableBuilder(
    column: $table.goalsLockMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logLockMode => $composableBuilder(
    column: $table.logLockMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewSettingsJson => $composableBuilder(
    column: $table.reviewSettingsJson,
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

  ColumnOrderings<int> get crisisPopupWindowMinutes => $composableBuilder(
    column: $table.crisisPopupWindowMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showCrisisContacts => $composableBuilder(
    column: $table.showCrisisContacts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trustedContactNumber => $composableBuilder(
    column: $table.trustedContactNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crisisHotlineNumber => $composableBuilder(
    column: $table.crisisHotlineNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logLayoutJson => $composableBuilder(
    column: $table.logLayoutJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillsLibraryJson => $composableBuilder(
    column: $table.skillsLibraryJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkInTimesJson => $composableBuilder(
    column: $table.checkInTimesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dailyGoalMorningTimes => $composableBuilder(
    column: $table.dailyGoalMorningTimes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dailyGoalEveningTimes => $composableBuilder(
    column: $table.dailyGoalEveningTimes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get curveReminderTimes => $composableBuilder(
    column: $table.curveReminderTimes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultTab => $composableBuilder(
    column: $table.defaultTab,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get userNamePrompted => $composableBuilder(
    column: $table.userNamePrompted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get curveLockMode => $composableBuilder(
    column: $table.curveLockMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalsLockMode => $composableBuilder(
    column: $table.goalsLockMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logLockMode => $composableBuilder(
    column: $table.logLockMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewSettingsJson => $composableBuilder(
    column: $table.reviewSettingsJson,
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

  GeneratedColumn<int> get crisisPopupWindowMinutes => $composableBuilder(
    column: $table.crisisPopupWindowMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showCrisisContacts => $composableBuilder(
    column: $table.showCrisisContacts,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trustedContactNumber => $composableBuilder(
    column: $table.trustedContactNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get crisisHotlineNumber => $composableBuilder(
    column: $table.crisisHotlineNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get logLayoutJson => $composableBuilder(
    column: $table.logLayoutJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skillsLibraryJson => $composableBuilder(
    column: $table.skillsLibraryJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checkInTimesJson => $composableBuilder(
    column: $table.checkInTimesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dailyGoalMorningTimes => $composableBuilder(
    column: $table.dailyGoalMorningTimes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dailyGoalEveningTimes => $composableBuilder(
    column: $table.dailyGoalEveningTimes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get curveReminderTimes => $composableBuilder(
    column: $table.curveReminderTimes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultTab => $composableBuilder(
    column: $table.defaultTab,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<bool> get userNamePrompted => $composableBuilder(
    column: $table.userNamePrompted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get curveLockMode => $composableBuilder(
    column: $table.curveLockMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goalsLockMode => $composableBuilder(
    column: $table.goalsLockMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logLockMode => $composableBuilder(
    column: $table.logLockMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewSettingsJson => $composableBuilder(
    column: $table.reviewSettingsJson,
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
                Value<int> crisisPopupWindowMinutes = const Value.absent(),
                Value<bool> showCrisisContacts = const Value.absent(),
                Value<String> trustedContactNumber = const Value.absent(),
                Value<String> crisisHotlineNumber = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> logLayoutJson = const Value.absent(),
                Value<String> skillsLibraryJson = const Value.absent(),
                Value<String?> checkInTimesJson = const Value.absent(),
                Value<String> dailyGoalMorningTimes = const Value.absent(),
                Value<String> dailyGoalEveningTimes = const Value.absent(),
                Value<String> curveReminderTimes = const Value.absent(),
                Value<String> defaultTab = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<bool> userNamePrompted = const Value.absent(),
                Value<String> curveLockMode = const Value.absent(),
                Value<String> goalsLockMode = const Value.absent(),
                Value<String> logLockMode = const Value.absent(),
                Value<String> reviewSettingsJson = const Value.absent(),
              }) => LogbookSettingsCompanion(
                id: id,
                dayStartHour: dayStartHour,
                targetBehaviors: targetBehaviors,
                skills: skills,
                crisisPopupWindowMinutes: crisisPopupWindowMinutes,
                showCrisisContacts: showCrisisContacts,
                trustedContactNumber: trustedContactNumber,
                crisisHotlineNumber: crisisHotlineNumber,
                languageCode: languageCode,
                themeMode: themeMode,
                logLayoutJson: logLayoutJson,
                skillsLibraryJson: skillsLibraryJson,
                checkInTimesJson: checkInTimesJson,
                dailyGoalMorningTimes: dailyGoalMorningTimes,
                dailyGoalEveningTimes: dailyGoalEveningTimes,
                curveReminderTimes: curveReminderTimes,
                defaultTab: defaultTab,
                userName: userName,
                userNamePrompted: userNamePrompted,
                curveLockMode: curveLockMode,
                goalsLockMode: goalsLockMode,
                logLockMode: logLockMode,
                reviewSettingsJson: reviewSettingsJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dayStartHour = const Value.absent(),
                Value<String> targetBehaviors = const Value.absent(),
                Value<String> skills = const Value.absent(),
                Value<int> crisisPopupWindowMinutes = const Value.absent(),
                Value<bool> showCrisisContacts = const Value.absent(),
                Value<String> trustedContactNumber = const Value.absent(),
                Value<String> crisisHotlineNumber = const Value.absent(),
                Value<String?> languageCode = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> logLayoutJson = const Value.absent(),
                Value<String> skillsLibraryJson = const Value.absent(),
                Value<String?> checkInTimesJson = const Value.absent(),
                Value<String> dailyGoalMorningTimes = const Value.absent(),
                Value<String> dailyGoalEveningTimes = const Value.absent(),
                Value<String> curveReminderTimes = const Value.absent(),
                Value<String> defaultTab = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<bool> userNamePrompted = const Value.absent(),
                Value<String> curveLockMode = const Value.absent(),
                Value<String> goalsLockMode = const Value.absent(),
                Value<String> logLockMode = const Value.absent(),
                Value<String> reviewSettingsJson = const Value.absent(),
              }) => LogbookSettingsCompanion.insert(
                id: id,
                dayStartHour: dayStartHour,
                targetBehaviors: targetBehaviors,
                skills: skills,
                crisisPopupWindowMinutes: crisisPopupWindowMinutes,
                showCrisisContacts: showCrisisContacts,
                trustedContactNumber: trustedContactNumber,
                crisisHotlineNumber: crisisHotlineNumber,
                languageCode: languageCode,
                themeMode: themeMode,
                logLayoutJson: logLayoutJson,
                skillsLibraryJson: skillsLibraryJson,
                checkInTimesJson: checkInTimesJson,
                dailyGoalMorningTimes: dailyGoalMorningTimes,
                dailyGoalEveningTimes: dailyGoalEveningTimes,
                curveReminderTimes: curveReminderTimes,
                defaultTab: defaultTab,
                userName: userName,
                userNamePrompted: userNamePrompted,
                curveLockMode: curveLockMode,
                goalsLockMode: goalsLockMode,
                logLockMode: logLockMode,
                reviewSettingsJson: reviewSettingsJson,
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
typedef $$DailyLogsTableCreateCompanionBuilder =
    DailyLogsCompanion Function({
      Value<int> dayKey,
      Value<String> dailyGoal,
      Value<bool?> dailyGoalAchieved,
      Value<String> pleasantEvents,
      Value<String> difficultEvents,
      Value<String> selfEfficacyMoment,
      Value<int> distress,
      Value<int> selfCompassion,
      Value<int> suicidalIdeation,
      Value<int> dissociation,
      Value<int> sleepQuality,
      Value<String> newWaysJson,
      Value<int> skillsApplied,
      Value<int> therapyTrust,
      Value<String> problemBehaviorsJson,
      Value<int> pleasantActivities,
      Value<int> exerciseLevel,
      Value<bool> therapyTasksDone,
      Value<int> fluidIntakeMl,
      Value<bool> menstruation,
      Value<String> mostPleasantWeekly,
      Value<String> mostUnpleasantWeekly,
      Value<String> customValuesJson,
    });
typedef $$DailyLogsTableUpdateCompanionBuilder =
    DailyLogsCompanion Function({
      Value<int> dayKey,
      Value<String> dailyGoal,
      Value<bool?> dailyGoalAchieved,
      Value<String> pleasantEvents,
      Value<String> difficultEvents,
      Value<String> selfEfficacyMoment,
      Value<int> distress,
      Value<int> selfCompassion,
      Value<int> suicidalIdeation,
      Value<int> dissociation,
      Value<int> sleepQuality,
      Value<String> newWaysJson,
      Value<int> skillsApplied,
      Value<int> therapyTrust,
      Value<String> problemBehaviorsJson,
      Value<int> pleasantActivities,
      Value<int> exerciseLevel,
      Value<bool> therapyTasksDone,
      Value<int> fluidIntakeMl,
      Value<bool> menstruation,
      Value<String> mostPleasantWeekly,
      Value<String> mostUnpleasantWeekly,
      Value<String> customValuesJson,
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

  ColumnFilters<String> get dailyGoal => $composableBuilder(
    column: $table.dailyGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dailyGoalAchieved => $composableBuilder(
    column: $table.dailyGoalAchieved,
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

  ColumnFilters<String> get selfEfficacyMoment => $composableBuilder(
    column: $table.selfEfficacyMoment,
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

  ColumnFilters<int> get suicidalIdeation => $composableBuilder(
    column: $table.suicidalIdeation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dissociation => $composableBuilder(
    column: $table.dissociation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get newWaysJson => $composableBuilder(
    column: $table.newWaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skillsApplied => $composableBuilder(
    column: $table.skillsApplied,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get therapyTrust => $composableBuilder(
    column: $table.therapyTrust,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get problemBehaviorsJson => $composableBuilder(
    column: $table.problemBehaviorsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pleasantActivities => $composableBuilder(
    column: $table.pleasantActivities,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseLevel => $composableBuilder(
    column: $table.exerciseLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get therapyTasksDone => $composableBuilder(
    column: $table.therapyTasksDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fluidIntakeMl => $composableBuilder(
    column: $table.fluidIntakeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get menstruation => $composableBuilder(
    column: $table.menstruation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mostPleasantWeekly => $composableBuilder(
    column: $table.mostPleasantWeekly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mostUnpleasantWeekly => $composableBuilder(
    column: $table.mostUnpleasantWeekly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customValuesJson => $composableBuilder(
    column: $table.customValuesJson,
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

  ColumnOrderings<String> get dailyGoal => $composableBuilder(
    column: $table.dailyGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dailyGoalAchieved => $composableBuilder(
    column: $table.dailyGoalAchieved,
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

  ColumnOrderings<String> get selfEfficacyMoment => $composableBuilder(
    column: $table.selfEfficacyMoment,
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

  ColumnOrderings<int> get suicidalIdeation => $composableBuilder(
    column: $table.suicidalIdeation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dissociation => $composableBuilder(
    column: $table.dissociation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get newWaysJson => $composableBuilder(
    column: $table.newWaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skillsApplied => $composableBuilder(
    column: $table.skillsApplied,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get therapyTrust => $composableBuilder(
    column: $table.therapyTrust,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get problemBehaviorsJson => $composableBuilder(
    column: $table.problemBehaviorsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pleasantActivities => $composableBuilder(
    column: $table.pleasantActivities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseLevel => $composableBuilder(
    column: $table.exerciseLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get therapyTasksDone => $composableBuilder(
    column: $table.therapyTasksDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fluidIntakeMl => $composableBuilder(
    column: $table.fluidIntakeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get menstruation => $composableBuilder(
    column: $table.menstruation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mostPleasantWeekly => $composableBuilder(
    column: $table.mostPleasantWeekly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mostUnpleasantWeekly => $composableBuilder(
    column: $table.mostUnpleasantWeekly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customValuesJson => $composableBuilder(
    column: $table.customValuesJson,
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

  GeneratedColumn<String> get dailyGoal =>
      $composableBuilder(column: $table.dailyGoal, builder: (column) => column);

  GeneratedColumn<bool> get dailyGoalAchieved => $composableBuilder(
    column: $table.dailyGoalAchieved,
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

  GeneratedColumn<String> get selfEfficacyMoment => $composableBuilder(
    column: $table.selfEfficacyMoment,
    builder: (column) => column,
  );

  GeneratedColumn<int> get distress =>
      $composableBuilder(column: $table.distress, builder: (column) => column);

  GeneratedColumn<int> get selfCompassion => $composableBuilder(
    column: $table.selfCompassion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get suicidalIdeation => $composableBuilder(
    column: $table.suicidalIdeation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dissociation => $composableBuilder(
    column: $table.dissociation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get newWaysJson => $composableBuilder(
    column: $table.newWaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get skillsApplied => $composableBuilder(
    column: $table.skillsApplied,
    builder: (column) => column,
  );

  GeneratedColumn<int> get therapyTrust => $composableBuilder(
    column: $table.therapyTrust,
    builder: (column) => column,
  );

  GeneratedColumn<String> get problemBehaviorsJson => $composableBuilder(
    column: $table.problemBehaviorsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pleasantActivities => $composableBuilder(
    column: $table.pleasantActivities,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseLevel => $composableBuilder(
    column: $table.exerciseLevel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get therapyTasksDone => $composableBuilder(
    column: $table.therapyTasksDone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fluidIntakeMl => $composableBuilder(
    column: $table.fluidIntakeMl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get menstruation => $composableBuilder(
    column: $table.menstruation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mostPleasantWeekly => $composableBuilder(
    column: $table.mostPleasantWeekly,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mostUnpleasantWeekly => $composableBuilder(
    column: $table.mostUnpleasantWeekly,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customValuesJson => $composableBuilder(
    column: $table.customValuesJson,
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
                Value<String> dailyGoal = const Value.absent(),
                Value<bool?> dailyGoalAchieved = const Value.absent(),
                Value<String> pleasantEvents = const Value.absent(),
                Value<String> difficultEvents = const Value.absent(),
                Value<String> selfEfficacyMoment = const Value.absent(),
                Value<int> distress = const Value.absent(),
                Value<int> selfCompassion = const Value.absent(),
                Value<int> suicidalIdeation = const Value.absent(),
                Value<int> dissociation = const Value.absent(),
                Value<int> sleepQuality = const Value.absent(),
                Value<String> newWaysJson = const Value.absent(),
                Value<int> skillsApplied = const Value.absent(),
                Value<int> therapyTrust = const Value.absent(),
                Value<String> problemBehaviorsJson = const Value.absent(),
                Value<int> pleasantActivities = const Value.absent(),
                Value<int> exerciseLevel = const Value.absent(),
                Value<bool> therapyTasksDone = const Value.absent(),
                Value<int> fluidIntakeMl = const Value.absent(),
                Value<bool> menstruation = const Value.absent(),
                Value<String> mostPleasantWeekly = const Value.absent(),
                Value<String> mostUnpleasantWeekly = const Value.absent(),
                Value<String> customValuesJson = const Value.absent(),
              }) => DailyLogsCompanion(
                dayKey: dayKey,
                dailyGoal: dailyGoal,
                dailyGoalAchieved: dailyGoalAchieved,
                pleasantEvents: pleasantEvents,
                difficultEvents: difficultEvents,
                selfEfficacyMoment: selfEfficacyMoment,
                distress: distress,
                selfCompassion: selfCompassion,
                suicidalIdeation: suicidalIdeation,
                dissociation: dissociation,
                sleepQuality: sleepQuality,
                newWaysJson: newWaysJson,
                skillsApplied: skillsApplied,
                therapyTrust: therapyTrust,
                problemBehaviorsJson: problemBehaviorsJson,
                pleasantActivities: pleasantActivities,
                exerciseLevel: exerciseLevel,
                therapyTasksDone: therapyTasksDone,
                fluidIntakeMl: fluidIntakeMl,
                menstruation: menstruation,
                mostPleasantWeekly: mostPleasantWeekly,
                mostUnpleasantWeekly: mostUnpleasantWeekly,
                customValuesJson: customValuesJson,
              ),
          createCompanionCallback:
              ({
                Value<int> dayKey = const Value.absent(),
                Value<String> dailyGoal = const Value.absent(),
                Value<bool?> dailyGoalAchieved = const Value.absent(),
                Value<String> pleasantEvents = const Value.absent(),
                Value<String> difficultEvents = const Value.absent(),
                Value<String> selfEfficacyMoment = const Value.absent(),
                Value<int> distress = const Value.absent(),
                Value<int> selfCompassion = const Value.absent(),
                Value<int> suicidalIdeation = const Value.absent(),
                Value<int> dissociation = const Value.absent(),
                Value<int> sleepQuality = const Value.absent(),
                Value<String> newWaysJson = const Value.absent(),
                Value<int> skillsApplied = const Value.absent(),
                Value<int> therapyTrust = const Value.absent(),
                Value<String> problemBehaviorsJson = const Value.absent(),
                Value<int> pleasantActivities = const Value.absent(),
                Value<int> exerciseLevel = const Value.absent(),
                Value<bool> therapyTasksDone = const Value.absent(),
                Value<int> fluidIntakeMl = const Value.absent(),
                Value<bool> menstruation = const Value.absent(),
                Value<String> mostPleasantWeekly = const Value.absent(),
                Value<String> mostUnpleasantWeekly = const Value.absent(),
                Value<String> customValuesJson = const Value.absent(),
              }) => DailyLogsCompanion.insert(
                dayKey: dayKey,
                dailyGoal: dailyGoal,
                dailyGoalAchieved: dailyGoalAchieved,
                pleasantEvents: pleasantEvents,
                difficultEvents: difficultEvents,
                selfEfficacyMoment: selfEfficacyMoment,
                distress: distress,
                selfCompassion: selfCompassion,
                suicidalIdeation: suicidalIdeation,
                dissociation: dissociation,
                sleepQuality: sleepQuality,
                newWaysJson: newWaysJson,
                skillsApplied: skillsApplied,
                therapyTrust: therapyTrust,
                problemBehaviorsJson: problemBehaviorsJson,
                pleasantActivities: pleasantActivities,
                exerciseLevel: exerciseLevel,
                therapyTasksDone: therapyTasksDone,
                fluidIntakeMl: fluidIntakeMl,
                menstruation: menstruation,
                mostPleasantWeekly: mostPleasantWeekly,
                mostUnpleasantWeekly: mostUnpleasantWeekly,
                customValuesJson: customValuesJson,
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
