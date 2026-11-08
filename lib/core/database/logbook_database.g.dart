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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dayStartHour,
    targetBehaviors,
    skills,
    hydrationTracked,
    sleepHours,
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
  const LogbookSetting({
    required this.id,
    required this.dayStartHour,
    required this.targetBehaviors,
    required this.skills,
    required this.hydrationTracked,
    required this.sleepHours,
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
    };
  }

  LogbookSetting copyWith({
    int? id,
    int? dayStartHour,
    String? targetBehaviors,
    String? skills,
    bool? hydrationTracked,
    int? sleepHours,
  }) => LogbookSetting(
    id: id ?? this.id,
    dayStartHour: dayStartHour ?? this.dayStartHour,
    targetBehaviors: targetBehaviors ?? this.targetBehaviors,
    skills: skills ?? this.skills,
    hydrationTracked: hydrationTracked ?? this.hydrationTracked,
    sleepHours: sleepHours ?? this.sleepHours,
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
          ..write('sleepHours: $sleepHours')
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
          other.sleepHours == this.sleepHours);
}

class LogbookSettingsCompanion extends UpdateCompanion<LogbookSetting> {
  final Value<int> id;
  final Value<int> dayStartHour;
  final Value<String> targetBehaviors;
  final Value<String> skills;
  final Value<bool> hydrationTracked;
  final Value<int> sleepHours;
  const LogbookSettingsCompanion({
    this.id = const Value.absent(),
    this.dayStartHour = const Value.absent(),
    this.targetBehaviors = const Value.absent(),
    this.skills = const Value.absent(),
    this.hydrationTracked = const Value.absent(),
    this.sleepHours = const Value.absent(),
  });
  LogbookSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.dayStartHour = const Value.absent(),
    this.targetBehaviors = const Value.absent(),
    this.skills = const Value.absent(),
    this.hydrationTracked = const Value.absent(),
    this.sleepHours = const Value.absent(),
  });
  static Insertable<LogbookSetting> custom({
    Expression<int>? id,
    Expression<int>? dayStartHour,
    Expression<String>? targetBehaviors,
    Expression<String>? skills,
    Expression<bool>? hydrationTracked,
    Expression<int>? sleepHours,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dayStartHour != null) 'day_start_hour': dayStartHour,
      if (targetBehaviors != null) 'target_behaviors': targetBehaviors,
      if (skills != null) 'skills': skills,
      if (hydrationTracked != null) 'hydration_tracked': hydrationTracked,
      if (sleepHours != null) 'sleep_hours': sleepHours,
    });
  }

  LogbookSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? dayStartHour,
    Value<String>? targetBehaviors,
    Value<String>? skills,
    Value<bool>? hydrationTracked,
    Value<int>? sleepHours,
  }) {
    return LogbookSettingsCompanion(
      id: id ?? this.id,
      dayStartHour: dayStartHour ?? this.dayStartHour,
      targetBehaviors: targetBehaviors ?? this.targetBehaviors,
      skills: skills ?? this.skills,
      hydrationTracked: hydrationTracked ?? this.hydrationTracked,
      sleepHours: sleepHours ?? this.sleepHours,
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
          ..write('sleepHours: $sleepHours')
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
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [logbookSettings];
}

typedef $$LogbookSettingsTableCreateCompanionBuilder =
    LogbookSettingsCompanion Function({
      Value<int> id,
      Value<int> dayStartHour,
      Value<String> targetBehaviors,
      Value<String> skills,
      Value<bool> hydrationTracked,
      Value<int> sleepHours,
    });
typedef $$LogbookSettingsTableUpdateCompanionBuilder =
    LogbookSettingsCompanion Function({
      Value<int> id,
      Value<int> dayStartHour,
      Value<String> targetBehaviors,
      Value<String> skills,
      Value<bool> hydrationTracked,
      Value<int> sleepHours,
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
              }) => LogbookSettingsCompanion(
                id: id,
                dayStartHour: dayStartHour,
                targetBehaviors: targetBehaviors,
                skills: skills,
                hydrationTracked: hydrationTracked,
                sleepHours: sleepHours,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dayStartHour = const Value.absent(),
                Value<String> targetBehaviors = const Value.absent(),
                Value<String> skills = const Value.absent(),
                Value<bool> hydrationTracked = const Value.absent(),
                Value<int> sleepHours = const Value.absent(),
              }) => LogbookSettingsCompanion.insert(
                id: id,
                dayStartHour: dayStartHour,
                targetBehaviors: targetBehaviors,
                skills: skills,
                hydrationTracked: hydrationTracked,
                sleepHours: sleepHours,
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

class $LogbookDatabaseManager {
  final _$LogbookDatabase _db;
  $LogbookDatabaseManager(this._db);
  $$LogbookSettingsTableTableManager get logbookSettings =>
      $$LogbookSettingsTableTableManager(_db, _db.logbookSettings);
}
