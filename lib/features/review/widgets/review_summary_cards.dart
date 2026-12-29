import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/crisis_analysis.dart';
import '../../../core/models/daily_log.dart';
import '../../../core/models/dissociation_entry.dart';
import '../../../core/models/log_item_config.dart';
import '../../../core/models/logbook_config.dart';
import '../../../core/models/tension_point.dart';
import '../../../core/utils/date_key.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';
import '../../shared/goal_status_widgets.dart';
import 'review_section_shell.dart';

class ReviewWeeklyGoalsCard extends StatefulWidget {
  const ReviewWeeklyGoalsCard({
    super.key,
    required this.selectedMonday,
    required this.config,
    required this.logs,
  });

  final DateTime selectedMonday;
  final LogbookConfig config;
  final Map<int, DailyProtocolLog> logs;

  @override
  State<ReviewWeeklyGoalsCard> createState() => _ReviewWeeklyGoalsCardState();
}

class _ReviewWeeklyGoalsCardState extends State<ReviewWeeklyGoalsCard> {
  bool _dailyGoalsExpanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sundayKey =
        dayKeyFromDate(widget.selectedMonday.add(const Duration(days: 6)));
    final goals = widget.logs[sundayKey]?.weeklyGoals ?? const <WeeklyGoal>[];
    final activeGoals = goals.where((g) => g.text.trim().isNotEmpty).toList();
    final weekdays = l10n.matrixWeekdaysFor(
      weekStartDay: widget.selectedMonday.weekday,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (activeGoals.isEmpty)
          Text(
            l10n.weeklyGoalsNotSet,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textMedium,
              fontStyle: FontStyle.italic,
            ),
          )
        else
          for (final goal in activeGoals)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: ReviewReadOnlyBoxedField(raw: goal.text),
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  GoalStatusBadge(status: goal.status),
                ],
              ),
            ),
        if (widget.config.reviewShowDailyGoalsInWeeklyGoals) ...[
          const SizedBox(height: LogbookGaps.tiny),
          Divider(color: LogbookColors.panelLight, height: 12),
          Builder(
            builder: (context) {
              final dailyGoals = <(String, String, GoalStatus?)>[];
              for (var i = 0; i < 7; i++) {
                final k = dayKeyFromDate(
                  widget.selectedMonday.add(Duration(days: i)),
                );
                final log = widget.logs[k];
                final text = log?.dailyGoal.trim() ?? '';
                if (text.isNotEmpty) {
                  dailyGoals.add((
                    weekdays[i],
                    text,
                    log?.effectiveDailyGoalStatus,
                  ));
                }
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () => setState(
                      () => _dailyGoalsExpanded = !_dailyGoalsExpanded,
                    ),
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.flag_rounded,
                            color: LogbookColors.muted,
                            size: 16,
                          ),
                          const SizedBox(width: LogbookGaps.small),
                          Expanded(
                            child: Text(
                              l10n.dailyGoalHeader,
                              style: TextStyle(
                                color: LogbookColors.muted,
                                fontSize: LogbookFontSizes.textSmall,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(
                            _dailyGoalsExpanded
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: LogbookColors.muted,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_dailyGoalsExpanded) ...[
                    const SizedBox(height: LogbookGaps.tiny),
                    if (dailyGoals.isEmpty)
                      Text(
                        l10n.dailyGoalNotSet,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontStyle: FontStyle.italic,
                        ),
                      )
                    else
                      for (final (day, text, status) in dailyGoals)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 30,
                                child: Text(
                                  day,
                                  style: TextStyle(
                                    color: LogbookColors.muted,
                                    fontSize: LogbookFontSizes.textSmall,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ReviewReadOnlyBoxedField(
                                  raw: text,
                                  fontSize: LogbookFontSizes.textSmall,
                                ),
                              ),
                              const SizedBox(width: LogbookGaps.small),
                              GoalStatusBadge(status: status),
                            ],
                          ),
                        ),
                  ],
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}

class ReviewWeeklyEventsCard extends StatefulWidget {
  const ReviewWeeklyEventsCard({
    super.key,
    required this.selectedMonday,
    required this.config,
    required this.logs,
  });

  final DateTime selectedMonday;
  final LogbookConfig config;
  final Map<int, DailyProtocolLog> logs;

  @override
  State<ReviewWeeklyEventsCard> createState() => _ReviewWeeklyEventsCardState();
}

class _ReviewWeeklyEventsCardState extends State<ReviewWeeklyEventsCard> {
  final Set<String> _expandedDetails = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sundayDate = widget.selectedMonday.add(const Duration(days: 6));
    final sundayKey = dayKeyFromDate(sundayDate);
    final sundayLog = widget.logs[sundayKey];
    final weekdays = l10n.matrixWeekdaysFor(
      weekStartDay: widget.selectedMonday.weekday,
    );
    final activeItems = widget.config.layoutItems
        .where(
          (i) =>
              !i.archived &&
              i.enabled &&
              i.section == 'whatHappened' &&
              i.type == LogItemType.text,
        )
        .toList();

    if (activeItems.isEmpty) {
      return Text(
        l10n.notRecorded,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    String dailyText(DailyProtocolLog log, String id) => switch (id) {
      'pleasant_events' => log.pleasantEvents.trim(),
      'difficult_events' => log.difficultEvents.trim(),
      'self_efficacy' => log.selfEfficacyMoment.trim(),
      _ => (log.customValues[id] as String? ?? '').trim(),
    };

    String weeklyLabel(LogItemConfig item) => switch (item.id) {
      'pleasant_events' => l10n.mostPleasantWeekLabel,
      'difficult_events' => l10n.mostUnpleasantWeekLabel,
      'self_efficacy' => l10n.mostSelfEfficaciousWeekLabel,
      _ => item.weeklyTitle.trim().isNotEmpty
          ? item.weeklyTitle.trim()
          : l10n.weeklyHighlightFor(item.localizedTitle(l10n)),
    };

    String weeklyText(String id) {
      final storedDayKey =
          (sundayLog?.customValues['_weekly_day_$id'] as num?)?.toInt();
      if (storedDayKey != null) {
        for (var i = 0; i < 7; i++) {
          final k =
              dayKeyFromDate(widget.selectedMonday.add(Duration(days: i)));
          if (k == storedDayKey) {
            final dayLog = widget.logs[k];
            final resolved = dayLog != null ? dailyText(dayLog, id) : '';
            if (resolved.isNotEmpty) {
              return '(${weekdays[i]}) $resolved';
            }
            break;
          }
        }
      }
      return switch (id) {
        'pleasant_events' => sundayLog?.mostPleasantWeekly.trim() ?? '',
        'difficult_events' => sundayLog?.mostUnpleasantWeekly.trim() ?? '',
        _ => (sundayLog?.customValues['_weekly_$id'] as String? ?? '').trim(),
      };
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var idx = 0; idx < activeItems.length; idx++) ...[
          if (idx > 0) const SizedBox(height: LogbookGaps.medium),
          Builder(
            builder: (context) {
              final item = activeItems[idx];
              final highlight = weeklyText(item.id);
              final isExpanded = _expandedDetails.contains(item.id);
              final dailyEntries = <(String, String)>[];
              for (var i = 0; i < 7; i++) {
                final dayLog = widget.logs[dayKeyFromDate(
                  widget.selectedMonday.add(Duration(days: i)),
                )];
                if (dayLog == null) continue;
                final text = dailyText(dayLog, item.id);
                if (text.isNotEmpty) {
                  dailyEntries.add((weekdays[i], text));
                }
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    weeklyLabel(item),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 4),
                  ReviewReadOnlyBoxedField(raw: highlight),
                  if (widget.config.reviewShowDailyEntriesInWeeklyEvents) ...[
                    const SizedBox(height: 4),
                    InkWell(
                      onTap: () => setState(() {
                        if (!_expandedDetails.add(item.id)) {
                          _expandedDetails.remove(item.id);
                        }
                      }),
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Text(
                              '${l10n.dailyEntriesLabel} (${dailyEntries.length})',
                              style: TextStyle(
                                color: LogbookColors.muted,
                                fontSize: LogbookFontSizes.textSmall,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              isExpanded
                                  ? Icons.expand_less_rounded
                                  : Icons.expand_more_rounded,
                              color: LogbookColors.muted,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (isExpanded) ...[
                      const SizedBox(height: 4),
                      if (dailyEntries.isEmpty)
                        Text(
                          l10n.notRecorded,
                          style: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textSmall,
                            fontStyle: FontStyle.italic,
                          ),
                        )
                      else
                        for (final (day, entry) in dailyEntries)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Text(
                                    day,
                                    style: TextStyle(
                                      color: LogbookColors.muted,
                                      fontSize: LogbookFontSizes.textSmall,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: ReviewReadOnlyBoxedField(
                                    raw: entry,
                                    fontSize: LogbookFontSizes.textSmall,
                                  ),
                                ),
                              ],
                            ),
                          ),
                    ],
                  ],
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}

class ReviewCrisisSummaryCard extends StatelessWidget {
  const ReviewCrisisSummaryCard({
    super.key,
    required this.selectedMonday,
    required this.dayStartHour,
    required this.allAnalyses,
    this.allTension = const {},
    this.allDissociation = const [],
    this.showDissociationDiary = true,
  });

  final DateTime selectedMonday;
  final int dayStartHour;
  final List<CrisisAnalysis> allAnalyses;
  final Map<int, List<TensionPoint>> allTension;
  final List<DissociationEntry> allDissociation;
  final bool showDissociationDiary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekdays = l10n.matrixWeekdaysFor(
      weekStartDay: selectedMonday.weekday,
    );
    final weekKeys = <int, int>{
      for (var i = 0; i < 7; i++)
        dayKeyFromDate(selectedMonday.add(Duration(days: i))): i,
    };

    final linkedDissociationByKey = <(int, int), DissociationEntry>{
      if (showDissociationDiary)
        for (final e in allDissociation)
          if (e.active && e.linkedHighTension && weekKeys.containsKey(e.dayKey))
            (e.dayKey, e.hour): e,
    };
    final highTensionByKey = <(int, int), TensionPoint>{
      for (final dayKey in weekKeys.keys)
        for (final p in (allTension[dayKey] ?? const <TensionPoint>[]))
          if (p.tension >= 7) (dayKey, p.hour): p,
    };
    final analysisByKey = <(int, int), CrisisAnalysis>{
      for (final a in allAnalyses)
        if (weekKeys.containsKey(a.dayKey)) (a.dayKey, a.hour): a,
    };
    final allKeys = <(int, int)>{
      ...analysisByKey.keys,
      ...linkedDissociationByKey.keys.where(highTensionByKey.containsKey),
    }.toList()
      ..sort((a, b) {
        final dayCmp = a.$1.compareTo(b.$1);
        return dayCmp != 0 ? dayCmp : a.$2.compareTo(b.$2);
      });

    if (allKeys.isEmpty) {
      return Text(
        l10n.notRecorded,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    String hourLabel(int hour) {
      final actual = (dayStartHour + hour) % 24;
      return '${actual.toString().padLeft(2, '0')}:00';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var idx = 0; idx < allKeys.length; idx++) ...[
          if (idx > 0) Divider(color: LogbookColors.panelLight, height: 16),
          Builder(
            builder: (context) {
              final key = allKeys[idx];
              final dayKey = key.$1;
              final hour = key.$2;
              final dayIdx = weekKeys[dayKey] ?? 0;
              final a = analysisByKey[key];
              final highPoint = highTensionByKey[key];
              final isLinked = linkedDissociationByKey.containsKey(key) &&
                  (highPoint != null || a != null);
              final tensionLevel = highPoint?.tension ?? a!.tension;
              final fields = a == null
                  ? const <(String, String)>[]
                  : <(String, String)>[
                      (l10n.stepSituationTitle, a.situation.trim()),
                      (l10n.stepThoughtsTitle, a.thoughts.trim()),
                      (l10n.stepFeelingsTitle, a.feelings.trim()),
                      (l10n.stepBehaviorTitle, a.behavior.trim()),
                      (l10n.stepConsequencesTitle, a.consequences.trim()),
                    ].where((f) => f.$2.isNotEmpty).toList();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${weekdays[dayIdx]} · ${hourLabel(hour)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: LogbookColors.coral.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            LogbookRadii.small,
                          ),
                        ),
                        child: Text(
                          '$tensionLevel/10',
                          style: TextStyle(
                            color: LogbookColors.coral,
                            fontWeight: FontWeight.w700,
                            fontSize: LogbookFontSizes.textSmall,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (isLinked)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        l10n.seeDissociationDiary,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )
                  else if (fields.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        l10n.notRecorded,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )
                  else
                    for (final (label, val) in fields)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '$label: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: LogbookColors.muted,
                                  fontSize: LogbookFontSizes.textSmall,
                                ),
                              ),
                              TextSpan(
                                text: val,
                                style: const TextStyle(
                                  fontSize: LogbookFontSizes.textSmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}

class ReviewDissociationSummaryCard extends StatelessWidget {
  const ReviewDissociationSummaryCard({
    super.key,
    required this.selectedMonday,
    required this.dayStartHour,
    required this.allEntries,
  });

  final DateTime selectedMonday;
  final int dayStartHour;
  final List<DissociationEntry> allEntries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekdays = l10n.matrixWeekdaysFor(
      weekStartDay: selectedMonday.weekday,
    );
    final weekKeys = <int, int>{
      for (var i = 0; i < 7; i++)
        dayKeyFromDate(selectedMonday.add(Duration(days: i))): i,
    };
    final weekEntries = allEntries
        .where((e) => weekKeys.containsKey(e.dayKey))
        .toList()
      ..sort((a, b) {
        final dayCmp = a.dayKey.compareTo(b.dayKey);
        return dayCmp != 0 ? dayCmp : a.hour.compareTo(b.hour);
      });

    if (weekEntries.isEmpty) {
      return Text(
        l10n.notRecorded,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    String hourLabel(int hour) {
      final actual = (dayStartHour + hour) % 24;
      return '${actual.toString().padLeft(2, '0')}:00';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var idx = 0; idx < weekEntries.length; idx++) ...[
          if (idx > 0) Divider(color: LogbookColors.panelLight, height: 16),
          Builder(
            builder: (context) {
              final e = weekEntries[idx];
              final dayIdx = weekKeys[e.dayKey] ?? 0;
              final fields = <(String, String)>[
                (l10n.dissociationSymptomsTitle, e.symptoms.trim()),
                (l10n.dissociationTriggersTitle, e.triggers.trim()),
                (l10n.dissociationVulnerabilityLabel, e.vulnerability.trim()),
                (l10n.dissociationEarlyWarningsLabel, e.earlyWarnings.trim()),
                (l10n.dissociationSkillsTriedTitle, e.skillsTried.trim()),
                (l10n.stepConsequencesTitle, e.consequences.trim()),
              ].where((f) => f.$2.isNotEmpty).toList();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${weekdays[dayIdx]} · ${hourLabel(e.hour)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                      const Spacer(),
                      if (e.intensity != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: LogbookColors.amber.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(
                              LogbookRadii.small,
                            ),
                          ),
                          child: Text(
                            '${e.intensity}/10',
                            style: TextStyle(
                              color: LogbookColors.amber,
                              fontWeight: FontWeight.w700,
                              fontSize: LogbookFontSizes.textSmall,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (fields.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        l10n.notRecorded,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )
                  else ...[
                    for (final (label, val) in fields)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '$label: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: LogbookColors.muted,
                                  fontSize: LogbookFontSizes.textSmall,
                                ),
                              ),
                              TextSpan(
                                text: val,
                                style: const TextStyle(
                                  fontSize: LogbookFontSizes.textSmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (e.skillsTried.trim().isNotEmpty &&
                        e.skillsHelpful != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          children: [
                            Text(
                              '${l10n.dissociationSkillsHelpfulLabel} ',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: LogbookColors.muted,
                                fontSize: LogbookFontSizes.textSmall,
                              ),
                            ),
                            GoalStatusBadge(status: e.skillsHelpful),
                          ],
                        ),
                      ),
                  ],
                ],
              );
            },
          ),
        ],
      ],
    );
  }
}

class ReviewSkillsBehaviorSummaryCard extends StatelessWidget {
  const ReviewSkillsBehaviorSummaryCard({
    super.key,
    required this.selectedMonday,
    required this.config,
    required this.logs,
  });

  final DateTime selectedMonday;
  final LogbookConfig config;
  final Map<int, DailyProtocolLog> logs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final endSunday = selectedMonday.add(const Duration(days: 6));
    final startDay = endSunday.subtract(const Duration(days: 27));
    final windowLogs = <DailyProtocolLog>[];
    for (var d = 0; d < 28; d++) {
      final log = logs[dayKeyFromDate(startDay.add(Duration(days: d)))];
      if (log != null) windowLogs.add(log);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.review28DaysSubtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        if (config.skills.isNotEmpty) ...[
          const SizedBox(height: LogbookGaps.small),
          for (final skill in config.skills)
            Builder(
              builder: (context) {
                var thoughtDays = 0;
                var helpSum = 0;
                var helpCount = 0;
                for (final log in windowLogs) {
                  final data = log.newWaysData[skill];
                  if (data is! Map) continue;
                  final thought = GoalStatus.fromValue(data['thought']);
                  if (thought == GoalStatus.achieved ||
                      thought == GoalStatus.partial) {
                    thoughtDays++;
                  }
                  final tried = (data['tried'] as num?)?.toInt();
                  if (tried != null) {
                    helpSum += tried;
                    helpCount++;
                  }
                }
                final avgHelp = helpCount > 0
                    ? (helpSum / helpCount).toStringAsFixed(1)
                    : '—';
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.auto_awesome_outlined,
                        color: LogbookColors.aqua,
                        size: 16,
                      ),
                      const SizedBox(width: LogbookGaps.small),
                      Expanded(
                        child: Text(
                          skill,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: LogbookFontSizes.textMedium,
                          ),
                        ),
                      ),
                      Text(
                        '${l10n.reviewThoughtDays}: $thoughtDays · ${l10n.reviewAvgHelpfulness}: $avgHelp',
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
        if (config.targetBehaviors.isNotEmpty) ...[
          const SizedBox(height: LogbookGaps.small),
          if (config.skills.isNotEmpty)
            Divider(color: LogbookColors.panelLight, height: 12),
          for (final behavior in config.targetBehaviors)
            Builder(
              builder: (context) {
                var urgeSum = 0;
                var urgeCount = 0;
                var actionDays = 0;
                for (final log in windowLogs) {
                  final data = log.problemBehaviorsData[behavior];
                  if (data is! Map) continue;
                  final urge = (data['urge'] as num?)?.toInt();
                  if (urge != null) {
                    urgeSum += urge;
                    urgeCount++;
                  }
                  final action = GoalStatus.fromValue(data['action']);
                  if (action == GoalStatus.achieved ||
                      action == GoalStatus.partial) {
                    actionDays++;
                  }
                }
                final avgUrge = urgeCount > 0
                    ? (urgeSum / urgeCount).toStringAsFixed(1)
                    : '—';
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        color: LogbookColors.coral,
                        size: 16,
                      ),
                      const SizedBox(width: LogbookGaps.small),
                      Expanded(
                        child: Text(
                          behavior,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: LogbookFontSizes.textMedium,
                          ),
                        ),
                      ),
                      Text(
                        '${l10n.reviewAvgUrge}: $avgUrge · ${l10n.reviewActionDays}: $actionDays',
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ],
    );
  }
}

class ReviewDaysSinceBehaviorCard extends StatelessWidget {
  const ReviewDaysSinceBehaviorCard({
    super.key,
    required this.config,
    required this.logs,
  });

  final LogbookConfig config;
  final Map<int, DailyProtocolLog> logs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final behaviors = config.targetBehaviors;
    final selected = behaviors.contains(config.reviewDaysSinceBehavior)
        ? config.reviewDaysSinceBehavior
        : (behaviors.firstOrNull ?? '');

    if (selected.isEmpty) {
      return Text(
        l10n.notRecorded,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
          fontStyle: FontStyle.italic,
        ),
      );
    }

    final today = currentCycleDate(config.cycle.startHour);
    final todayKey = dayKeyFromDate(today);
    DateTime? latestActionDate;

    for (final entry in logs.entries) {
      if (entry.key > todayKey) continue;
      final data = entry.value.problemBehaviorsData[selected];
      if (data is! Map) continue;
      final action = GoalStatus.fromValue(data['action']);
      if (action == GoalStatus.achieved || action == GoalStatus.partial) {
        final y = entry.key ~/ 10000;
        final m = (entry.key % 10000) ~/ 100;
        final d = entry.key % 100;
        final dt = DateTime(y, m, d);
        if (latestActionDate == null || dt.isAfter(latestActionDate)) {
          latestActionDate = dt;
        }
      }
    }

    final daysCount = latestActionDate != null
        ? today.difference(latestActionDate).inDays
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.reviewDaysSinceLabel(selected),
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textMedium,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Text(
          daysCount != null ? '$daysCount' : '—',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: LogbookColors.aqua,
            height: 1.0,
          ),
        ),
        if (daysCount == null) ...[
          const SizedBox(height: 4),
          Text(
            l10n.reviewNoBehaviorActionYet,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }
}

class ReviewCompletenessSummaryCard extends StatelessWidget {
  const ReviewCompletenessSummaryCard({
    super.key,
    required this.selectedMonday,
    required this.config,
    required this.logs,
    required this.tension,
  });

  final DateTime selectedMonday;
  final LogbookConfig config;
  final Map<int, DailyProtocolLog> logs;
  final Map<int, List<TensionPoint>> tension;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekdays = l10n.matrixWeekdaysFor(
      weekStartDay: selectedMonday.weekday,
    );
    final today = currentCycleDate(config.cycle.startHour);
    bool isFutureDay(int offset) =>
        selectedMonday.add(Duration(days: offset)).isAfter(today);

    Widget triStateCell(GoalStatus status) => Center(
      child: switch (status) {
        GoalStatus.achieved => Icon(
          Icons.check_rounded,
          size: 18,
          color: LogbookColors.positiveGreen,
        ),
        GoalStatus.partial => Text(
          '~',
          style: TextStyle(
            color: LogbookColors.amber,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            height: 1.0,
          ),
        ),
        GoalStatus.notAchieved => Icon(
          Icons.close_rounded,
          size: 18,
          color: LogbookColors.coral,
        ),
      },
    );

    Widget curveCountCell(int count) {
      final color = switch (count) {
        0 => LogbookColors.coral,
        1 => LogbookColors.amber,
        _ => LogbookColors.positiveGreen,
      };
      return Center(
        child: Text(
          '$count',
          style: TextStyle(
            color: color,
            fontSize: LogbookFontSizes.textSmall,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    }

    GoalStatus goalCompleteness(DailyProtocolLog? log) {
      final hasGoal = (log?.dailyGoal ?? '').trim().isNotEmpty;
      if (!hasGoal) return GoalStatus.notAchieved;
      return log?.effectiveDailyGoalStatus != null
          ? GoalStatus.achieved
          : GoalStatus.partial;
    }

    bool isCustomValueSet(dynamic value) {
      if (value == null) return false;
      if (value is String) return value.trim().isNotEmpty;
      return true;
    }

    GoalStatus logCompleteness(DailyProtocolLog? log) {
      if (log == null) return GoalStatus.notAchieved;
      var total = 0;
      var filled = 0;

      for (final item in config.layoutItems) {
        if (item.archived || !item.enabled) continue;
        if (item.id == 'new_ways_group') {
          for (final skill in config.skills) {
            total++;
            final data = log.newWaysData[skill];
            if (data is Map &&
                (data['thought'] != null || data['tried'] != null)) {
              filled++;
            }
          }
          continue;
        }
        if (item.id == 'problem_behaviors_group') {
          for (final behavior in config.targetBehaviors) {
            total++;
            final data = log.problemBehaviorsData[behavior];
            if (data is Map &&
                (data['urge'] != null || data['action'] != null)) {
              filled++;
            }
          }
          continue;
        }
        total++;
        final hasEntry = switch (item.id) {
          'pleasant_events' => log.pleasantEvents.trim().isNotEmpty,
          'difficult_events' => log.difficultEvents.trim().isNotEmpty,
          'self_efficacy' => log.selfEfficacyMoment.trim().isNotEmpty,
          'distress' => log.distress != null,
          'self_compassion' => log.selfCompassion != null,
          'suicidal_ideation' => log.suicidalIdeation != null,
          'dissociation' => log.dissociation != null,
          'sleep_quality' => log.sleepQuality != null,
          'fluid_intake' =>
            log.fluidIntakeMl > 0 || log.customValues['_fluid_set'] == true,
          'skills_applied' => log.skillsApplied != null,
          'therapy_trust' => log.therapyTrust != null,
          'pleasant_activities' => log.pleasantActivities != null,
          'exercise' => log.exercise != null,
          'therapy_tasks' => log.effectiveTherapyTasksStatus != null,
          'menstruation' => log.menstruation != null,
          _ => isCustomValueSet(log.customValues[item.id]),
        };
        if (hasEntry) filled++;
      }

      if (filled == 0) return GoalStatus.notAchieved;
      if (total > 0 && filled >= total) return GoalStatus.achieved;
      return GoalStatus.partial;
    }

    return Table(
      columnWidths: const {
        0: FlexColumnWidth(1.6),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1),
        4: FlexColumnWidth(1),
        5: FlexColumnWidth(1),
        6: FlexColumnWidth(1),
        7: FlexColumnWidth(1),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          children: [
            const SizedBox.shrink(),
            for (final d in weekdays)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  d,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                l10n.reviewCurveLabel,
                style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              ),
            ),
            for (var i = 0; i < 7; i++)
              isFutureDay(i)
                  ? const SizedBox.shrink()
                  : curveCountCell(
                      (tension[dayKeyFromDate(
                                  selectedMonday.add(Duration(days: i)),
                                )] ??
                              const [])
                          .length,
                    ),
          ],
        ),
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                l10n.dailyGoalTab,
                style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              ),
            ),
            for (var i = 0; i < 7; i++)
              isFutureDay(i)
                  ? const SizedBox.shrink()
                  : triStateCell(
                      goalCompleteness(
                        logs[dayKeyFromDate(
                          selectedMonday.add(Duration(days: i)),
                        )],
                      ),
                    ),
          ],
        ),
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                l10n.reviewLogLabel,
                style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              ),
            ),
            for (var i = 0; i < 7; i++)
              isFutureDay(i)
                  ? const SizedBox.shrink()
                  : triStateCell(
                      logCompleteness(
                        logs[dayKeyFromDate(
                          selectedMonday.add(Duration(days: i)),
                        )],
                      ),
                    ),
          ],
        ),
      ],
    );
  }
}
