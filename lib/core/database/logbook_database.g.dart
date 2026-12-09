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
  static const VerificationMeta _showDissociationDiaryMeta =
      const VerificationMeta('showDissociationDiary');
  @override
  late final GeneratedColumn<bool> showDissociationDiary =
      GeneratedColumn<bool>(
        'show_dissociation_diary',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_dissociation_diary" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _showTensionDotNumbersMeta =
      const VerificationMeta('showTensionDotNumbers');
  @override
  late final GeneratedColumn<bool> showTensionDotNumbers =
      GeneratedColumn<bool>(
        'show_tension_dot_numbers',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_tension_dot_numbers" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _showDissociationDotNumbersMeta =
      const VerificationMeta('showDissociationDotNumbers');
  @override
  late final GeneratedColumn<bool> showDissociationDotNumbers =
      GeneratedColumn<bool>(
        'show_dissociation_dot_numbers',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("show_dissociation_dot_numbers" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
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
    showDissociationDiary,
    showTensionDotNumbers,
    showDissociationDotNumbers,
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
    if (data.containsKey('show_dissociation_diary')) {
      context.handle(
        _showDissociationDiaryMeta,
        showDissociationDiary.isAcceptableOrUnknown(
          data['show_dissociation_diary']!,
          _showDissociationDiaryMeta,
        ),
      );
    }
    if (data.containsKey('show_tension_dot_numbers')) {
      context.handle(
        _showTensionDotNumbersMeta,
        showTensionDotNumbers.isAcceptableOrUnknown(
          data['show_tension_dot_numbers']!,
          _showTensionDotNumbersMeta,
        ),
      );
    }
    if (data.containsKey('show_dissociation_dot_numbers')) {
      context.handle(
        _showDissociationDotNumbersMeta,
        showDissociationDotNumbers.isAcceptableOrUnknown(
          data['show_dissociation_dot_numbers']!,
          _showDissociationDotNumbersMeta,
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
      showDissociationDiary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_dissociation_diary'],
      )!,
      showTensionDotNumbers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_tension_dot_numbers'],
      )!,
      showDissociationDotNumbers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_dissociation_dot_numbers'],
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
  final bool showDissociationDiary;
  final bool showTensionDotNumbers;
  final bool showDissociationDotNumbers;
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
    required this.showDissociationDiary,
    required this.showTensionDotNumbers,
    required this.showDissociationDotNumbers,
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
    map['show_dissociation_diary'] = Variable<bool>(showDissociationDiary);
    map['show_tension_dot_numbers'] = Variable<bool>(showTensionDotNumbers);
    map['show_dissociation_dot_numbers'] = Variable<bool>(
      showDissociationDotNumbers,
    );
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
      showDissociationDiary: Value(showDissociationDiary),
      showTensionDotNumbers: Value(showTensionDotNumbers),
      showDissociationDotNumbers: Value(showDissociationDotNumbers),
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
      showDissociationDiary: serializer.fromJson<bool>(
        json['showDissociationDiary'],
      ),
      showTensionDotNumbers: serializer.fromJson<bool>(
        json['showTensionDotNumbers'],
      ),
      showDissociationDotNumbers: serializer.fromJson<bool>(
        json['showDissociationDotNumbers'],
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
      'showDissociationDiary': serializer.toJson<bool>(showDissociationDiary),
      'showTensionDotNumbers': serializer.toJson<bool>(showTensionDotNumbers),
      'showDissociationDotNumbers': serializer.toJson<bool>(
        showDissociationDotNumbers,
      ),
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
    bool? showDissociationDiary,
    bool? showTensionDotNumbers,
    bool? showDissociationDotNumbers,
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
    showDissociationDiary: showDissociationDiary ?? this.showDissociationDiary,
    showTensionDotNumbers: showTensionDotNumbers ?? this.showTensionDotNumbers,
    showDissociationDotNumbers:
        showDissociationDotNumbers ?? this.showDissociationDotNumbers,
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
      showDissociationDiary: data.showDissociationDiary.present
          ? data.showDissociationDiary.value
          : this.showDissociationDiary,
      showTensionDotNumbers: data.showTensionDotNumbers.present
          ? data.showTensionDotNumbers.value
          : this.showTensionDotNumbers,
      showDissociationDotNumbers: data.showDissociationDotNumbers.present
          ? data.showDissociationDotNumbers.value
          : this.showDissociationDotNumbers,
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
          ..write('reviewSettingsJson: $reviewSettingsJson, ')
          ..write('showDissociationDiary: $showDissociationDiary, ')
          ..write('showTensionDotNumbers: $showTensionDotNumbers, ')
          ..write('showDissociationDotNumbers: $showDissociationDotNumbers')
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
    showDissociationDiary,
    showTensionDotNumbers,
    showDissociationDotNumbers,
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
          other.reviewSettingsJson == this.reviewSettingsJson &&
          other.showDissociationDiary == this.showDissociationDiary &&
          other.showTensionDotNumbers == this.showTensionDotNumbers &&
          other.showDissociationDotNumbers == this.showDissociationDotNumbers);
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
  final Value<bool> showDissociationDiary;
  final Value<bool> showTensionDotNumbers;
  final Value<bool> showDissociationDotNumbers;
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
    this.showDissociationDiary = const Value.absent(),
    this.showTensionDotNumbers = const Value.absent(),
    this.showDissociationDotNumbers = const Value.absent(),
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
    this.showDissociationDiary = const Value.absent(),
    this.showTensionDotNumbers = const Value.absent(),
    this.showDissociationDotNumbers = const Value.absent(),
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
    Expression<bool>? showDissociationDiary,
    Expression<bool>? showTensionDotNumbers,
    Expression<bool>? showDissociationDotNumbers,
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
      if (showDissociationDiary != null)
        'show_dissociation_diary': showDissociationDiary,
      if (showTensionDotNumbers != null)
        'show_tension_dot_numbers': showTensionDotNumbers,
      if (showDissociationDotNumbers != null)
        'show_dissociation_dot_numbers': showDissociationDotNumbers,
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
    Value<bool>? showDissociationDiary,
    Value<bool>? showTensionDotNumbers,
    Value<bool>? showDissociationDotNumbers,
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
      showDissociationDiary:
          showDissociationDiary ?? this.showDissociationDiary,
      showTensionDotNumbers:
          showTensionDotNumbers ?? this.showTensionDotNumbers,
      showDissociationDotNumbers:
          showDissociationDotNumbers ?? this.showDissociationDotNumbers,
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
    if (showDissociationDiary.present) {
      map['show_dissociation_diary'] = Variable<bool>(
        showDissociationDiary.value,
      );
    }
    if (showTensionDotNumbers.present) {
      map['show_tension_dot_numbers'] = Variable<bool>(
        showTensionDotNumbers.value,
      );
    }
    if (showDissociationDotNumbers.present) {
      map['show_dissociation_dot_numbers'] = Variable<bool>(
        showDissociationDotNumbers.value,
      );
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
          ..write('reviewSettingsJson: $reviewSettingsJson, ')
          ..write('showDissociationDiary: $showDissociationDiary, ')
          ..write('showTensionDotNumbers: $showTensionDotNumbers, ')
          ..write('showDissociationDotNumbers: $showDissociationDotNumbers')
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
  static const VerificationMeta _occurredAtMillisMeta = const VerificationMeta(
    'occurredAtMillis',
  );
  @override
  late final GeneratedColumn<int> occurredAtMillis = GeneratedColumn<int>(
    'occurred_at_millis',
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
    occurredAtMillis,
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
    if (data.containsKey('occurred_at_millis')) {
      context.handle(
        _occurredAtMillisMeta,
        occurredAtMillis.isAcceptableOrUnknown(
          data['occurred_at_millis']!,
          _occurredAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMillisMeta);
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
      occurredAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}occurred_at_millis'],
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
  final int occurredAtMillis;
  final int tension;
  final String situation;
  final String thoughts;
  final String feelings;
  final String behavior;
  final String consequences;
  const CrisisAnalyse({
    required this.crisisKey,
    required this.occurredAtMillis,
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
    map['occurred_at_millis'] = Variable<int>(occurredAtMillis);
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
      occurredAtMillis: Value(occurredAtMillis),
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
      occurredAtMillis: serializer.fromJson<int>(json['occurredAtMillis']),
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
      'occurredAtMillis': serializer.toJson<int>(occurredAtMillis),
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
    int? occurredAtMillis,
    int? tension,
    String? situation,
    String? thoughts,
    String? feelings,
    String? behavior,
    String? consequences,
  }) => CrisisAnalyse(
    crisisKey: crisisKey ?? this.crisisKey,
    occurredAtMillis: occurredAtMillis ?? this.occurredAtMillis,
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
      occurredAtMillis: data.occurredAtMillis.present
          ? data.occurredAtMillis.value
          : this.occurredAtMillis,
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
          ..write('occurredAtMillis: $occurredAtMillis, ')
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
    occurredAtMillis,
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
          other.occurredAtMillis == this.occurredAtMillis &&
          other.tension == this.tension &&
          other.situation == this.situation &&
          other.thoughts == this.thoughts &&
          other.feelings == this.feelings &&
          other.behavior == this.behavior &&
          other.consequences == this.consequences);
}

class CrisisAnalysesCompanion extends UpdateCompanion<CrisisAnalyse> {
  final Value<String> crisisKey;
  final Value<int> occurredAtMillis;
  final Value<int> tension;
  final Value<String> situation;
  final Value<String> thoughts;
  final Value<String> feelings;
  final Value<String> behavior;
  final Value<String> consequences;
  final Value<int> rowid;
  const CrisisAnalysesCompanion({
    this.crisisKey = const Value.absent(),
    this.occurredAtMillis = const Value.absent(),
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
    required int occurredAtMillis,
    required int tension,
    this.situation = const Value.absent(),
    this.thoughts = const Value.absent(),
    this.feelings = const Value.absent(),
    this.behavior = const Value.absent(),
    this.consequences = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : crisisKey = Value(crisisKey),
       occurredAtMillis = Value(occurredAtMillis),
       tension = Value(tension);
  static Insertable<CrisisAnalyse> custom({
    Expression<String>? crisisKey,
    Expression<int>? occurredAtMillis,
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
      if (occurredAtMillis != null) 'occurred_at_millis': occurredAtMillis,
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
    Value<int>? occurredAtMillis,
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
      occurredAtMillis: occurredAtMillis ?? this.occurredAtMillis,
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
    if (occurredAtMillis.present) {
      map['occurred_at_millis'] = Variable<int>(occurredAtMillis.value);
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
          ..write('occurredAtMillis: $occurredAtMillis, ')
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

class $WeeklyReviewsTable extends WeeklyReviews
    with TableInfo<$WeeklyReviewsTable, WeeklyReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeeklyReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _weekMondayKeyMeta = const VerificationMeta(
    'weekMondayKey',
  );
  @override
  late final GeneratedColumn<int> weekMondayKey = GeneratedColumn<int>(
    'week_monday_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weeklyGoalsJsonMeta = const VerificationMeta(
    'weeklyGoalsJson',
  );
  @override
  late final GeneratedColumn<String> weeklyGoalsJson = GeneratedColumn<String>(
    'weekly_goals_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _highlightsJsonMeta = const VerificationMeta(
    'highlightsJson',
  );
  @override
  late final GeneratedColumn<String> highlightsJson = GeneratedColumn<String>(
    'highlights_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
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
  @override
  List<GeneratedColumn> get $columns => [
    weekMondayKey,
    weeklyGoalsJson,
    highlightsJson,
    mostPleasantWeekly,
    mostUnpleasantWeekly,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weekly_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeeklyReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('week_monday_key')) {
      context.handle(
        _weekMondayKeyMeta,
        weekMondayKey.isAcceptableOrUnknown(
          data['week_monday_key']!,
          _weekMondayKeyMeta,
        ),
      );
    }
    if (data.containsKey('weekly_goals_json')) {
      context.handle(
        _weeklyGoalsJsonMeta,
        weeklyGoalsJson.isAcceptableOrUnknown(
          data['weekly_goals_json']!,
          _weeklyGoalsJsonMeta,
        ),
      );
    }
    if (data.containsKey('highlights_json')) {
      context.handle(
        _highlightsJsonMeta,
        highlightsJson.isAcceptableOrUnknown(
          data['highlights_json']!,
          _highlightsJsonMeta,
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekMondayKey};
  @override
  WeeklyReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeeklyReview(
      weekMondayKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}week_monday_key'],
      )!,
      weeklyGoalsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekly_goals_json'],
      )!,
      highlightsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}highlights_json'],
      )!,
      mostPleasantWeekly: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}most_pleasant_weekly'],
      )!,
      mostUnpleasantWeekly: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}most_unpleasant_weekly'],
      )!,
    );
  }

  @override
  $WeeklyReviewsTable createAlias(String alias) {
    return $WeeklyReviewsTable(attachedDatabase, alias);
  }
}

class WeeklyReview extends DataClass implements Insertable<WeeklyReview> {
  final int weekMondayKey;
  final String weeklyGoalsJson;
  final String highlightsJson;
  final String mostPleasantWeekly;
  final String mostUnpleasantWeekly;
  const WeeklyReview({
    required this.weekMondayKey,
    required this.weeklyGoalsJson,
    required this.highlightsJson,
    required this.mostPleasantWeekly,
    required this.mostUnpleasantWeekly,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['week_monday_key'] = Variable<int>(weekMondayKey);
    map['weekly_goals_json'] = Variable<String>(weeklyGoalsJson);
    map['highlights_json'] = Variable<String>(highlightsJson);
    map['most_pleasant_weekly'] = Variable<String>(mostPleasantWeekly);
    map['most_unpleasant_weekly'] = Variable<String>(mostUnpleasantWeekly);
    return map;
  }

  WeeklyReviewsCompanion toCompanion(bool nullToAbsent) {
    return WeeklyReviewsCompanion(
      weekMondayKey: Value(weekMondayKey),
      weeklyGoalsJson: Value(weeklyGoalsJson),
      highlightsJson: Value(highlightsJson),
      mostPleasantWeekly: Value(mostPleasantWeekly),
      mostUnpleasantWeekly: Value(mostUnpleasantWeekly),
    );
  }

  factory WeeklyReview.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeeklyReview(
      weekMondayKey: serializer.fromJson<int>(json['weekMondayKey']),
      weeklyGoalsJson: serializer.fromJson<String>(json['weeklyGoalsJson']),
      highlightsJson: serializer.fromJson<String>(json['highlightsJson']),
      mostPleasantWeekly: serializer.fromJson<String>(
        json['mostPleasantWeekly'],
      ),
      mostUnpleasantWeekly: serializer.fromJson<String>(
        json['mostUnpleasantWeekly'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'weekMondayKey': serializer.toJson<int>(weekMondayKey),
      'weeklyGoalsJson': serializer.toJson<String>(weeklyGoalsJson),
      'highlightsJson': serializer.toJson<String>(highlightsJson),
      'mostPleasantWeekly': serializer.toJson<String>(mostPleasantWeekly),
      'mostUnpleasantWeekly': serializer.toJson<String>(mostUnpleasantWeekly),
    };
  }

  WeeklyReview copyWith({
    int? weekMondayKey,
    String? weeklyGoalsJson,
    String? highlightsJson,
    String? mostPleasantWeekly,
    String? mostUnpleasantWeekly,
  }) => WeeklyReview(
    weekMondayKey: weekMondayKey ?? this.weekMondayKey,
    weeklyGoalsJson: weeklyGoalsJson ?? this.weeklyGoalsJson,
    highlightsJson: highlightsJson ?? this.highlightsJson,
    mostPleasantWeekly: mostPleasantWeekly ?? this.mostPleasantWeekly,
    mostUnpleasantWeekly: mostUnpleasantWeekly ?? this.mostUnpleasantWeekly,
  );
  WeeklyReview copyWithCompanion(WeeklyReviewsCompanion data) {
    return WeeklyReview(
      weekMondayKey: data.weekMondayKey.present
          ? data.weekMondayKey.value
          : this.weekMondayKey,
      weeklyGoalsJson: data.weeklyGoalsJson.present
          ? data.weeklyGoalsJson.value
          : this.weeklyGoalsJson,
      highlightsJson: data.highlightsJson.present
          ? data.highlightsJson.value
          : this.highlightsJson,
      mostPleasantWeekly: data.mostPleasantWeekly.present
          ? data.mostPleasantWeekly.value
          : this.mostPleasantWeekly,
      mostUnpleasantWeekly: data.mostUnpleasantWeekly.present
          ? data.mostUnpleasantWeekly.value
          : this.mostUnpleasantWeekly,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyReview(')
          ..write('weekMondayKey: $weekMondayKey, ')
          ..write('weeklyGoalsJson: $weeklyGoalsJson, ')
          ..write('highlightsJson: $highlightsJson, ')
          ..write('mostPleasantWeekly: $mostPleasantWeekly, ')
          ..write('mostUnpleasantWeekly: $mostUnpleasantWeekly')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    weekMondayKey,
    weeklyGoalsJson,
    highlightsJson,
    mostPleasantWeekly,
    mostUnpleasantWeekly,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeeklyReview &&
          other.weekMondayKey == this.weekMondayKey &&
          other.weeklyGoalsJson == this.weeklyGoalsJson &&
          other.highlightsJson == this.highlightsJson &&
          other.mostPleasantWeekly == this.mostPleasantWeekly &&
          other.mostUnpleasantWeekly == this.mostUnpleasantWeekly);
}

class WeeklyReviewsCompanion extends UpdateCompanion<WeeklyReview> {
  final Value<int> weekMondayKey;
  final Value<String> weeklyGoalsJson;
  final Value<String> highlightsJson;
  final Value<String> mostPleasantWeekly;
  final Value<String> mostUnpleasantWeekly;
  const WeeklyReviewsCompanion({
    this.weekMondayKey = const Value.absent(),
    this.weeklyGoalsJson = const Value.absent(),
    this.highlightsJson = const Value.absent(),
    this.mostPleasantWeekly = const Value.absent(),
    this.mostUnpleasantWeekly = const Value.absent(),
  });
  WeeklyReviewsCompanion.insert({
    this.weekMondayKey = const Value.absent(),
    this.weeklyGoalsJson = const Value.absent(),
    this.highlightsJson = const Value.absent(),
    this.mostPleasantWeekly = const Value.absent(),
    this.mostUnpleasantWeekly = const Value.absent(),
  });
  static Insertable<WeeklyReview> custom({
    Expression<int>? weekMondayKey,
    Expression<String>? weeklyGoalsJson,
    Expression<String>? highlightsJson,
    Expression<String>? mostPleasantWeekly,
    Expression<String>? mostUnpleasantWeekly,
  }) {
    return RawValuesInsertable({
      if (weekMondayKey != null) 'week_monday_key': weekMondayKey,
      if (weeklyGoalsJson != null) 'weekly_goals_json': weeklyGoalsJson,
      if (highlightsJson != null) 'highlights_json': highlightsJson,
      if (mostPleasantWeekly != null)
        'most_pleasant_weekly': mostPleasantWeekly,
      if (mostUnpleasantWeekly != null)
        'most_unpleasant_weekly': mostUnpleasantWeekly,
    });
  }

  WeeklyReviewsCompanion copyWith({
    Value<int>? weekMondayKey,
    Value<String>? weeklyGoalsJson,
    Value<String>? highlightsJson,
    Value<String>? mostPleasantWeekly,
    Value<String>? mostUnpleasantWeekly,
  }) {
    return WeeklyReviewsCompanion(
      weekMondayKey: weekMondayKey ?? this.weekMondayKey,
      weeklyGoalsJson: weeklyGoalsJson ?? this.weeklyGoalsJson,
      highlightsJson: highlightsJson ?? this.highlightsJson,
      mostPleasantWeekly: mostPleasantWeekly ?? this.mostPleasantWeekly,
      mostUnpleasantWeekly: mostUnpleasantWeekly ?? this.mostUnpleasantWeekly,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekMondayKey.present) {
      map['week_monday_key'] = Variable<int>(weekMondayKey.value);
    }
    if (weeklyGoalsJson.present) {
      map['weekly_goals_json'] = Variable<String>(weeklyGoalsJson.value);
    }
    if (highlightsJson.present) {
      map['highlights_json'] = Variable<String>(highlightsJson.value);
    }
    if (mostPleasantWeekly.present) {
      map['most_pleasant_weekly'] = Variable<String>(mostPleasantWeekly.value);
    }
    if (mostUnpleasantWeekly.present) {
      map['most_unpleasant_weekly'] = Variable<String>(
        mostUnpleasantWeekly.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyReviewsCompanion(')
          ..write('weekMondayKey: $weekMondayKey, ')
          ..write('weeklyGoalsJson: $weeklyGoalsJson, ')
          ..write('highlightsJson: $highlightsJson, ')
          ..write('mostPleasantWeekly: $mostPleasantWeekly, ')
          ..write('mostUnpleasantWeekly: $mostUnpleasantWeekly')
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
  static const VerificationMeta _dailyGoalStatusMeta = const VerificationMeta(
    'dailyGoalStatus',
  );
  @override
  late final GeneratedColumn<String> dailyGoalStatus = GeneratedColumn<String>(
    'daily_goal_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selfCompassionMeta = const VerificationMeta(
    'selfCompassion',
  );
  @override
  late final GeneratedColumn<int> selfCompassion = GeneratedColumn<int>(
    'self_compassion',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _suicidalIdeationMeta = const VerificationMeta(
    'suicidalIdeation',
  );
  @override
  late final GeneratedColumn<int> suicidalIdeation = GeneratedColumn<int>(
    'suicidal_ideation',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dissociationMeta = const VerificationMeta(
    'dissociation',
  );
  @override
  late final GeneratedColumn<int> dissociation = GeneratedColumn<int>(
    'dissociation',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepQualityMeta = const VerificationMeta(
    'sleepQuality',
  );
  @override
  late final GeneratedColumn<int> sleepQuality = GeneratedColumn<int>(
    'sleep_quality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _therapyTrustMeta = const VerificationMeta(
    'therapyTrust',
  );
  @override
  late final GeneratedColumn<int> therapyTrust = GeneratedColumn<int>(
    'therapy_trust',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exerciseLevelMeta = const VerificationMeta(
    'exerciseLevel',
  );
  @override
  late final GeneratedColumn<int> exerciseLevel = GeneratedColumn<int>(
    'exercise_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _therapyTasksStatusMeta =
      const VerificationMeta('therapyTasksStatus');
  @override
  late final GeneratedColumn<String> therapyTasksStatus =
      GeneratedColumn<String>(
        'therapy_tasks_status',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fluidIntakeMlMeta = const VerificationMeta(
    'fluidIntakeMl',
  );
  @override
  late final GeneratedColumn<int> fluidIntakeMl = GeneratedColumn<int>(
    'fluid_intake_ml',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _menstruationMeta = const VerificationMeta(
    'menstruation',
  );
  @override
  late final GeneratedColumn<bool> menstruation = GeneratedColumn<bool>(
    'menstruation',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("menstruation" IN (0, 1))',
    ),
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
    dailyGoalStatus,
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
    therapyTasksStatus,
    fluidIntakeMl,
    menstruation,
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
    if (data.containsKey('daily_goal_status')) {
      context.handle(
        _dailyGoalStatusMeta,
        dailyGoalStatus.isAcceptableOrUnknown(
          data['daily_goal_status']!,
          _dailyGoalStatusMeta,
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
    if (data.containsKey('therapy_tasks_status')) {
      context.handle(
        _therapyTasksStatusMeta,
        therapyTasksStatus.isAcceptableOrUnknown(
          data['therapy_tasks_status']!,
          _therapyTasksStatusMeta,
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
      dailyGoalStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_goal_status'],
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
      ),
      selfCompassion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}self_compassion'],
      ),
      suicidalIdeation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}suicidal_ideation'],
      ),
      dissociation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dissociation'],
      ),
      sleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_quality'],
      ),
      newWaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}new_ways_json'],
      )!,
      skillsApplied: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skills_applied'],
      ),
      therapyTrust: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}therapy_trust'],
      ),
      problemBehaviorsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}problem_behaviors_json'],
      )!,
      pleasantActivities: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pleasant_activities'],
      ),
      exerciseLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_level'],
      ),
      therapyTasksStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}therapy_tasks_status'],
      ),
      fluidIntakeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fluid_intake_ml'],
      ),
      menstruation: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}menstruation'],
      ),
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
  final String? dailyGoalStatus;
  final String pleasantEvents;
  final String difficultEvents;
  final String selfEfficacyMoment;
  final int? distress;
  final int? selfCompassion;
  final int? suicidalIdeation;
  final int? dissociation;
  final int? sleepQuality;
  final String newWaysJson;
  final int? skillsApplied;
  final int? therapyTrust;
  final String problemBehaviorsJson;
  final int? pleasantActivities;
  final int? exerciseLevel;
  final String? therapyTasksStatus;
  final int? fluidIntakeMl;
  final bool? menstruation;
  final String customValuesJson;
  const DailyLog({
    required this.dayKey,
    required this.dailyGoal,
    this.dailyGoalStatus,
    required this.pleasantEvents,
    required this.difficultEvents,
    required this.selfEfficacyMoment,
    this.distress,
    this.selfCompassion,
    this.suicidalIdeation,
    this.dissociation,
    this.sleepQuality,
    required this.newWaysJson,
    this.skillsApplied,
    this.therapyTrust,
    required this.problemBehaviorsJson,
    this.pleasantActivities,
    this.exerciseLevel,
    this.therapyTasksStatus,
    this.fluidIntakeMl,
    this.menstruation,
    required this.customValuesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day_key'] = Variable<int>(dayKey);
    map['daily_goal'] = Variable<String>(dailyGoal);
    if (!nullToAbsent || dailyGoalStatus != null) {
      map['daily_goal_status'] = Variable<String>(dailyGoalStatus);
    }
    map['pleasant_events'] = Variable<String>(pleasantEvents);
    map['difficult_events'] = Variable<String>(difficultEvents);
    map['self_efficacy_moment'] = Variable<String>(selfEfficacyMoment);
    if (!nullToAbsent || distress != null) {
      map['distress'] = Variable<int>(distress);
    }
    if (!nullToAbsent || selfCompassion != null) {
      map['self_compassion'] = Variable<int>(selfCompassion);
    }
    if (!nullToAbsent || suicidalIdeation != null) {
      map['suicidal_ideation'] = Variable<int>(suicidalIdeation);
    }
    if (!nullToAbsent || dissociation != null) {
      map['dissociation'] = Variable<int>(dissociation);
    }
    if (!nullToAbsent || sleepQuality != null) {
      map['sleep_quality'] = Variable<int>(sleepQuality);
    }
    map['new_ways_json'] = Variable<String>(newWaysJson);
    if (!nullToAbsent || skillsApplied != null) {
      map['skills_applied'] = Variable<int>(skillsApplied);
    }
    if (!nullToAbsent || therapyTrust != null) {
      map['therapy_trust'] = Variable<int>(therapyTrust);
    }
    map['problem_behaviors_json'] = Variable<String>(problemBehaviorsJson);
    if (!nullToAbsent || pleasantActivities != null) {
      map['pleasant_activities'] = Variable<int>(pleasantActivities);
    }
    if (!nullToAbsent || exerciseLevel != null) {
      map['exercise_level'] = Variable<int>(exerciseLevel);
    }
    if (!nullToAbsent || therapyTasksStatus != null) {
      map['therapy_tasks_status'] = Variable<String>(therapyTasksStatus);
    }
    if (!nullToAbsent || fluidIntakeMl != null) {
      map['fluid_intake_ml'] = Variable<int>(fluidIntakeMl);
    }
    if (!nullToAbsent || menstruation != null) {
      map['menstruation'] = Variable<bool>(menstruation);
    }
    map['custom_values_json'] = Variable<String>(customValuesJson);
    return map;
  }

  DailyLogsCompanion toCompanion(bool nullToAbsent) {
    return DailyLogsCompanion(
      dayKey: Value(dayKey),
      dailyGoal: Value(dailyGoal),
      dailyGoalStatus: dailyGoalStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyGoalStatus),
      pleasantEvents: Value(pleasantEvents),
      difficultEvents: Value(difficultEvents),
      selfEfficacyMoment: Value(selfEfficacyMoment),
      distress: distress == null && nullToAbsent
          ? const Value.absent()
          : Value(distress),
      selfCompassion: selfCompassion == null && nullToAbsent
          ? const Value.absent()
          : Value(selfCompassion),
      suicidalIdeation: suicidalIdeation == null && nullToAbsent
          ? const Value.absent()
          : Value(suicidalIdeation),
      dissociation: dissociation == null && nullToAbsent
          ? const Value.absent()
          : Value(dissociation),
      sleepQuality: sleepQuality == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepQuality),
      newWaysJson: Value(newWaysJson),
      skillsApplied: skillsApplied == null && nullToAbsent
          ? const Value.absent()
          : Value(skillsApplied),
      therapyTrust: therapyTrust == null && nullToAbsent
          ? const Value.absent()
          : Value(therapyTrust),
      problemBehaviorsJson: Value(problemBehaviorsJson),
      pleasantActivities: pleasantActivities == null && nullToAbsent
          ? const Value.absent()
          : Value(pleasantActivities),
      exerciseLevel: exerciseLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseLevel),
      therapyTasksStatus: therapyTasksStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(therapyTasksStatus),
      fluidIntakeMl: fluidIntakeMl == null && nullToAbsent
          ? const Value.absent()
          : Value(fluidIntakeMl),
      menstruation: menstruation == null && nullToAbsent
          ? const Value.absent()
          : Value(menstruation),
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
      dailyGoalStatus: serializer.fromJson<String?>(json['dailyGoalStatus']),
      pleasantEvents: serializer.fromJson<String>(json['pleasantEvents']),
      difficultEvents: serializer.fromJson<String>(json['difficultEvents']),
      selfEfficacyMoment: serializer.fromJson<String>(
        json['selfEfficacyMoment'],
      ),
      distress: serializer.fromJson<int?>(json['distress']),
      selfCompassion: serializer.fromJson<int?>(json['selfCompassion']),
      suicidalIdeation: serializer.fromJson<int?>(json['suicidalIdeation']),
      dissociation: serializer.fromJson<int?>(json['dissociation']),
      sleepQuality: serializer.fromJson<int?>(json['sleepQuality']),
      newWaysJson: serializer.fromJson<String>(json['newWaysJson']),
      skillsApplied: serializer.fromJson<int?>(json['skillsApplied']),
      therapyTrust: serializer.fromJson<int?>(json['therapyTrust']),
      problemBehaviorsJson: serializer.fromJson<String>(
        json['problemBehaviorsJson'],
      ),
      pleasantActivities: serializer.fromJson<int?>(json['pleasantActivities']),
      exerciseLevel: serializer.fromJson<int?>(json['exerciseLevel']),
      therapyTasksStatus: serializer.fromJson<String?>(
        json['therapyTasksStatus'],
      ),
      fluidIntakeMl: serializer.fromJson<int?>(json['fluidIntakeMl']),
      menstruation: serializer.fromJson<bool?>(json['menstruation']),
      customValuesJson: serializer.fromJson<String>(json['customValuesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dayKey': serializer.toJson<int>(dayKey),
      'dailyGoal': serializer.toJson<String>(dailyGoal),
      'dailyGoalStatus': serializer.toJson<String?>(dailyGoalStatus),
      'pleasantEvents': serializer.toJson<String>(pleasantEvents),
      'difficultEvents': serializer.toJson<String>(difficultEvents),
      'selfEfficacyMoment': serializer.toJson<String>(selfEfficacyMoment),
      'distress': serializer.toJson<int?>(distress),
      'selfCompassion': serializer.toJson<int?>(selfCompassion),
      'suicidalIdeation': serializer.toJson<int?>(suicidalIdeation),
      'dissociation': serializer.toJson<int?>(dissociation),
      'sleepQuality': serializer.toJson<int?>(sleepQuality),
      'newWaysJson': serializer.toJson<String>(newWaysJson),
      'skillsApplied': serializer.toJson<int?>(skillsApplied),
      'therapyTrust': serializer.toJson<int?>(therapyTrust),
      'problemBehaviorsJson': serializer.toJson<String>(problemBehaviorsJson),
      'pleasantActivities': serializer.toJson<int?>(pleasantActivities),
      'exerciseLevel': serializer.toJson<int?>(exerciseLevel),
      'therapyTasksStatus': serializer.toJson<String?>(therapyTasksStatus),
      'fluidIntakeMl': serializer.toJson<int?>(fluidIntakeMl),
      'menstruation': serializer.toJson<bool?>(menstruation),
      'customValuesJson': serializer.toJson<String>(customValuesJson),
    };
  }

  DailyLog copyWith({
    int? dayKey,
    String? dailyGoal,
    Value<String?> dailyGoalStatus = const Value.absent(),
    String? pleasantEvents,
    String? difficultEvents,
    String? selfEfficacyMoment,
    Value<int?> distress = const Value.absent(),
    Value<int?> selfCompassion = const Value.absent(),
    Value<int?> suicidalIdeation = const Value.absent(),
    Value<int?> dissociation = const Value.absent(),
    Value<int?> sleepQuality = const Value.absent(),
    String? newWaysJson,
    Value<int?> skillsApplied = const Value.absent(),
    Value<int?> therapyTrust = const Value.absent(),
    String? problemBehaviorsJson,
    Value<int?> pleasantActivities = const Value.absent(),
    Value<int?> exerciseLevel = const Value.absent(),
    Value<String?> therapyTasksStatus = const Value.absent(),
    Value<int?> fluidIntakeMl = const Value.absent(),
    Value<bool?> menstruation = const Value.absent(),
    String? customValuesJson,
  }) => DailyLog(
    dayKey: dayKey ?? this.dayKey,
    dailyGoal: dailyGoal ?? this.dailyGoal,
    dailyGoalStatus: dailyGoalStatus.present
        ? dailyGoalStatus.value
        : this.dailyGoalStatus,
    pleasantEvents: pleasantEvents ?? this.pleasantEvents,
    difficultEvents: difficultEvents ?? this.difficultEvents,
    selfEfficacyMoment: selfEfficacyMoment ?? this.selfEfficacyMoment,
    distress: distress.present ? distress.value : this.distress,
    selfCompassion: selfCompassion.present
        ? selfCompassion.value
        : this.selfCompassion,
    suicidalIdeation: suicidalIdeation.present
        ? suicidalIdeation.value
        : this.suicidalIdeation,
    dissociation: dissociation.present ? dissociation.value : this.dissociation,
    sleepQuality: sleepQuality.present ? sleepQuality.value : this.sleepQuality,
    newWaysJson: newWaysJson ?? this.newWaysJson,
    skillsApplied: skillsApplied.present
        ? skillsApplied.value
        : this.skillsApplied,
    therapyTrust: therapyTrust.present ? therapyTrust.value : this.therapyTrust,
    problemBehaviorsJson: problemBehaviorsJson ?? this.problemBehaviorsJson,
    pleasantActivities: pleasantActivities.present
        ? pleasantActivities.value
        : this.pleasantActivities,
    exerciseLevel: exerciseLevel.present
        ? exerciseLevel.value
        : this.exerciseLevel,
    therapyTasksStatus: therapyTasksStatus.present
        ? therapyTasksStatus.value
        : this.therapyTasksStatus,
    fluidIntakeMl: fluidIntakeMl.present
        ? fluidIntakeMl.value
        : this.fluidIntakeMl,
    menstruation: menstruation.present ? menstruation.value : this.menstruation,
    customValuesJson: customValuesJson ?? this.customValuesJson,
  );
  DailyLog copyWithCompanion(DailyLogsCompanion data) {
    return DailyLog(
      dayKey: data.dayKey.present ? data.dayKey.value : this.dayKey,
      dailyGoal: data.dailyGoal.present ? data.dailyGoal.value : this.dailyGoal,
      dailyGoalStatus: data.dailyGoalStatus.present
          ? data.dailyGoalStatus.value
          : this.dailyGoalStatus,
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
      therapyTasksStatus: data.therapyTasksStatus.present
          ? data.therapyTasksStatus.value
          : this.therapyTasksStatus,
      fluidIntakeMl: data.fluidIntakeMl.present
          ? data.fluidIntakeMl.value
          : this.fluidIntakeMl,
      menstruation: data.menstruation.present
          ? data.menstruation.value
          : this.menstruation,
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
          ..write('dailyGoalStatus: $dailyGoalStatus, ')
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
          ..write('therapyTasksStatus: $therapyTasksStatus, ')
          ..write('fluidIntakeMl: $fluidIntakeMl, ')
          ..write('menstruation: $menstruation, ')
          ..write('customValuesJson: $customValuesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    dayKey,
    dailyGoal,
    dailyGoalStatus,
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
    therapyTasksStatus,
    fluidIntakeMl,
    menstruation,
    customValuesJson,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLog &&
          other.dayKey == this.dayKey &&
          other.dailyGoal == this.dailyGoal &&
          other.dailyGoalStatus == this.dailyGoalStatus &&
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
          other.therapyTasksStatus == this.therapyTasksStatus &&
          other.fluidIntakeMl == this.fluidIntakeMl &&
          other.menstruation == this.menstruation &&
          other.customValuesJson == this.customValuesJson);
}

class DailyLogsCompanion extends UpdateCompanion<DailyLog> {
  final Value<int> dayKey;
  final Value<String> dailyGoal;
  final Value<String?> dailyGoalStatus;
  final Value<String> pleasantEvents;
  final Value<String> difficultEvents;
  final Value<String> selfEfficacyMoment;
  final Value<int?> distress;
  final Value<int?> selfCompassion;
  final Value<int?> suicidalIdeation;
  final Value<int?> dissociation;
  final Value<int?> sleepQuality;
  final Value<String> newWaysJson;
  final Value<int?> skillsApplied;
  final Value<int?> therapyTrust;
  final Value<String> problemBehaviorsJson;
  final Value<int?> pleasantActivities;
  final Value<int?> exerciseLevel;
  final Value<String?> therapyTasksStatus;
  final Value<int?> fluidIntakeMl;
  final Value<bool?> menstruation;
  final Value<String> customValuesJson;
  const DailyLogsCompanion({
    this.dayKey = const Value.absent(),
    this.dailyGoal = const Value.absent(),
    this.dailyGoalStatus = const Value.absent(),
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
    this.therapyTasksStatus = const Value.absent(),
    this.fluidIntakeMl = const Value.absent(),
    this.menstruation = const Value.absent(),
    this.customValuesJson = const Value.absent(),
  });
  DailyLogsCompanion.insert({
    this.dayKey = const Value.absent(),
    this.dailyGoal = const Value.absent(),
    this.dailyGoalStatus = const Value.absent(),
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
    this.therapyTasksStatus = const Value.absent(),
    this.fluidIntakeMl = const Value.absent(),
    this.menstruation = const Value.absent(),
    this.customValuesJson = const Value.absent(),
  });
  static Insertable<DailyLog> custom({
    Expression<int>? dayKey,
    Expression<String>? dailyGoal,
    Expression<String>? dailyGoalStatus,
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
    Expression<String>? therapyTasksStatus,
    Expression<int>? fluidIntakeMl,
    Expression<bool>? menstruation,
    Expression<String>? customValuesJson,
  }) {
    return RawValuesInsertable({
      if (dayKey != null) 'day_key': dayKey,
      if (dailyGoal != null) 'daily_goal': dailyGoal,
      if (dailyGoalStatus != null) 'daily_goal_status': dailyGoalStatus,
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
      if (therapyTasksStatus != null)
        'therapy_tasks_status': therapyTasksStatus,
      if (fluidIntakeMl != null) 'fluid_intake_ml': fluidIntakeMl,
      if (menstruation != null) 'menstruation': menstruation,
      if (customValuesJson != null) 'custom_values_json': customValuesJson,
    });
  }

  DailyLogsCompanion copyWith({
    Value<int>? dayKey,
    Value<String>? dailyGoal,
    Value<String?>? dailyGoalStatus,
    Value<String>? pleasantEvents,
    Value<String>? difficultEvents,
    Value<String>? selfEfficacyMoment,
    Value<int?>? distress,
    Value<int?>? selfCompassion,
    Value<int?>? suicidalIdeation,
    Value<int?>? dissociation,
    Value<int?>? sleepQuality,
    Value<String>? newWaysJson,
    Value<int?>? skillsApplied,
    Value<int?>? therapyTrust,
    Value<String>? problemBehaviorsJson,
    Value<int?>? pleasantActivities,
    Value<int?>? exerciseLevel,
    Value<String?>? therapyTasksStatus,
    Value<int?>? fluidIntakeMl,
    Value<bool?>? menstruation,
    Value<String>? customValuesJson,
  }) {
    return DailyLogsCompanion(
      dayKey: dayKey ?? this.dayKey,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      dailyGoalStatus: dailyGoalStatus ?? this.dailyGoalStatus,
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
      therapyTasksStatus: therapyTasksStatus ?? this.therapyTasksStatus,
      fluidIntakeMl: fluidIntakeMl ?? this.fluidIntakeMl,
      menstruation: menstruation ?? this.menstruation,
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
    if (dailyGoalStatus.present) {
      map['daily_goal_status'] = Variable<String>(dailyGoalStatus.value);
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
    if (therapyTasksStatus.present) {
      map['therapy_tasks_status'] = Variable<String>(therapyTasksStatus.value);
    }
    if (fluidIntakeMl.present) {
      map['fluid_intake_ml'] = Variable<int>(fluidIntakeMl.value);
    }
    if (menstruation.present) {
      map['menstruation'] = Variable<bool>(menstruation.value);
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
          ..write('dailyGoalStatus: $dailyGoalStatus, ')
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
          ..write('therapyTasksStatus: $therapyTasksStatus, ')
          ..write('fluidIntakeMl: $fluidIntakeMl, ')
          ..write('menstruation: $menstruation, ')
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
  static const VerificationMeta _occurredAtMillisMeta = const VerificationMeta(
    'occurredAtMillis',
  );
  @override
  late final GeneratedColumn<int> occurredAtMillis = GeneratedColumn<int>(
    'occurred_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  List<GeneratedColumn> get $columns => [
    occurredAtMillis,
    tension,
    loggedAtMillis,
  ];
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
    if (data.containsKey('occurred_at_millis')) {
      context.handle(
        _occurredAtMillisMeta,
        occurredAtMillis.isAcceptableOrUnknown(
          data['occurred_at_millis']!,
          _occurredAtMillisMeta,
        ),
      );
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
  Set<GeneratedColumn> get $primaryKey => {occurredAtMillis};
  @override
  TensionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TensionLog(
      occurredAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}occurred_at_millis'],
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
  final int occurredAtMillis;
  final int tension;
  final int loggedAtMillis;
  const TensionLog({
    required this.occurredAtMillis,
    required this.tension,
    required this.loggedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['occurred_at_millis'] = Variable<int>(occurredAtMillis);
    map['tension'] = Variable<int>(tension);
    map['logged_at_millis'] = Variable<int>(loggedAtMillis);
    return map;
  }

  TensionLogsCompanion toCompanion(bool nullToAbsent) {
    return TensionLogsCompanion(
      occurredAtMillis: Value(occurredAtMillis),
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
      occurredAtMillis: serializer.fromJson<int>(json['occurredAtMillis']),
      tension: serializer.fromJson<int>(json['tension']),
      loggedAtMillis: serializer.fromJson<int>(json['loggedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'occurredAtMillis': serializer.toJson<int>(occurredAtMillis),
      'tension': serializer.toJson<int>(tension),
      'loggedAtMillis': serializer.toJson<int>(loggedAtMillis),
    };
  }

  TensionLog copyWith({
    int? occurredAtMillis,
    int? tension,
    int? loggedAtMillis,
  }) => TensionLog(
    occurredAtMillis: occurredAtMillis ?? this.occurredAtMillis,
    tension: tension ?? this.tension,
    loggedAtMillis: loggedAtMillis ?? this.loggedAtMillis,
  );
  TensionLog copyWithCompanion(TensionLogsCompanion data) {
    return TensionLog(
      occurredAtMillis: data.occurredAtMillis.present
          ? data.occurredAtMillis.value
          : this.occurredAtMillis,
      tension: data.tension.present ? data.tension.value : this.tension,
      loggedAtMillis: data.loggedAtMillis.present
          ? data.loggedAtMillis.value
          : this.loggedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TensionLog(')
          ..write('occurredAtMillis: $occurredAtMillis, ')
          ..write('tension: $tension, ')
          ..write('loggedAtMillis: $loggedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(occurredAtMillis, tension, loggedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TensionLog &&
          other.occurredAtMillis == this.occurredAtMillis &&
          other.tension == this.tension &&
          other.loggedAtMillis == this.loggedAtMillis);
}

class TensionLogsCompanion extends UpdateCompanion<TensionLog> {
  final Value<int> occurredAtMillis;
  final Value<int> tension;
  final Value<int> loggedAtMillis;
  const TensionLogsCompanion({
    this.occurredAtMillis = const Value.absent(),
    this.tension = const Value.absent(),
    this.loggedAtMillis = const Value.absent(),
  });
  TensionLogsCompanion.insert({
    this.occurredAtMillis = const Value.absent(),
    required int tension,
    required int loggedAtMillis,
  }) : tension = Value(tension),
       loggedAtMillis = Value(loggedAtMillis);
  static Insertable<TensionLog> custom({
    Expression<int>? occurredAtMillis,
    Expression<int>? tension,
    Expression<int>? loggedAtMillis,
  }) {
    return RawValuesInsertable({
      if (occurredAtMillis != null) 'occurred_at_millis': occurredAtMillis,
      if (tension != null) 'tension': tension,
      if (loggedAtMillis != null) 'logged_at_millis': loggedAtMillis,
    });
  }

  TensionLogsCompanion copyWith({
    Value<int>? occurredAtMillis,
    Value<int>? tension,
    Value<int>? loggedAtMillis,
  }) {
    return TensionLogsCompanion(
      occurredAtMillis: occurredAtMillis ?? this.occurredAtMillis,
      tension: tension ?? this.tension,
      loggedAtMillis: loggedAtMillis ?? this.loggedAtMillis,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (occurredAtMillis.present) {
      map['occurred_at_millis'] = Variable<int>(occurredAtMillis.value);
    }
    if (tension.present) {
      map['tension'] = Variable<int>(tension.value);
    }
    if (loggedAtMillis.present) {
      map['logged_at_millis'] = Variable<int>(loggedAtMillis.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TensionLogsCompanion(')
          ..write('occurredAtMillis: $occurredAtMillis, ')
          ..write('tension: $tension, ')
          ..write('loggedAtMillis: $loggedAtMillis')
          ..write(')'))
        .toString();
  }
}

class $DissociationEntriesTable extends DissociationEntries
    with TableInfo<$DissociationEntriesTable, DissociationEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DissociationEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _occurredAtMillisMeta = const VerificationMeta(
    'occurredAtMillis',
  );
  @override
  late final GeneratedColumn<int> occurredAtMillis = GeneratedColumn<int>(
    'occurred_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _linkedHighTensionMeta = const VerificationMeta(
    'linkedHighTension',
  );
  @override
  late final GeneratedColumn<bool> linkedHighTension = GeneratedColumn<bool>(
    'linked_high_tension',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("linked_high_tension" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _symptomsMeta = const VerificationMeta(
    'symptoms',
  );
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
    'symptoms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _triggersMeta = const VerificationMeta(
    'triggers',
  );
  @override
  late final GeneratedColumn<String> triggers = GeneratedColumn<String>(
    'triggers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vulnerabilityMeta = const VerificationMeta(
    'vulnerability',
  );
  @override
  late final GeneratedColumn<String> vulnerability = GeneratedColumn<String>(
    'vulnerability',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _earlyWarningsMeta = const VerificationMeta(
    'earlyWarnings',
  );
  @override
  late final GeneratedColumn<String> earlyWarnings = GeneratedColumn<String>(
    'early_warnings',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _skillsTriedMeta = const VerificationMeta(
    'skillsTried',
  );
  @override
  late final GeneratedColumn<String> skillsTried = GeneratedColumn<String>(
    'skills_tried',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _skillsHelpfulMeta = const VerificationMeta(
    'skillsHelpful',
  );
  @override
  late final GeneratedColumn<String> skillsHelpful = GeneratedColumn<String>(
    'skills_helpful',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    occurredAtMillis,
    active,
    linkedHighTension,
    symptoms,
    intensity,
    triggers,
    vulnerability,
    earlyWarnings,
    skillsTried,
    skillsHelpful,
    consequences,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dissociation_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DissociationEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('occurred_at_millis')) {
      context.handle(
        _occurredAtMillisMeta,
        occurredAtMillis.isAcceptableOrUnknown(
          data['occurred_at_millis']!,
          _occurredAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('linked_high_tension')) {
      context.handle(
        _linkedHighTensionMeta,
        linkedHighTension.isAcceptableOrUnknown(
          data['linked_high_tension']!,
          _linkedHighTensionMeta,
        ),
      );
    }
    if (data.containsKey('symptoms')) {
      context.handle(
        _symptomsMeta,
        symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta),
      );
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    }
    if (data.containsKey('triggers')) {
      context.handle(
        _triggersMeta,
        triggers.isAcceptableOrUnknown(data['triggers']!, _triggersMeta),
      );
    }
    if (data.containsKey('vulnerability')) {
      context.handle(
        _vulnerabilityMeta,
        vulnerability.isAcceptableOrUnknown(
          data['vulnerability']!,
          _vulnerabilityMeta,
        ),
      );
    }
    if (data.containsKey('early_warnings')) {
      context.handle(
        _earlyWarningsMeta,
        earlyWarnings.isAcceptableOrUnknown(
          data['early_warnings']!,
          _earlyWarningsMeta,
        ),
      );
    }
    if (data.containsKey('skills_tried')) {
      context.handle(
        _skillsTriedMeta,
        skillsTried.isAcceptableOrUnknown(
          data['skills_tried']!,
          _skillsTriedMeta,
        ),
      );
    }
    if (data.containsKey('skills_helpful')) {
      context.handle(
        _skillsHelpfulMeta,
        skillsHelpful.isAcceptableOrUnknown(
          data['skills_helpful']!,
          _skillsHelpfulMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {occurredAtMillis};
  @override
  DissociationEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DissociationEntryRow(
      occurredAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}occurred_at_millis'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      linkedHighTension: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}linked_high_tension'],
      )!,
      symptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      ),
      triggers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}triggers'],
      )!,
      vulnerability: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vulnerability'],
      )!,
      earlyWarnings: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}early_warnings'],
      )!,
      skillsTried: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skills_tried'],
      )!,
      skillsHelpful: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skills_helpful'],
      ),
      consequences: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consequences'],
      )!,
    );
  }

  @override
  $DissociationEntriesTable createAlias(String alias) {
    return $DissociationEntriesTable(attachedDatabase, alias);
  }
}

class DissociationEntryRow extends DataClass
    implements Insertable<DissociationEntryRow> {
  final int occurredAtMillis;
  final bool active;
  final bool linkedHighTension;
  final String symptoms;
  final int? intensity;
  final String triggers;
  final String vulnerability;
  final String earlyWarnings;
  final String skillsTried;
  final String? skillsHelpful;
  final String consequences;
  const DissociationEntryRow({
    required this.occurredAtMillis,
    required this.active,
    required this.linkedHighTension,
    required this.symptoms,
    this.intensity,
    required this.triggers,
    required this.vulnerability,
    required this.earlyWarnings,
    required this.skillsTried,
    this.skillsHelpful,
    required this.consequences,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['occurred_at_millis'] = Variable<int>(occurredAtMillis);
    map['active'] = Variable<bool>(active);
    map['linked_high_tension'] = Variable<bool>(linkedHighTension);
    map['symptoms'] = Variable<String>(symptoms);
    if (!nullToAbsent || intensity != null) {
      map['intensity'] = Variable<int>(intensity);
    }
    map['triggers'] = Variable<String>(triggers);
    map['vulnerability'] = Variable<String>(vulnerability);
    map['early_warnings'] = Variable<String>(earlyWarnings);
    map['skills_tried'] = Variable<String>(skillsTried);
    if (!nullToAbsent || skillsHelpful != null) {
      map['skills_helpful'] = Variable<String>(skillsHelpful);
    }
    map['consequences'] = Variable<String>(consequences);
    return map;
  }

  DissociationEntriesCompanion toCompanion(bool nullToAbsent) {
    return DissociationEntriesCompanion(
      occurredAtMillis: Value(occurredAtMillis),
      active: Value(active),
      linkedHighTension: Value(linkedHighTension),
      symptoms: Value(symptoms),
      intensity: intensity == null && nullToAbsent
          ? const Value.absent()
          : Value(intensity),
      triggers: Value(triggers),
      vulnerability: Value(vulnerability),
      earlyWarnings: Value(earlyWarnings),
      skillsTried: Value(skillsTried),
      skillsHelpful: skillsHelpful == null && nullToAbsent
          ? const Value.absent()
          : Value(skillsHelpful),
      consequences: Value(consequences),
    );
  }

  factory DissociationEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DissociationEntryRow(
      occurredAtMillis: serializer.fromJson<int>(json['occurredAtMillis']),
      active: serializer.fromJson<bool>(json['active']),
      linkedHighTension: serializer.fromJson<bool>(json['linkedHighTension']),
      symptoms: serializer.fromJson<String>(json['symptoms']),
      intensity: serializer.fromJson<int?>(json['intensity']),
      triggers: serializer.fromJson<String>(json['triggers']),
      vulnerability: serializer.fromJson<String>(json['vulnerability']),
      earlyWarnings: serializer.fromJson<String>(json['earlyWarnings']),
      skillsTried: serializer.fromJson<String>(json['skillsTried']),
      skillsHelpful: serializer.fromJson<String?>(json['skillsHelpful']),
      consequences: serializer.fromJson<String>(json['consequences']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'occurredAtMillis': serializer.toJson<int>(occurredAtMillis),
      'active': serializer.toJson<bool>(active),
      'linkedHighTension': serializer.toJson<bool>(linkedHighTension),
      'symptoms': serializer.toJson<String>(symptoms),
      'intensity': serializer.toJson<int?>(intensity),
      'triggers': serializer.toJson<String>(triggers),
      'vulnerability': serializer.toJson<String>(vulnerability),
      'earlyWarnings': serializer.toJson<String>(earlyWarnings),
      'skillsTried': serializer.toJson<String>(skillsTried),
      'skillsHelpful': serializer.toJson<String?>(skillsHelpful),
      'consequences': serializer.toJson<String>(consequences),
    };
  }

  DissociationEntryRow copyWith({
    int? occurredAtMillis,
    bool? active,
    bool? linkedHighTension,
    String? symptoms,
    Value<int?> intensity = const Value.absent(),
    String? triggers,
    String? vulnerability,
    String? earlyWarnings,
    String? skillsTried,
    Value<String?> skillsHelpful = const Value.absent(),
    String? consequences,
  }) => DissociationEntryRow(
    occurredAtMillis: occurredAtMillis ?? this.occurredAtMillis,
    active: active ?? this.active,
    linkedHighTension: linkedHighTension ?? this.linkedHighTension,
    symptoms: symptoms ?? this.symptoms,
    intensity: intensity.present ? intensity.value : this.intensity,
    triggers: triggers ?? this.triggers,
    vulnerability: vulnerability ?? this.vulnerability,
    earlyWarnings: earlyWarnings ?? this.earlyWarnings,
    skillsTried: skillsTried ?? this.skillsTried,
    skillsHelpful: skillsHelpful.present
        ? skillsHelpful.value
        : this.skillsHelpful,
    consequences: consequences ?? this.consequences,
  );
  DissociationEntryRow copyWithCompanion(DissociationEntriesCompanion data) {
    return DissociationEntryRow(
      occurredAtMillis: data.occurredAtMillis.present
          ? data.occurredAtMillis.value
          : this.occurredAtMillis,
      active: data.active.present ? data.active.value : this.active,
      linkedHighTension: data.linkedHighTension.present
          ? data.linkedHighTension.value
          : this.linkedHighTension,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      triggers: data.triggers.present ? data.triggers.value : this.triggers,
      vulnerability: data.vulnerability.present
          ? data.vulnerability.value
          : this.vulnerability,
      earlyWarnings: data.earlyWarnings.present
          ? data.earlyWarnings.value
          : this.earlyWarnings,
      skillsTried: data.skillsTried.present
          ? data.skillsTried.value
          : this.skillsTried,
      skillsHelpful: data.skillsHelpful.present
          ? data.skillsHelpful.value
          : this.skillsHelpful,
      consequences: data.consequences.present
          ? data.consequences.value
          : this.consequences,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DissociationEntryRow(')
          ..write('occurredAtMillis: $occurredAtMillis, ')
          ..write('active: $active, ')
          ..write('linkedHighTension: $linkedHighTension, ')
          ..write('symptoms: $symptoms, ')
          ..write('intensity: $intensity, ')
          ..write('triggers: $triggers, ')
          ..write('vulnerability: $vulnerability, ')
          ..write('earlyWarnings: $earlyWarnings, ')
          ..write('skillsTried: $skillsTried, ')
          ..write('skillsHelpful: $skillsHelpful, ')
          ..write('consequences: $consequences')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    occurredAtMillis,
    active,
    linkedHighTension,
    symptoms,
    intensity,
    triggers,
    vulnerability,
    earlyWarnings,
    skillsTried,
    skillsHelpful,
    consequences,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DissociationEntryRow &&
          other.occurredAtMillis == this.occurredAtMillis &&
          other.active == this.active &&
          other.linkedHighTension == this.linkedHighTension &&
          other.symptoms == this.symptoms &&
          other.intensity == this.intensity &&
          other.triggers == this.triggers &&
          other.vulnerability == this.vulnerability &&
          other.earlyWarnings == this.earlyWarnings &&
          other.skillsTried == this.skillsTried &&
          other.skillsHelpful == this.skillsHelpful &&
          other.consequences == this.consequences);
}

class DissociationEntriesCompanion
    extends UpdateCompanion<DissociationEntryRow> {
  final Value<int> occurredAtMillis;
  final Value<bool> active;
  final Value<bool> linkedHighTension;
  final Value<String> symptoms;
  final Value<int?> intensity;
  final Value<String> triggers;
  final Value<String> vulnerability;
  final Value<String> earlyWarnings;
  final Value<String> skillsTried;
  final Value<String?> skillsHelpful;
  final Value<String> consequences;
  const DissociationEntriesCompanion({
    this.occurredAtMillis = const Value.absent(),
    this.active = const Value.absent(),
    this.linkedHighTension = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.intensity = const Value.absent(),
    this.triggers = const Value.absent(),
    this.vulnerability = const Value.absent(),
    this.earlyWarnings = const Value.absent(),
    this.skillsTried = const Value.absent(),
    this.skillsHelpful = const Value.absent(),
    this.consequences = const Value.absent(),
  });
  DissociationEntriesCompanion.insert({
    this.occurredAtMillis = const Value.absent(),
    this.active = const Value.absent(),
    this.linkedHighTension = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.intensity = const Value.absent(),
    this.triggers = const Value.absent(),
    this.vulnerability = const Value.absent(),
    this.earlyWarnings = const Value.absent(),
    this.skillsTried = const Value.absent(),
    this.skillsHelpful = const Value.absent(),
    this.consequences = const Value.absent(),
  });
  static Insertable<DissociationEntryRow> custom({
    Expression<int>? occurredAtMillis,
    Expression<bool>? active,
    Expression<bool>? linkedHighTension,
    Expression<String>? symptoms,
    Expression<int>? intensity,
    Expression<String>? triggers,
    Expression<String>? vulnerability,
    Expression<String>? earlyWarnings,
    Expression<String>? skillsTried,
    Expression<String>? skillsHelpful,
    Expression<String>? consequences,
  }) {
    return RawValuesInsertable({
      if (occurredAtMillis != null) 'occurred_at_millis': occurredAtMillis,
      if (active != null) 'active': active,
      if (linkedHighTension != null) 'linked_high_tension': linkedHighTension,
      if (symptoms != null) 'symptoms': symptoms,
      if (intensity != null) 'intensity': intensity,
      if (triggers != null) 'triggers': triggers,
      if (vulnerability != null) 'vulnerability': vulnerability,
      if (earlyWarnings != null) 'early_warnings': earlyWarnings,
      if (skillsTried != null) 'skills_tried': skillsTried,
      if (skillsHelpful != null) 'skills_helpful': skillsHelpful,
      if (consequences != null) 'consequences': consequences,
    });
  }

  DissociationEntriesCompanion copyWith({
    Value<int>? occurredAtMillis,
    Value<bool>? active,
    Value<bool>? linkedHighTension,
    Value<String>? symptoms,
    Value<int?>? intensity,
    Value<String>? triggers,
    Value<String>? vulnerability,
    Value<String>? earlyWarnings,
    Value<String>? skillsTried,
    Value<String?>? skillsHelpful,
    Value<String>? consequences,
  }) {
    return DissociationEntriesCompanion(
      occurredAtMillis: occurredAtMillis ?? this.occurredAtMillis,
      active: active ?? this.active,
      linkedHighTension: linkedHighTension ?? this.linkedHighTension,
      symptoms: symptoms ?? this.symptoms,
      intensity: intensity ?? this.intensity,
      triggers: triggers ?? this.triggers,
      vulnerability: vulnerability ?? this.vulnerability,
      earlyWarnings: earlyWarnings ?? this.earlyWarnings,
      skillsTried: skillsTried ?? this.skillsTried,
      skillsHelpful: skillsHelpful ?? this.skillsHelpful,
      consequences: consequences ?? this.consequences,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (occurredAtMillis.present) {
      map['occurred_at_millis'] = Variable<int>(occurredAtMillis.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (linkedHighTension.present) {
      map['linked_high_tension'] = Variable<bool>(linkedHighTension.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (triggers.present) {
      map['triggers'] = Variable<String>(triggers.value);
    }
    if (vulnerability.present) {
      map['vulnerability'] = Variable<String>(vulnerability.value);
    }
    if (earlyWarnings.present) {
      map['early_warnings'] = Variable<String>(earlyWarnings.value);
    }
    if (skillsTried.present) {
      map['skills_tried'] = Variable<String>(skillsTried.value);
    }
    if (skillsHelpful.present) {
      map['skills_helpful'] = Variable<String>(skillsHelpful.value);
    }
    if (consequences.present) {
      map['consequences'] = Variable<String>(consequences.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DissociationEntriesCompanion(')
          ..write('occurredAtMillis: $occurredAtMillis, ')
          ..write('active: $active, ')
          ..write('linkedHighTension: $linkedHighTension, ')
          ..write('symptoms: $symptoms, ')
          ..write('intensity: $intensity, ')
          ..write('triggers: $triggers, ')
          ..write('vulnerability: $vulnerability, ')
          ..write('earlyWarnings: $earlyWarnings, ')
          ..write('skillsTried: $skillsTried, ')
          ..write('skillsHelpful: $skillsHelpful, ')
          ..write('consequences: $consequences')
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
  late final $WeeklyReviewsTable weeklyReviews = $WeeklyReviewsTable(this);
  late final $DailyLogsTable dailyLogs = $DailyLogsTable(this);
  late final $TensionLogsTable tensionLogs = $TensionLogsTable(this);
  late final $DissociationEntriesTable dissociationEntries =
      $DissociationEntriesTable(this);
  late final SettingsDao settingsDao = SettingsDao(this as LogbookDatabase);
  late final DailyLogDao dailyLogDao = DailyLogDao(this as LogbookDatabase);
  late final TensionDao tensionDao = TensionDao(this as LogbookDatabase);
  late final SnapshotDao snapshotDao = SnapshotDao(this as LogbookDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    logbookSettings,
    crisisAnalyses,
    weeklyReviews,
    dailyLogs,
    tensionLogs,
    dissociationEntries,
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
      Value<bool> showDissociationDiary,
      Value<bool> showTensionDotNumbers,
      Value<bool> showDissociationDotNumbers,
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
      Value<bool> showDissociationDiary,
      Value<bool> showTensionDotNumbers,
      Value<bool> showDissociationDotNumbers,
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

  ColumnFilters<bool> get showDissociationDiary => $composableBuilder(
    column: $table.showDissociationDiary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showTensionDotNumbers => $composableBuilder(
    column: $table.showTensionDotNumbers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showDissociationDotNumbers => $composableBuilder(
    column: $table.showDissociationDotNumbers,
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

  ColumnOrderings<bool> get showDissociationDiary => $composableBuilder(
    column: $table.showDissociationDiary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showTensionDotNumbers => $composableBuilder(
    column: $table.showTensionDotNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showDissociationDotNumbers => $composableBuilder(
    column: $table.showDissociationDotNumbers,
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

  GeneratedColumn<bool> get showDissociationDiary => $composableBuilder(
    column: $table.showDissociationDiary,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showTensionDotNumbers => $composableBuilder(
    column: $table.showTensionDotNumbers,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showDissociationDotNumbers => $composableBuilder(
    column: $table.showDissociationDotNumbers,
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
                Value<bool> showDissociationDiary = const Value.absent(),
                Value<bool> showTensionDotNumbers = const Value.absent(),
                Value<bool> showDissociationDotNumbers = const Value.absent(),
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
                showDissociationDiary: showDissociationDiary,
                showTensionDotNumbers: showTensionDotNumbers,
                showDissociationDotNumbers: showDissociationDotNumbers,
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
                Value<bool> showDissociationDiary = const Value.absent(),
                Value<bool> showTensionDotNumbers = const Value.absent(),
                Value<bool> showDissociationDotNumbers = const Value.absent(),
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
                showDissociationDiary: showDissociationDiary,
                showTensionDotNumbers: showTensionDotNumbers,
                showDissociationDotNumbers: showDissociationDotNumbers,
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
      required int occurredAtMillis,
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
      Value<int> occurredAtMillis,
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

  ColumnFilters<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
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

  ColumnOrderings<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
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

  GeneratedColumn<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
    builder: (column) => column,
  );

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
                Value<int> occurredAtMillis = const Value.absent(),
                Value<int> tension = const Value.absent(),
                Value<String> situation = const Value.absent(),
                Value<String> thoughts = const Value.absent(),
                Value<String> feelings = const Value.absent(),
                Value<String> behavior = const Value.absent(),
                Value<String> consequences = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CrisisAnalysesCompanion(
                crisisKey: crisisKey,
                occurredAtMillis: occurredAtMillis,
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
                required int occurredAtMillis,
                required int tension,
                Value<String> situation = const Value.absent(),
                Value<String> thoughts = const Value.absent(),
                Value<String> feelings = const Value.absent(),
                Value<String> behavior = const Value.absent(),
                Value<String> consequences = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CrisisAnalysesCompanion.insert(
                crisisKey: crisisKey,
                occurredAtMillis: occurredAtMillis,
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
typedef $$WeeklyReviewsTableCreateCompanionBuilder =
    WeeklyReviewsCompanion Function({
      Value<int> weekMondayKey,
      Value<String> weeklyGoalsJson,
      Value<String> highlightsJson,
      Value<String> mostPleasantWeekly,
      Value<String> mostUnpleasantWeekly,
    });
typedef $$WeeklyReviewsTableUpdateCompanionBuilder =
    WeeklyReviewsCompanion Function({
      Value<int> weekMondayKey,
      Value<String> weeklyGoalsJson,
      Value<String> highlightsJson,
      Value<String> mostPleasantWeekly,
      Value<String> mostUnpleasantWeekly,
    });

class $$WeeklyReviewsTableFilterComposer
    extends Composer<_$LogbookDatabase, $WeeklyReviewsTable> {
  $$WeeklyReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekMondayKey => $composableBuilder(
    column: $table.weekMondayKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weeklyGoalsJson => $composableBuilder(
    column: $table.weeklyGoalsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get highlightsJson => $composableBuilder(
    column: $table.highlightsJson,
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
}

class $$WeeklyReviewsTableOrderingComposer
    extends Composer<_$LogbookDatabase, $WeeklyReviewsTable> {
  $$WeeklyReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekMondayKey => $composableBuilder(
    column: $table.weekMondayKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weeklyGoalsJson => $composableBuilder(
    column: $table.weeklyGoalsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get highlightsJson => $composableBuilder(
    column: $table.highlightsJson,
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
}

class $$WeeklyReviewsTableAnnotationComposer
    extends Composer<_$LogbookDatabase, $WeeklyReviewsTable> {
  $$WeeklyReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekMondayKey => $composableBuilder(
    column: $table.weekMondayKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weeklyGoalsJson => $composableBuilder(
    column: $table.weeklyGoalsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get highlightsJson => $composableBuilder(
    column: $table.highlightsJson,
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
}

class $$WeeklyReviewsTableTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          $WeeklyReviewsTable,
          WeeklyReview,
          $$WeeklyReviewsTableFilterComposer,
          $$WeeklyReviewsTableOrderingComposer,
          $$WeeklyReviewsTableAnnotationComposer,
          $$WeeklyReviewsTableCreateCompanionBuilder,
          $$WeeklyReviewsTableUpdateCompanionBuilder,
          (
            WeeklyReview,
            BaseReferences<
              _$LogbookDatabase,
              $WeeklyReviewsTable,
              WeeklyReview
            >,
          ),
          WeeklyReview,
          PrefetchHooks Function()
        > {
  $$WeeklyReviewsTableTableManager(
    _$LogbookDatabase db,
    $WeeklyReviewsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeeklyReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeeklyReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeeklyReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> weekMondayKey = const Value.absent(),
                Value<String> weeklyGoalsJson = const Value.absent(),
                Value<String> highlightsJson = const Value.absent(),
                Value<String> mostPleasantWeekly = const Value.absent(),
                Value<String> mostUnpleasantWeekly = const Value.absent(),
              }) => WeeklyReviewsCompanion(
                weekMondayKey: weekMondayKey,
                weeklyGoalsJson: weeklyGoalsJson,
                highlightsJson: highlightsJson,
                mostPleasantWeekly: mostPleasantWeekly,
                mostUnpleasantWeekly: mostUnpleasantWeekly,
              ),
          createCompanionCallback:
              ({
                Value<int> weekMondayKey = const Value.absent(),
                Value<String> weeklyGoalsJson = const Value.absent(),
                Value<String> highlightsJson = const Value.absent(),
                Value<String> mostPleasantWeekly = const Value.absent(),
                Value<String> mostUnpleasantWeekly = const Value.absent(),
              }) => WeeklyReviewsCompanion.insert(
                weekMondayKey: weekMondayKey,
                weeklyGoalsJson: weeklyGoalsJson,
                highlightsJson: highlightsJson,
                mostPleasantWeekly: mostPleasantWeekly,
                mostUnpleasantWeekly: mostUnpleasantWeekly,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeeklyReviewsTable, WeeklyReview>(table),
                  BaseReferences<
                    _$LogbookDatabase,
                    $WeeklyReviewsTable,
                    WeeklyReview
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeeklyReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      $WeeklyReviewsTable,
      WeeklyReview,
      $$WeeklyReviewsTableFilterComposer,
      $$WeeklyReviewsTableOrderingComposer,
      $$WeeklyReviewsTableAnnotationComposer,
      $$WeeklyReviewsTableCreateCompanionBuilder,
      $$WeeklyReviewsTableUpdateCompanionBuilder,
      (
        WeeklyReview,
        BaseReferences<_$LogbookDatabase, $WeeklyReviewsTable, WeeklyReview>,
      ),
      WeeklyReview,
      PrefetchHooks Function()
    >;
typedef $$DailyLogsTableCreateCompanionBuilder =
    DailyLogsCompanion Function({
      Value<int> dayKey,
      Value<String> dailyGoal,
      Value<String?> dailyGoalStatus,
      Value<String> pleasantEvents,
      Value<String> difficultEvents,
      Value<String> selfEfficacyMoment,
      Value<int?> distress,
      Value<int?> selfCompassion,
      Value<int?> suicidalIdeation,
      Value<int?> dissociation,
      Value<int?> sleepQuality,
      Value<String> newWaysJson,
      Value<int?> skillsApplied,
      Value<int?> therapyTrust,
      Value<String> problemBehaviorsJson,
      Value<int?> pleasantActivities,
      Value<int?> exerciseLevel,
      Value<String?> therapyTasksStatus,
      Value<int?> fluidIntakeMl,
      Value<bool?> menstruation,
      Value<String> customValuesJson,
    });
typedef $$DailyLogsTableUpdateCompanionBuilder =
    DailyLogsCompanion Function({
      Value<int> dayKey,
      Value<String> dailyGoal,
      Value<String?> dailyGoalStatus,
      Value<String> pleasantEvents,
      Value<String> difficultEvents,
      Value<String> selfEfficacyMoment,
      Value<int?> distress,
      Value<int?> selfCompassion,
      Value<int?> suicidalIdeation,
      Value<int?> dissociation,
      Value<int?> sleepQuality,
      Value<String> newWaysJson,
      Value<int?> skillsApplied,
      Value<int?> therapyTrust,
      Value<String> problemBehaviorsJson,
      Value<int?> pleasantActivities,
      Value<int?> exerciseLevel,
      Value<String?> therapyTasksStatus,
      Value<int?> fluidIntakeMl,
      Value<bool?> menstruation,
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

  ColumnFilters<String> get dailyGoalStatus => $composableBuilder(
    column: $table.dailyGoalStatus,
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

  ColumnFilters<String> get therapyTasksStatus => $composableBuilder(
    column: $table.therapyTasksStatus,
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

  ColumnOrderings<String> get dailyGoalStatus => $composableBuilder(
    column: $table.dailyGoalStatus,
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

  ColumnOrderings<String> get therapyTasksStatus => $composableBuilder(
    column: $table.therapyTasksStatus,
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

  GeneratedColumn<String> get dailyGoalStatus => $composableBuilder(
    column: $table.dailyGoalStatus,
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

  GeneratedColumn<String> get therapyTasksStatus => $composableBuilder(
    column: $table.therapyTasksStatus,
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
                Value<String?> dailyGoalStatus = const Value.absent(),
                Value<String> pleasantEvents = const Value.absent(),
                Value<String> difficultEvents = const Value.absent(),
                Value<String> selfEfficacyMoment = const Value.absent(),
                Value<int?> distress = const Value.absent(),
                Value<int?> selfCompassion = const Value.absent(),
                Value<int?> suicidalIdeation = const Value.absent(),
                Value<int?> dissociation = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<String> newWaysJson = const Value.absent(),
                Value<int?> skillsApplied = const Value.absent(),
                Value<int?> therapyTrust = const Value.absent(),
                Value<String> problemBehaviorsJson = const Value.absent(),
                Value<int?> pleasantActivities = const Value.absent(),
                Value<int?> exerciseLevel = const Value.absent(),
                Value<String?> therapyTasksStatus = const Value.absent(),
                Value<int?> fluidIntakeMl = const Value.absent(),
                Value<bool?> menstruation = const Value.absent(),
                Value<String> customValuesJson = const Value.absent(),
              }) => DailyLogsCompanion(
                dayKey: dayKey,
                dailyGoal: dailyGoal,
                dailyGoalStatus: dailyGoalStatus,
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
                therapyTasksStatus: therapyTasksStatus,
                fluidIntakeMl: fluidIntakeMl,
                menstruation: menstruation,
                customValuesJson: customValuesJson,
              ),
          createCompanionCallback:
              ({
                Value<int> dayKey = const Value.absent(),
                Value<String> dailyGoal = const Value.absent(),
                Value<String?> dailyGoalStatus = const Value.absent(),
                Value<String> pleasantEvents = const Value.absent(),
                Value<String> difficultEvents = const Value.absent(),
                Value<String> selfEfficacyMoment = const Value.absent(),
                Value<int?> distress = const Value.absent(),
                Value<int?> selfCompassion = const Value.absent(),
                Value<int?> suicidalIdeation = const Value.absent(),
                Value<int?> dissociation = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<String> newWaysJson = const Value.absent(),
                Value<int?> skillsApplied = const Value.absent(),
                Value<int?> therapyTrust = const Value.absent(),
                Value<String> problemBehaviorsJson = const Value.absent(),
                Value<int?> pleasantActivities = const Value.absent(),
                Value<int?> exerciseLevel = const Value.absent(),
                Value<String?> therapyTasksStatus = const Value.absent(),
                Value<int?> fluidIntakeMl = const Value.absent(),
                Value<bool?> menstruation = const Value.absent(),
                Value<String> customValuesJson = const Value.absent(),
              }) => DailyLogsCompanion.insert(
                dayKey: dayKey,
                dailyGoal: dailyGoal,
                dailyGoalStatus: dailyGoalStatus,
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
                therapyTasksStatus: therapyTasksStatus,
                fluidIntakeMl: fluidIntakeMl,
                menstruation: menstruation,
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
      Value<int> occurredAtMillis,
      required int tension,
      required int loggedAtMillis,
    });
typedef $$TensionLogsTableUpdateCompanionBuilder =
    TensionLogsCompanion Function({
      Value<int> occurredAtMillis,
      Value<int> tension,
      Value<int> loggedAtMillis,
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
  ColumnFilters<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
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
  ColumnOrderings<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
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
  GeneratedColumn<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
    builder: (column) => column,
  );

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
                Value<int> occurredAtMillis = const Value.absent(),
                Value<int> tension = const Value.absent(),
                Value<int> loggedAtMillis = const Value.absent(),
              }) => TensionLogsCompanion(
                occurredAtMillis: occurredAtMillis,
                tension: tension,
                loggedAtMillis: loggedAtMillis,
              ),
          createCompanionCallback:
              ({
                Value<int> occurredAtMillis = const Value.absent(),
                required int tension,
                required int loggedAtMillis,
              }) => TensionLogsCompanion.insert(
                occurredAtMillis: occurredAtMillis,
                tension: tension,
                loggedAtMillis: loggedAtMillis,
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
typedef $$DissociationEntriesTableCreateCompanionBuilder =
    DissociationEntriesCompanion Function({
      Value<int> occurredAtMillis,
      Value<bool> active,
      Value<bool> linkedHighTension,
      Value<String> symptoms,
      Value<int?> intensity,
      Value<String> triggers,
      Value<String> vulnerability,
      Value<String> earlyWarnings,
      Value<String> skillsTried,
      Value<String?> skillsHelpful,
      Value<String> consequences,
    });
typedef $$DissociationEntriesTableUpdateCompanionBuilder =
    DissociationEntriesCompanion Function({
      Value<int> occurredAtMillis,
      Value<bool> active,
      Value<bool> linkedHighTension,
      Value<String> symptoms,
      Value<int?> intensity,
      Value<String> triggers,
      Value<String> vulnerability,
      Value<String> earlyWarnings,
      Value<String> skillsTried,
      Value<String?> skillsHelpful,
      Value<String> consequences,
    });

class $$DissociationEntriesTableFilterComposer
    extends Composer<_$LogbookDatabase, $DissociationEntriesTable> {
  $$DissociationEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get linkedHighTension => $composableBuilder(
    column: $table.linkedHighTension,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggers => $composableBuilder(
    column: $table.triggers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vulnerability => $composableBuilder(
    column: $table.vulnerability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get earlyWarnings => $composableBuilder(
    column: $table.earlyWarnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillsTried => $composableBuilder(
    column: $table.skillsTried,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillsHelpful => $composableBuilder(
    column: $table.skillsHelpful,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consequences => $composableBuilder(
    column: $table.consequences,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DissociationEntriesTableOrderingComposer
    extends Composer<_$LogbookDatabase, $DissociationEntriesTable> {
  $$DissociationEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get linkedHighTension => $composableBuilder(
    column: $table.linkedHighTension,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggers => $composableBuilder(
    column: $table.triggers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vulnerability => $composableBuilder(
    column: $table.vulnerability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get earlyWarnings => $composableBuilder(
    column: $table.earlyWarnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillsTried => $composableBuilder(
    column: $table.skillsTried,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillsHelpful => $composableBuilder(
    column: $table.skillsHelpful,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consequences => $composableBuilder(
    column: $table.consequences,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DissociationEntriesTableAnnotationComposer
    extends Composer<_$LogbookDatabase, $DissociationEntriesTable> {
  $$DissociationEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get occurredAtMillis => $composableBuilder(
    column: $table.occurredAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<bool> get linkedHighTension => $composableBuilder(
    column: $table.linkedHighTension,
    builder: (column) => column,
  );

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get triggers =>
      $composableBuilder(column: $table.triggers, builder: (column) => column);

  GeneratedColumn<String> get vulnerability => $composableBuilder(
    column: $table.vulnerability,
    builder: (column) => column,
  );

  GeneratedColumn<String> get earlyWarnings => $composableBuilder(
    column: $table.earlyWarnings,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skillsTried => $composableBuilder(
    column: $table.skillsTried,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skillsHelpful => $composableBuilder(
    column: $table.skillsHelpful,
    builder: (column) => column,
  );

  GeneratedColumn<String> get consequences => $composableBuilder(
    column: $table.consequences,
    builder: (column) => column,
  );
}

class $$DissociationEntriesTableTableManager
    extends
        RootTableManager<
          _$LogbookDatabase,
          $DissociationEntriesTable,
          DissociationEntryRow,
          $$DissociationEntriesTableFilterComposer,
          $$DissociationEntriesTableOrderingComposer,
          $$DissociationEntriesTableAnnotationComposer,
          $$DissociationEntriesTableCreateCompanionBuilder,
          $$DissociationEntriesTableUpdateCompanionBuilder,
          (
            DissociationEntryRow,
            BaseReferences<
              _$LogbookDatabase,
              $DissociationEntriesTable,
              DissociationEntryRow
            >,
          ),
          DissociationEntryRow,
          PrefetchHooks Function()
        > {
  $$DissociationEntriesTableTableManager(
    _$LogbookDatabase db,
    $DissociationEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DissociationEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DissociationEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DissociationEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> occurredAtMillis = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> linkedHighTension = const Value.absent(),
                Value<String> symptoms = const Value.absent(),
                Value<int?> intensity = const Value.absent(),
                Value<String> triggers = const Value.absent(),
                Value<String> vulnerability = const Value.absent(),
                Value<String> earlyWarnings = const Value.absent(),
                Value<String> skillsTried = const Value.absent(),
                Value<String?> skillsHelpful = const Value.absent(),
                Value<String> consequences = const Value.absent(),
              }) => DissociationEntriesCompanion(
                occurredAtMillis: occurredAtMillis,
                active: active,
                linkedHighTension: linkedHighTension,
                symptoms: symptoms,
                intensity: intensity,
                triggers: triggers,
                vulnerability: vulnerability,
                earlyWarnings: earlyWarnings,
                skillsTried: skillsTried,
                skillsHelpful: skillsHelpful,
                consequences: consequences,
              ),
          createCompanionCallback:
              ({
                Value<int> occurredAtMillis = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<bool> linkedHighTension = const Value.absent(),
                Value<String> symptoms = const Value.absent(),
                Value<int?> intensity = const Value.absent(),
                Value<String> triggers = const Value.absent(),
                Value<String> vulnerability = const Value.absent(),
                Value<String> earlyWarnings = const Value.absent(),
                Value<String> skillsTried = const Value.absent(),
                Value<String?> skillsHelpful = const Value.absent(),
                Value<String> consequences = const Value.absent(),
              }) => DissociationEntriesCompanion.insert(
                occurredAtMillis: occurredAtMillis,
                active: active,
                linkedHighTension: linkedHighTension,
                symptoms: symptoms,
                intensity: intensity,
                triggers: triggers,
                vulnerability: vulnerability,
                earlyWarnings: earlyWarnings,
                skillsTried: skillsTried,
                skillsHelpful: skillsHelpful,
                consequences: consequences,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DissociationEntriesTable, DissociationEntryRow>(
                    table,
                  ),
                  BaseReferences<
                    _$LogbookDatabase,
                    $DissociationEntriesTable,
                    DissociationEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DissociationEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$LogbookDatabase,
      $DissociationEntriesTable,
      DissociationEntryRow,
      $$DissociationEntriesTableFilterComposer,
      $$DissociationEntriesTableOrderingComposer,
      $$DissociationEntriesTableAnnotationComposer,
      $$DissociationEntriesTableCreateCompanionBuilder,
      $$DissociationEntriesTableUpdateCompanionBuilder,
      (
        DissociationEntryRow,
        BaseReferences<
          _$LogbookDatabase,
          $DissociationEntriesTable,
          DissociationEntryRow
        >,
      ),
      DissociationEntryRow,
      PrefetchHooks Function()
    >;

class $LogbookDatabaseManager {
  final _$LogbookDatabase _db;
  $LogbookDatabaseManager(this._db);
  $$LogbookSettingsTableTableManager get logbookSettings =>
      $$LogbookSettingsTableTableManager(_db, _db.logbookSettings);
  $$CrisisAnalysesTableTableManager get crisisAnalyses =>
      $$CrisisAnalysesTableTableManager(_db, _db.crisisAnalyses);
  $$WeeklyReviewsTableTableManager get weeklyReviews =>
      $$WeeklyReviewsTableTableManager(_db, _db.weeklyReviews);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db, _db.dailyLogs);
  $$TensionLogsTableTableManager get tensionLogs =>
      $$TensionLogsTableTableManager(_db, _db.tensionLogs);
  $$DissociationEntriesTableTableManager get dissociationEntries =>
      $$DissociationEntriesTableTableManager(_db, _db.dissociationEntries);
}
