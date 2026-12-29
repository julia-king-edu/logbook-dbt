import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/daily_log.dart';
import '../../../core/models/log_item_config.dart';
import '../../../core/models/logbook_config.dart';
import '../../../core/utils/date_key.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';

class ReviewWeeklyMatrixCard extends StatefulWidget {
  const ReviewWeeklyMatrixCard({
    super.key,
    required this.selectedMonday,
    required this.config,
    required this.logs,
  });

  final DateTime selectedMonday;
  final LogbookConfig config;
  final Map<int, DailyProtocolLog> logs;

  @override
  State<ReviewWeeklyMatrixCard> createState() => _ReviewWeeklyMatrixCardState();
}

class _ReviewWeeklyMatrixCardState extends State<ReviewWeeklyMatrixCard> {
  final _matrixHeaderHController = ScrollController();
  final _matrixBodyHController = ScrollController();
  bool _syncingMatrixHScroll = false;

  @override
  void initState() {
    super.initState();
    _matrixHeaderHController.addListener(() {
      if (_syncingMatrixHScroll || !_matrixBodyHController.hasClients) return;
      _syncingMatrixHScroll = true;
      _matrixBodyHController.jumpTo(_matrixHeaderHController.offset);
      _syncingMatrixHScroll = false;
    });
    _matrixBodyHController.addListener(() {
      if (_syncingMatrixHScroll || !_matrixHeaderHController.hasClients) return;
      _syncingMatrixHScroll = true;
      _matrixHeaderHController.jumpTo(_matrixBodyHController.offset);
      _syncingMatrixHScroll = false;
    });
  }

  @override
  void dispose() {
    _matrixHeaderHController.dispose();
    _matrixBodyHController.dispose();
    super.dispose();
  }

  List<LogItemConfig> _activeCustomItemsForSection(String section) {
    return widget.config.layoutItems
        .where(
          (e) =>
              !e.archived &&
              e.enabled &&
              e.section == section &&
              e.type != LogItemType.text &&
              !LogItemConfig.defaultLayout().any((def) => def.id == e.id),
        )
        .toList();
  }

  String _symbolForGoalStatus(Object? raw) => switch (GoalStatus.fromValue(raw)) {
    GoalStatus.achieved => '✓',
    GoalStatus.partial => '~',
    GoalStatus.notAchieved => '✗',
    null => '',
  };

  Color? _colorForGoalStatus(Object? raw, {String interpretation = 'positive'}) {
    return switch (GoalStatus.fromValue(raw)) {
      GoalStatus.partial => interpretation == 'neutral'
          ? LogbookColors.aqua
          : LogbookColors.amber,
      GoalStatus.achieved => switch (interpretation) {
        'negative' => LogbookColors.coral,
        'neutral' => LogbookColors.aqua,
        _ => LogbookColors.positiveGreen,
      },
      GoalStatus.notAchieved => switch (interpretation) {
        'negative' => LogbookColors.positiveGreen,
        'neutral' => LogbookColors.aqua,
        _ => LogbookColors.coral,
      },
      null => null,
    };
  }

  String _formatCustomItemValue(
    LogItemConfig item,
    DailyProtocolLog? log,
    AppLocalizations l10n,
  ) {
    if (log == null) return '';
    final val = log.customValues[item.id];
    if (val == null) return '';
    switch (item.type) {
      case LogItemType.scale:
        return '$val';
      case LogItemType.toggle:
        return _symbolForGoalStatus(val);
      case LogItemType.number:
        return item.formatNumberValue(val);
      case LogItemType.text:
      case LogItemType.entityGroup:
        return '';
    }
  }

  _MatrixMetricRow _customMatrixRow(
    LogItemConfig custom,
    AppLocalizations l10n,
  ) => _MatrixMetricRow(
    title: custom.localizedTitle(l10n),
    valueForLog: (log) => _formatCustomItemValue(custom, log, l10n),
    colorForLog: custom.type == LogItemType.toggle
        ? (log) => _colorForGoalStatus(
            log?.customValues[custom.id],
            interpretation: custom.interpretation,
          )
        : null,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final days = l10n.matrixWeekdaysFor(
      weekStartDay: widget.selectedMonday.weekday,
    );
    final monday = widget.selectedMonday;
    final defaultIds = LogItemConfig.defaultLayout().map((d) => d.id).toSet();

    final goalRows = <_MatrixMetricRow>[
      _MatrixMetricRow(
        title: l10n.dailyGoalAchievedLabel,
        valueForLog: (log) => switch (log?.effectiveDailyGoalStatus) {
          GoalStatus.achieved => '✓',
          GoalStatus.partial => '~',
          GoalStatus.notAchieved => '✗',
          null => '',
        },
        colorForLog: (log) => switch (log?.effectiveDailyGoalStatus) {
          GoalStatus.achieved => LogbookColors.positiveGreen,
          GoalStatus.partial => LogbookColors.amber,
          GoalStatus.notAchieved => LogbookColors.coral,
          null => null,
        },
      ),
    ];

    final whatHappenedRows = <_MatrixMetricRow>[
      for (final custom in _activeCustomItemsForSection('whatHappened'))
        _customMatrixRow(custom, l10n),
    ];

    final symptomRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'symptoms',
    )) {
      switch (item.id) {
        case 'distress':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.distressLabel,
              valueForLog: (log) =>
                  log?.distress == null ? '' : '${log!.distress}',
            ),
          );
        case 'self_compassion':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.selfCompassionLabel,
              valueForLog: (log) =>
                  log?.selfCompassion == null ? '' : '${log!.selfCompassion}',
            ),
          );
        case 'suicidal_ideation':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.suicidalIdeationLabel,
              valueForLog: (log) => log?.suicidalIdeation == null
                  ? ''
                  : '${log!.suicidalIdeation}',
            ),
          );
        case 'dissociation':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.dissociationLabel,
              valueForLog: (log) =>
                  log?.dissociation == null ? '' : '${log!.dissociation}',
            ),
          );
        case 'sleep_quality':
          symptomRows.add(
            _MatrixMetricRow(
              title: l10n.sleepQualityLabel,
              valueForLog: (log) =>
                  log?.sleepQuality == null ? '' : '${log!.sleepQuality}',
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            symptomRows.add(_customMatrixRow(item, l10n));
          }
      }
    }

    final newWaysRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'newWays',
    )) {
      switch (item.id) {
        case 'new_ways_group':
          for (final skill in widget.config.skills) {
            newWaysRows.add(
              _MatrixMetricRow(
                title: '$skill: ${l10n.thoughtOfIt}',
                valueForLog: (log) {
                  if (log == null) return '';
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['thought'] == null) return '';
                  return _symbolForGoalStatus(data['thought']);
                },
                colorForLog: (log) {
                  if (log == null) return null;
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['thought'] == null) return null;
                  return _colorForGoalStatus(data['thought']);
                },
              ),
            );
            newWaysRows.add(
              _MatrixMetricRow(
                title: '$skill: ${l10n.triedIt}',
                valueForLog: (log) {
                  if (log == null) return '';
                  final data = log.newWaysData[skill];
                  if (data is! Map || data['tried'] == null) return '';
                  return '${data['tried']}';
                },
              ),
            );
          }
        case 'skills_applied':
          newWaysRows.add(
            _MatrixMetricRow(
              title: l10n.skillsAppliedLabel,
              valueForLog: (log) =>
                  log?.skillsApplied == null ? '' : '${log!.skillsApplied}',
            ),
          );
        case 'therapy_trust':
          newWaysRows.add(
            _MatrixMetricRow(
              title: l10n.therapyTrustLabel,
              valueForLog: (log) =>
                  log?.therapyTrust == null ? '' : '${log!.therapyTrust}',
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            newWaysRows.add(_customMatrixRow(item, l10n));
          }
      }
    }

    final problemRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'problemBehavior',
    )) {
      if (item.id == 'problem_behaviors_group') {
        for (final behavior in widget.config.targetBehaviors) {
          problemRows.add(
            _MatrixMetricRow(
              title: '$behavior: ${l10n.urgeLabel}',
              valueForLog: (log) {
                if (log == null) return '';
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['urge'] == null) return '';
                return '${data['urge']}';
              },
            ),
          );
          problemRows.add(
            _MatrixMetricRow(
              title: '$behavior: ${l10n.actionTakenLabel}',
              valueForLog: (log) {
                if (log == null) return '';
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['action'] == null) return '';
                return _symbolForGoalStatus(data['action']);
              },
              colorForLog: (log) {
                if (log == null) return null;
                final data = log.problemBehaviorsData[behavior];
                if (data is! Map || data['action'] == null) return null;
                return _colorForGoalStatus(
                  data['action'],
                  interpretation: 'negative',
                );
              },
            ),
          );
        }
      } else if (item.type != LogItemType.text &&
          !defaultIds.contains(item.id)) {
        problemRows.add(_customMatrixRow(item, l10n));
      }
    }

    final dailyRows = <_MatrixMetricRow>[];
    for (final item in widget.config.layoutItems.where(
      (i) => !i.archived && i.enabled && i.section == 'dailyProtocol',
    )) {
      switch (item.id) {
        case 'pleasant_activities':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.pleasantActivitiesLabel,
              valueForLog: (log) => log?.pleasantActivities == null
                  ? ''
                  : '${log!.pleasantActivities}',
            ),
          );
        case 'exercise':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.exerciseLabel,
              valueForLog: (log) =>
                  log?.exercise == null ? '' : '${log!.exercise}',
              colorForLog: (log) =>
                  log != null && log.exercise == 6 ? LogbookColors.amber : null,
            ),
          );
        case 'therapy_tasks':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.therapyTasksLabel,
              valueForLog: (log) =>
                  _symbolForGoalStatus(log?.effectiveTherapyTasksStatus),
              colorForLog: (log) =>
                  _colorForGoalStatus(log?.effectiveTherapyTasksStatus),
            ),
          );
        case 'fluid_intake':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.fluidIntakeLabel,
              valueForLog: (log) =>
                  log == null ||
                      (log.fluidIntakeMl <= 0 &&
                          log.customValues['_fluid_set'] != true)
                  ? ''
                  : '${log.fluidIntakeMl} ml',
            ),
          );
        case 'menstruation':
          dailyRows.add(
            _MatrixMetricRow(
              title: l10n.menstruationLabel,
              valueForLog: (log) => log?.menstruation == null
                  ? ''
                  : (log!.menstruation! ? '✓' : '✗'),
            ),
          );
        default:
          if (item.type != LogItemType.text && !defaultIds.contains(item.id)) {
            dailyRows.add(_customMatrixRow(item, l10n));
          }
      }
    }

    final nonEmptySections = [
      goalRows,
      whatHappenedRows,
      symptomRows,
      newWaysRows,
      problemRows,
      dailyRows,
    ].where((s) => s.isNotEmpty).toList();

    final rows = <_MatrixMetricRow>[];
    for (var s = 0; s < nonEmptySections.length; s++) {
      if (s > 0) rows.add(const _MatrixMetricRow.gap());
      rows.addAll(nonEmptySections[s]);
    }

    return LayoutBuilder(
      key: const Key('review_weekly_matrix'),
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 360.0;
        final leftColWidth = (availableWidth * 0.46).clamp(110.0, 220.0);
        const minDayColWidth = 52.0;
        final daysTotalWidth = math.max(
          availableWidth - leftColWidth,
          minDayColWidth * 7,
        );
        final dayColWidth = daysTotalWidth / 7;
        const headerHeight = 40.0;
        const rowHeight = 40.0;
        const gapHeight = 14.0;

        final dividerBorder = BorderSide(
          color: LogbookColors.panelLight.withValues(alpha: 0.45),
          width: 0.7,
        );
        final columnDividerBorder = BorderSide(
          color: LogbookColors.panelLight.withValues(alpha: 0.7),
          width: 0.9,
        );

        Widget buildDayHeaderCell(int index) {
          final dayDate = monday.add(Duration(days: index));
          return SizedBox(
            width: dayColWidth,
            height: headerHeight,
            child: Center(
              child: Text(
                '${days[index]}\n${dayDate.day.toString().padLeft(2, '0')}.${dayDate.month.toString().padLeft(2, '0')}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textTiny,
                ),
              ),
            ),
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: leftColWidth,
                  height: headerHeight,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: LogbookColors.panelLight,
                    border: Border(right: columnDividerBorder),
                  ),
                  child: Text(
                    l10n.matrixMetric,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _matrixHeaderHController,
                    scrollDirection: Axis.horizontal,
                    physics: const ClampingScrollPhysics(),
                    child: Container(
                      width: daysTotalWidth,
                      height: headerHeight,
                      color: LogbookColors.panelLight,
                      child: Row(
                        children: List.generate(7, buildDayHeaderCell),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: SingleChildScrollView(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: leftColWidth,
                      child: Column(
                        children: rows.map((row) {
                          if (row.isGap) {
                            return Container(
                              width: leftColWidth,
                              height: gapHeight,
                              color: LogbookColors.panel.withValues(alpha: 0.55),
                            );
                          }
                          return Container(
                            width: leftColWidth,
                            height: rowHeight,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: dividerBorder,
                                right: columnDividerBorder,
                              ),
                            ),
                            child: Text(
                              row.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: LogbookFontSizes.textSmall,
                                height: 1.15,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _matrixBodyHController,
                        scrollDirection: Axis.horizontal,
                        physics: const ClampingScrollPhysics(),
                        child: SizedBox(
                          width: daysTotalWidth,
                          child: Column(
                            children: rows.map((row) {
                              if (row.isGap) {
                                return Container(
                                  width: daysTotalWidth,
                                  height: gapHeight,
                                  color: LogbookColors.panel.withValues(
                                    alpha: 0.55,
                                  ),
                                );
                              }
                              return Container(
                                width: daysTotalWidth,
                                height: rowHeight,
                                decoration: BoxDecoration(
                                  border: Border(bottom: dividerBorder),
                                ),
                                child: Row(
                                  children: List.generate(7, (index) {
                                    final dayDate = monday.add(
                                      Duration(days: index),
                                    );
                                    final k = dayKeyFromDate(dayDate);
                                    final log = widget.logs[k];
                                    final val = row.valueForLog(log);
                                    final color = row.colorForLog?.call(log);
                                    return SizedBox(
                                      width: dayColWidth,
                                      height: rowHeight,
                                      child: Center(
                                        child: Text(
                                          val,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize:
                                                LogbookFontSizes.textSmall,
                                            color: color ?? LogbookColors.mint,
                                            fontWeight: color != null
                                                ? FontWeight.w700
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MatrixMetricRow {
  const _MatrixMetricRow({
    required this.title,
    required this.valueForLog,
    this.colorForLog,
  }) : isGap = false;

  const _MatrixMetricRow.gap()
    : isGap = true,
      title = '',
      valueForLog = _emptyValue,
      colorForLog = null;

  static String _emptyValue(DailyProtocolLog? _) => '';

  final bool isGap;
  final String title;
  final String Function(DailyProtocolLog? log) valueForLog;
  final Color? Function(DailyProtocolLog? log)? colorForLog;
}
