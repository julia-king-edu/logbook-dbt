import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/dissociation_entry.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../crisis/emergency_skill_kit.dart';
import '../notifications/local_check_in_service.dart';
import '../shared/day_selector.dart';
import '../shared/tab_notification_card.dart';
import '../shared/tab_settings_card.dart';
import 'widgets/crisis_point_card.dart';
import 'widgets/curve_control_bar.dart';
import 'widgets/dissociation_point_card.dart';
import 'widgets/tension_curve_painter.dart';

/// Returns the cycle-relative minute floored to the most recent slot boundary
/// for [time] (never rounding up to the next slot).
int floorCycleMinuteForTime(
  DateTime time, {
  required int dayStartHour,
  required int intervalMinutes,
}) {
  final h = (time.hour - dayStartHour + 24) % 24;
  final raw = h * 60 + time.minute;
  final maxMinute = 1440 - intervalMinutes;
  return ((raw ~/ intervalMinutes) * intervalMinutes).clamp(0, maxMinute);
}

/// Interactive 24-hour tension curve (*Spannungskurve*) screen with two-step
/// tap placement, drag crosshair preview, and deferred chain analysis prompts.
class TensionCurveScreen extends StatefulWidget {
  const TensionCurveScreen({
    super.key,
    required this.config,
    required this.database,
    required this.date,
    required this.onDateChanged,
    this.isActive = true,
    this.closeSettingsSignal,
    this.settingsBuilder,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;
  final bool isActive;
  final Listenable? closeSettingsSignal;
  final Widget Function(bool expanded, VoidCallback onClose)? settingsBuilder;

  @override
  State<TensionCurveScreen> createState() => _TensionCurveScreenState();
}

class _TensionCurveScreenState extends State<TensionCurveScreen>
    with TabInlineSettingsMixin<TensionCurveScreen> {
  final List<TensionPoint> points = [];
  final List<DissociationEntry> dissociationEntries = [];
  final Map<String, CrisisAnalysis> crisisAnalyses = {};
  final Set<int> safetyShownHours = {};
  final ScrollController _curveScrollController = ScrollController();
  bool _didInitialCenter = false;
  late int _selectedMinute;
  int? _previewMinute;
  int? _previewTension;
  bool _canToggleLock = false;
  bool _isLocked = false;
  late int _lastLoadedStartHour = widget.config.cycle.startHour;
  late int _lastIntervalMinutes = widget.config.curveIntervalMinutes;

  int get _intervalMinutes => widget.config.curveIntervalMinutes;
  int get _slotCount => 1440 ~/ _intervalMinutes;
  int get _maxMinute => 1440 - _intervalMinutes;

  int _snapMinute(int minute) =>
      ((minute / _intervalMinutes).round() * _intervalMinutes)
          .clamp(0, _maxMinute);

  int get _currentCycleMinute => floorCycleMinuteForTime(
        DateTime.now(),
        dayStartHour: widget.config.cycle.startHour,
        intervalMinutes: _intervalMinutes,
      );

  @override
  bool get isTabActive => widget.isActive;

  @override
  Listenable? get closeSettingsSignal => widget.closeSettingsSignal;

  @override
  void initState() {
    super.initState();
    _selectedMinute = _currentCycleMinute;
    _loadData(resetLock: true);
    WidgetsBinding.instance.addPostFrameCallback((_) => _centerPlot());
  }

  @override
  void dispose() {
    _curveScrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant TensionCurveScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.date != widget.date ||
        _lastLoadedStartHour != widget.config.cycle.startHour) {
      _lastLoadedStartHour = widget.config.cycle.startHour;
      _selectedMinute = _currentCycleMinute;
      _previewMinute = null;
      _previewTension = null;
      _loadData(resetLock: true);
    }
    if (_lastIntervalMinutes != widget.config.curveIntervalMinutes) {
      _lastIntervalMinutes = widget.config.curveIntervalMinutes;
      _selectedMinute = _snapMinute(_selectedMinute);
      _previewMinute = null;
      _previewTension = null;
    }
    if (oldWidget.config.curveLockMode != widget.config.curveLockMode) {
      _resetLockState();
    }
    if (!oldWidget.isActive && widget.isActive) {
      _loadData(resetLock: true);
      WidgetsBinding.instance.addPostFrameCallback((_) => _centerPlot());
    }
  }

  Future<void> _loadData({bool resetLock = false}) async {
    final requestedDayKey = _dayKey;
    final dayStartHour = widget.config.cycle.startHour;
    final saved = await widget.database.loadTensionPoints(
      requestedDayKey,
      dayStartHour: dayStartHour,
    );
    final savedDissociation = await widget.database.loadDissociationEntriesForDay(
      requestedDayKey,
      dayStartHour: dayStartHour,
    );
    final allAnalyses = await widget.database.loadCrisisAnalyses(
      dayStartHour: dayStartHour,
    );
    if (!mounted || requestedDayKey != _dayKey) return;
    setState(() {
      points
        ..clear()
        ..addAll(saved);
      dissociationEntries
        ..clear()
        ..addAll(savedDissociation);
      crisisAnalyses.clear();
      for (final a in allAnalyses) {
        if (a.dayKey == requestedDayKey) {
          crisisAnalyses['${a.dayKey}-${a.hour}'] = a;
        }
      }
      safetyShownHours.clear();
      if (resetLock) {
        _resetLockState();
      }
    });
  }

  void _centerPlot() {
    if (!_curveScrollController.hasClients) return;
    final position = _curveScrollController.position;
    final maxScroll = position.maxScrollExtent;
    if (maxScroll > 0) {
      _curveScrollController.jumpTo(maxScroll / 2);
    }
  }

  int _minuteFromOffset(Offset localPosition, Size size) {
    final raw = (localPosition.dx / size.width * 1440).round();
    final snapped = ((raw / _intervalMinutes).round() * _intervalMinutes);
    return snapped.clamp(0, _maxMinute);
  }

  int _tensionFromOffset(Offset localPosition, Size size) =>
      (10 - localPosition.dy / size.height * 9).round().clamp(1, 10);

  int _dissCycleMinute(DissociationEntry e, int dayStartHour) {
    final h = (e.occurredAt.hour - dayStartHour + 24) % 24;
    return h * 60 + e.occurredAt.minute;
  }

  void _setPointForMinute(int minuteOfCycle, int tension) {
    if (_isLocked) return;
    final dayStartHour = widget.config.cycle.startHour;
    final hour = minuteOfCycle ~/ 60;
    final minute = minuteOfCycle % 60;
    final occurredAt = dateFromDayKey(_dayKey).add(
      Duration(hours: dayStartHour + hour, minutes: minute),
    );
    final point = TensionPoint(
      hour: hour,
      tension: tension,
      loggedAt: DateTime.now(),
      occurredAt: occurredAt,
    );
    final existingDiss = dissociationEntries
        .where((e) => _dissCycleMinute(e, dayStartHour) == minuteOfCycle)
        .firstOrNull;
    setState(() {
      _selectedMinute = minuteOfCycle;
      _previewMinute = null;
      _previewTension = null;
      points.removeWhere(
        (existing) => existing.cycleMinute(dayStartHour) == minuteOfCycle,
      );
      points.add(point);
      if (tension < 7) {
        dissociationEntries.removeWhere(
          (e) => _dissCycleMinute(e, dayStartHour) == minuteOfCycle,
        );
      } else if (existingDiss != null && existingDiss.intensity != tension) {
        final idx = dissociationEntries.indexWhere(
          (e) => _dissCycleMinute(e, dayStartHour) == minuteOfCycle,
        );
        if (idx != -1) {
          dissociationEntries[idx] =
              existingDiss.copyWith(intensity: tension);
        }
      }
    });
    widget.database.saveTensionPoint(
      _dayKey,
      point,
      dayStartHour: dayStartHour,
    );
    if (tension < 7 && existingDiss != null) {
      widget.database.deactivateDissociationPoint(
        _dayKey,
        hour,
        dayStartHour: dayStartHour,
        minute: minute,
      );
    } else if (tension >= 7 &&
        existingDiss != null &&
        existingDiss.intensity != tension) {
      widget.database.saveDissociationEntry(
        existingDiss.copyWith(intensity: tension),
      );
    }
    final isRecent = _isRecentCrisisPoint(point);
    if (tension >= 7 && isRecent && safetyShownHours.add(minuteOfCycle)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          showEmergencySkillKit(
            context,
            showContacts: widget.config.showCrisisContacts,
            config: widget.config,
            database: widget.database,
            reason: l10n.tensionCrisisRecorded(
              tension,
              _minuteLabel(minuteOfCycle),
            ),
          );
        }
      });
    }
  }

  void _deletePointForMinute(int minuteOfCycle) {
    if (_isLocked) return;
    final dayStartHour = widget.config.cycle.startHour;
    final hour = minuteOfCycle ~/ 60;
    final minute = minuteOfCycle % 60;
    final removed = points
        .where((point) => point.cycleMinute(dayStartHour) == minuteOfCycle)
        .toList();
    final hasDiss = dissociationEntries.any(
      (e) => _dissCycleMinute(e, dayStartHour) == minuteOfCycle,
    );
    if (removed.isEmpty && !hasDiss) return;
    setState(() {
      points.removeWhere(
        (point) => point.cycleMinute(dayStartHour) == minuteOfCycle,
      );
      dissociationEntries.removeWhere(
        (e) => _dissCycleMinute(e, dayStartHour) == minuteOfCycle,
      );
    });
    if (removed.isNotEmpty) {
      widget.database.deleteTensionPoint(
        _dayKey,
        hour,
        dayStartHour: dayStartHour,
        minute: minute,
      );
    }
    if (hasDiss) {
      widget.database.deactivateDissociationPoint(
        _dayKey,
        hour,
        dayStartHour: dayStartHour,
        minute: minute,
      );
    }
  }

  int get _currentCycleHour =>
      (DateTime.now().hour - widget.config.cycle.startHour + 24) % 24;

  bool get _isViewingToday {
    final today = currentCycleDate(widget.config.cycle.startHour);
    return widget.date.year == today.year &&
        widget.date.month == today.month &&
        widget.date.day == today.day;
  }

  void _resetLockState() {
    final hasAnyEntry = points.isNotEmpty;
    final defaultLocked = _isViewingToday
        ? false
        : switch (widget.config.curveLockMode) {
            LogbookConfig.curveLockAllOff => false,
            LogbookConfig.curveLockAllOn => true,
            _ => hasAnyEntry,
          };
    _canToggleLock = defaultLocked;
    _isLocked = defaultLocked;
    _previewMinute = null;
    _previewTension = null;
  }

  void _selectMinute(int minuteOfCycle, double chartWidth) {
    final next = _snapMinute(minuteOfCycle);
    setState(() => _selectedMinute = next);
    if (_curveScrollController.hasClients) {
      final pos = _curveScrollController.position;
      final targetX = chartWidth * next / 1440;
      final viewport = pos.viewportDimension;
      final minVisible = pos.pixels + 28;
      final maxVisible = pos.pixels + viewport - 28;
      if (targetX < minVisible) {
        _curveScrollController.animateTo(
          (targetX - viewport * 0.25).clamp(0.0, pos.maxScrollExtent),
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        );
      } else if (targetX > maxVisible) {
        _curveScrollController.animateTo(
          (targetX - viewport * 0.75).clamp(0.0, pos.maxScrollExtent),
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        );
      }
    }
  }

  void _stepSelectedMinute(int delta, double chartWidth) {
    final next = (_selectedMinute + delta * _intervalMinutes).clamp(0, _maxMinute);
    if (next == _selectedMinute) return;
    _selectMinute(next, chartWidth);
  }

  void addPoint(Offset localPosition, Size size) {
    if (_isLocked) return;
    final minute = _minuteFromOffset(localPosition, size);
    final tension = _tensionFromOffset(localPosition, size);
    _setPointForMinute(minute, tension);
  }

  bool _isRecentCrisisPoint(TensionPoint point) {
    final now = DateTime.now();
    final cycleStart = DateTime(
      widget.date.year,
      widget.date.month,
      widget.date.day,
      widget.config.cycle.startHour,
    );
    final pointTime =
        point.occurredAt ?? cycleStart.add(Duration(hours: point.hour));
    final age = now.difference(pointTime);
    return !age.isNegative &&
        age.inMinutes <= widget.config.crisisPopupWindowMinutes;
  }

  String _minuteLabel(int minuteOfCycle) {
    final totalMinutes = widget.config.cycle.startHour * 60 + minuteOfCycle;
    final actualHour = (totalMinutes ~/ 60) % 24;
    final actualMinute = totalMinutes % 60;
    return '${actualHour.toString().padLeft(2, '0')}:${actualMinute.toString().padLeft(2, '0')}';
  }

  int get _dayKey => dayKeyFromDate(widget.date);

  String _crisisKey(TensionPoint point) {
    final dayStartHour = widget.config.cycle.startHour;
    final min = point.cycleMinute(dayStartHour) % 60;
    if (min == 0) return '$_dayKey-${point.hour}';
    return '$_dayKey-${point.hour}:${min.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final highTension = points.any((point) => point.tension >= 7);
    final dayStartHour = widget.config.cycle.startHour;
    final crisisPoints = [...points.where((point) => point.tension >= 7)]
      ..sort(
        (a, b) => a
            .cycleMinute(dayStartHour)
            .compareTo(b.cycleMinute(dayStartHour)),
      );

    final showDiss = widget.config.showDissociationDiary;
    final dissByMinute = showDiss
        ? {
            for (final e in dissociationEntries)
              _dissCycleMinute(e, dayStartHour): e,
          }
        : const <int, DissociationEntry>{};
    final crisisStatusesByMinute = <int, CrisisPointStatus>{
      for (final point in crisisPoints)
        point.cycleMinute(dayStartHour): () {
          final cm = point.cycleMinute(dayStartHour);
          if (dissByMinute.containsKey(cm)) {
            return CrisisPointStatus.dissociation;
          }
          final analysis = crisisAnalyses[_crisisKey(point)];
          final hasAnswers = analysis != null &&
              analysis.answers.any((ans) => ans.trim().isNotEmpty);
          return hasAnswers
              ? CrisisPointStatus.general
              : CrisisPointStatus.unanalyzed;
        }(),
    };

    final crisisStatuses = <int, CrisisPointStatus>{
      for (final point in crisisPoints)
        point.hour: crisisStatusesByMinute[point.cycleMinute(dayStartHour)] ??
            CrisisPointStatus.unanalyzed,
    };

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        DaySelector(
          date: widget.date,
          onChanged: widget.onDateChanged,
          dayStartHour: widget.config.cycle.startHour,
          onOpenSettings: toggleInlineSettings,
          settingsExpanded: showInlineSettings,
          isLocked: _isLocked,
          canToggleLock: _canToggleLock,
          onToggleLock: () {
            setState(() {
              _isLocked = !_isLocked;
              _previewMinute = null;
              _previewTension = null;
            });
          },
        ),
        TabNotificationCard(
          expanded: showInlineSettings,
          subtitle: l10n.curveNotificationsSubtitle,
          times: widget.config.curveReminderTimes,
          defaultTime: const TimeOfDay(hour: 10, minute: 0),
          onSaveAndSchedule: (updated) async {
            setState(() => widget.config.curveReminderTimes = updated);
            await widget.database.saveConfig(widget.config);
            await LocalCheckInService.instance.initialize();
            return LocalCheckInService.instance
                .scheduleCurveReminders(updated, l10n: l10n);
          },
        ),
        if (widget.settingsBuilder != null)
          widget.settingsBuilder!(
            showInlineSettings,
            closeInlineSettings,
          ),
        if (!showInlineSettings) ...[
          const SizedBox(height: LogbookGaps.section),
        Container(
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(
              color: LogbookColors.panelLight,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    l10n.tensionLabel,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textLarge,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    l10n.pointsCount(points.length),
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: LogbookGaps.medium),
              LayoutBuilder(
                builder: (context, constraints) {
                  const double curveHeight = 260.0;
                  final slotWidthMin = _intervalMinutes == 30 ? 22.0 : 26.0;
                  final chartWidth = math.max(
                    constraints.maxWidth - 32,
                    _slotCount * slotWidthMin,
                  );
                  final hourWidth = chartWidth / 24;

                  if (!_didInitialCenter) {
                    _didInitialCenter = true;
                    WidgetsBinding.instance.addPostFrameCallback(
                      (_) => _centerPlot(),
                    );
                  }

                  final tensionYAxis = SizedBox(
                    width: 24,
                    height: curveHeight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        10,
                        (index) => Text(
                          '${10 - index}',
                          style: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textTiny,
                          ),
                        ),
                      ),
                    ),
                  );

                  final tensionPlotStack = SizedBox(
                    width: chartWidth,
                    height: curveHeight,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: TensionCurvePainter(
                              points: points,
                              showTensionDotNumbers:
                                  widget.config.showTensionDotNumbers,
                              crisisStatuses: crisisStatuses,
                              crisisStatusesByMinute: crisisStatusesByMinute,
                              dayStartHour: dayStartHour,
                              intervalMinutes: _intervalMinutes,
                              selectedHour:
                                  _isLocked ? null : (_selectedMinute ~/ 60),
                              selectedMinute:
                                  _isLocked ? null : _selectedMinute,
                              previewHour: _previewMinute != null
                                  ? (_previewMinute! ~/ 60)
                                  : null,
                              previewMinute: _previewMinute,
                              previewTension: _previewTension,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: GestureDetector(
                                            behavior: HitTestBehavior.opaque,
                                            onTapDown: _isLocked
                                                ? null
                                                : (details) {
                                                    final size = Size(
                                                      chartWidth,
                                                      curveHeight,
                                                    );
                                                    final tappedMinute =
                                                        _minuteFromOffset(
                                                      details.localPosition,
                                                      size,
                                                    );
                                                    final tappedTension =
                                                        _tensionFromOffset(
                                                      details.localPosition,
                                                      size,
                                                    );
                                                    final existing = points
                                                        .where(
                                                          (p) =>
                                                              p.cycleMinute(
                                                                dayStartHour,
                                                              ) ==
                                                              tappedMinute,
                                                        )
                                                        .firstOrNull;
                                                    setState(() {
                                                      if (tappedMinute ==
                                                              _selectedMinute &&
                                                          !(existing != null &&
                                                              existing.tension ==
                                                                  tappedTension)) {
                                                        _previewMinute =
                                                            tappedMinute;
                                                        _previewTension =
                                                            tappedTension;
                                                      } else {
                                                        _previewMinute = null;
                                                        _previewTension = null;
                                                      }
                                                    });
                                                  },
                                            onTapUp: (details) {
                                              final size = Size(
                                                chartWidth,
                                                curveHeight,
                                              );
                                              final tappedMinute =
                                                  _minuteFromOffset(
                                                details.localPosition,
                                                size,
                                              );
                                              if (!_isLocked &&
                                                  tappedMinute ==
                                                      _selectedMinute) {
                                                final tappedTension =
                                                    _tensionFromOffset(
                                                  details.localPosition,
                                                  size,
                                                );
                                                final existing = points
                                                    .where(
                                                      (p) =>
                                                          p.cycleMinute(
                                                            dayStartHour,
                                                          ) ==
                                                          tappedMinute,
                                                    )
                                                    .firstOrNull;
                                                if (existing != null &&
                                                    existing.tension ==
                                                        tappedTension) {
                                                  _deletePointForMinute(
                                                    tappedMinute,
                                                  );
                                                } else {
                                                  addPoint(
                                                    details.localPosition,
                                                    size,
                                                  );
                                                }
                                              } else {
                                                setState(() {
                                                  _selectedMinute =
                                                      tappedMinute;
                                                  _previewMinute = null;
                                                  _previewTension = null;
                                                });
                                              }
                                            },
                                            onTapCancel: () {
                                              setState(() {
                                                _previewMinute = null;
                                                _previewTension = null;
                                              });
                                            },
                                            onVerticalDragStart: _isLocked
                                                ? null
                                                : (details) {
                                                    final size = Size(
                                                      chartWidth,
                                                      curveHeight,
                                                    );
                                                    setState(() {
                                                      _previewMinute =
                                                          _minuteFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                      _previewTension =
                                                          _tensionFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                    });
                                                  },
                                            onVerticalDragUpdate: _isLocked
                                                ? null
                                                : (details) {
                                                    final size = Size(
                                                      chartWidth,
                                                      curveHeight,
                                                    );
                                                    setState(() {
                                                      _previewTension =
                                                          _tensionFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                    });
                                                  },
                                            onVerticalDragEnd: _isLocked
                                                ? null
                                                : (_) {
                                                    if (_previewMinute !=
                                                            null &&
                                                        _previewTension !=
                                                            null) {
                                                      _setPointForMinute(
                                                        _previewMinute!,
                                                        _previewTension!,
                                                      );
                                                    }
                                                  },
                                            onVerticalDragCancel: _isLocked
                                                ? null
                                                : () {
                                                    setState(() {
                                                      _previewMinute = null;
                                                      _previewTension = null;
                                                    });
                                                  },
                                            onLongPressStart: _isLocked
                                                ? null
                                                : (details) {
                                                    final size = Size(
                                                      chartWidth,
                                                      curveHeight,
                                                    );
                                                    setState(() {
                                                      _previewMinute =
                                                          _minuteFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                      _previewTension =
                                                          _tensionFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                    });
                                                  },
                                            onLongPressMoveUpdate: _isLocked
                                                ? null
                                                : (details) {
                                                    final size = Size(
                                                      chartWidth,
                                                      curveHeight,
                                                    );
                                                    setState(() {
                                                      _previewMinute =
                                                          _minuteFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                      _previewTension =
                                                          _tensionFromOffset(
                                                        details.localPosition,
                                                        size,
                                                      );
                                                    });
                                                  },
                                            onLongPressEnd: _isLocked
                                                ? null
                                                : (_) {
                                                    if (_previewMinute !=
                                                            null &&
                                                        _previewTension !=
                                                            null) {
                                                      _setPointForMinute(
                                                        _previewMinute!,
                                                        _previewTension!,
                                                      );
                                                    }
                                                  },
                                            child: const SizedBox.expand(),
                                          ),
                                        ),
                                          if (_previewMinute != null &&
                                              _previewTension != null)
                                            Positioned(
                                              left: (chartWidth *
                                                          _previewMinute! /
                                                          1440 -
                                                      42)
                                                  .clamp(4.0, chartWidth - 88.0),
                                              top: 8,
                                            child: IgnorePointer(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: LogbookColors.ink
                                                      .withValues(alpha: .92),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        LogbookRadii.small,
                                                      ),
                                                  border: Border.all(
                                                    color: _previewTension! >= 7
                                                        ? LogbookColors.coral
                                                        : LogbookColors.aqua,
                                                  ),
                                                ),
                                                child: Text(
                                                  '${_minuteLabel(_previewMinute!)} · $_previewTension/10',
                                                  style: TextStyle(
                                                    color: _previewTension! >= 7
                                                        ? LogbookColors.coral
                                                        : LogbookColors.mint,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: LogbookFontSizes
                                                        .textTiny,
                                                  ),
                                                ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    );

                    final xTicks = SizedBox(
                      width: chartWidth,
                      height: 42,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: List.generate(
                          13,
                          (index) => Positioned(
                            left: index * hourWidth * 2 - hourWidth,
                            width: hourWidth * 2,
                            top: 0,
                            child: Transform.translate(
                              offset: const Offset(-8, 0),
                              child: Transform.rotate(
                                angle: -math.pi / 4,
                                alignment: Alignment.topCenter,
                                child: GestureDetector(
                                  onTap: () =>
                                      _selectMinute(index * 120, chartWidth),
                                  child: Text(
                                    _minuteLabel(index * 120),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: _selectedMinute == index * 120
                                          ? LogbookColors.aqua
                                          : LogbookColors.muted,
                                      fontWeight: _selectedMinute == index * 120
                                          ? FontWeight.w700
                                          : FontWeight.normal,
                                      fontSize: LogbookFontSizes.textTiny,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );

                    return Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            tensionYAxis,
                            const SizedBox(width: LogbookGaps.small),
                            Expanded(
                              child: SingleChildScrollView(
                                controller: _curveScrollController,
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  children: [
                                    tensionPlotStack,
                                    const SizedBox(height: LogbookGaps.large),
                                    xTicks,
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: LogbookGaps.small),
                        TensionCurveControlBar(
                          selectedHour: _selectedMinute ~/ 60,
                          hourLabel: _minuteLabel(_selectedMinute),
                          isViewingToday: _isViewingToday,
                          currentCycleHour: _currentCycleHour,
                          currentTension: points
                              .where(
                                (p) =>
                                    p.cycleMinute(dayStartHour) ==
                                    _selectedMinute,
                              )
                              .firstOrNull
                              ?.tension,
                          isLocked: _isLocked,
                          canStepLeft: _selectedMinute > 0,
                          canStepRight: _selectedMinute < _maxMinute,
                          showNowButton: _isViewingToday &&
                              _selectedMinute != _currentCycleMinute,
                          onStepHour: (delta) =>
                              _stepSelectedMinute(delta, chartWidth),
                          onSelectNow: () =>
                              _selectMinute(_currentCycleMinute, chartWidth),
                          onDeletePoint: () =>
                              _deletePointForMinute(_selectedMinute),
                          onSetPoint: (level) =>
                              _setPointForMinute(_selectedMinute, level),
                          currentCrisisStatus:
                              crisisStatusesByMinute[_selectedMinute],
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        const SizedBox(height: LogbookGaps.small),
        TensionCurveLegend(showDissociation: showDiss),
        if (_isViewingToday && crisisPoints.any(_isRecentCrisisPoint)) ...[
          const SizedBox(height: LogbookGaps.small),
          Container(
            padding: LogbookInsets.cardTight,
            decoration: BoxDecoration(
              color: LogbookColors.coral.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(
                color: LogbookColors.coral.withValues(alpha: .35),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.pause_circle_outline_rounded,
                  color: LogbookColors.coral,
                ),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    l10n.highTensionBanner,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.35,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => showEmergencySkillKit(
                    context,
                    showContacts: widget.config.showCrisisContacts,
                    config: widget.config,
                    database: widget.database,
                  ),
                  child: Text(
                    l10n.groundButton,
                    style: TextStyle(
                      color: LogbookColors.coral,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (highTension) ...[
          const SizedBox(height: LogbookGaps.small),
          for (final point in crisisPoints)
            if (crisisStatusesByMinute[point.cycleMinute(dayStartHour)] ==
                CrisisPointStatus.dissociation)
              DissociationPointCard(
                entry: dissByMinute[point.cycleMinute(dayStartHour)]!,
                hourLabel: _minuteLabel(point.cycleMinute(dayStartHour)),
                dayStartHour: widget.config.cycle.startHour,
                isLocked: _isLocked,
                database: widget.database,
                onReload: _loadData,
                crisisKey: _crisisKey(point),
                tension: point.tension,
                enableDissociationChoice: showDiss,
              )
            else
              TensionCrisisPointCard(
                point: point,
                analysis: crisisAnalyses[_crisisKey(point)],
                crisisKey: _crisisKey(point),
                dayKey: _dayKey,
                hourLabel: _minuteLabel(point.cycleMinute(dayStartHour)),
                isLocked: _isLocked,
                database: widget.database,
                onReload: _loadData,
                dayStartHour: widget.config.cycle.startHour,
                enableDissociationChoice: showDiss,
              ),
        ],
        ],
      ],
    );
  }
}
