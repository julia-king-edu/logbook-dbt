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
  late int _selectedHour;
  int? _previewHour;
  int? _previewTension;
  bool _canToggleLock = false;
  bool _isLocked = false;
  late int _lastLoadedStartHour = widget.config.cycle.startHour;

  @override
  bool get isTabActive => widget.isActive;

  @override
  Listenable? get closeSettingsSignal => widget.closeSettingsSignal;

  @override
  void initState() {
    super.initState();
    _selectedHour =
        (DateTime.now().hour - widget.config.cycle.startHour + 24) % 24;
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
      _selectedHour = _currentCycleHour;
      _previewHour = null;
      _previewTension = null;
      _loadData(resetLock: true);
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

  int _hourFromOffset(Offset localPosition, Size size) =>
      (localPosition.dx / size.width * 24).round().clamp(0, 23);

  int _tensionFromOffset(Offset localPosition, Size size) =>
      (10 - localPosition.dy / size.height * 9).round().clamp(1, 10);

  void _setPointForHour(int hour, int tension) {
    if (_isLocked) return;
    final dayStartHour = widget.config.cycle.startHour;
    final occurredAt = dateFromDayKey(_dayKey).add(
      Duration(hours: dayStartHour + hour),
    );
    final point = TensionPoint(
      hour: hour,
      tension: tension,
      loggedAt: DateTime.now(),
      occurredAt: occurredAt,
    );
    final existingDiss =
        dissociationEntries.where((e) => e.hour == hour).firstOrNull;
    setState(() {
      _selectedHour = hour;
      _previewHour = null;
      _previewTension = null;
      points.removeWhere((existing) => existing.hour == hour);
      points.add(point);
      if (tension < 7) {
        dissociationEntries.removeWhere((e) => e.hour == hour);
      } else if (existingDiss != null && existingDiss.intensity != tension) {
        final idx = dissociationEntries.indexWhere((e) => e.hour == hour);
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
      );
    } else if (tension >= 7 &&
        existingDiss != null &&
        existingDiss.intensity != tension) {
      widget.database.saveDissociationEntry(
        existingDiss.copyWith(intensity: tension),
      );
    }
    final isRecent = _isRecentCrisisPoint(point);
    if (tension >= 7 && isRecent && safetyShownHours.add(hour)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          showEmergencySkillKit(
            context,
            showContacts: widget.config.showCrisisContacts,
            config: widget.config,
            database: widget.database,
            reason: l10n.tensionCrisisRecorded(tension, _hourLabel(hour)),
          );
        }
      });
    }
  }

  void _deletePointForHour(int hour) {
    if (_isLocked) return;
    final dayStartHour = widget.config.cycle.startHour;
    final removed = points.where((point) => point.hour == hour).toList();
    final hasDiss = dissociationEntries.any((e) => e.hour == hour);
    if (removed.isEmpty && !hasDiss) return;
    setState(() {
      points.removeWhere((point) => point.hour == hour);
      dissociationEntries.removeWhere((e) => e.hour == hour);
    });
    if (removed.isNotEmpty) {
      widget.database.deleteTensionPoint(
        _dayKey,
        hour,
        dayStartHour: dayStartHour,
      );
    }
    if (hasDiss) {
      widget.database.deactivateDissociationPoint(
        _dayKey,
        hour,
        dayStartHour: dayStartHour,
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
    _previewHour = null;
    _previewTension = null;
  }

  void _selectHour(int hour, double chartWidth) {
    final next = hour.clamp(0, 23);
    setState(() => _selectedHour = next);
    if (_curveScrollController.hasClients) {
      final pos = _curveScrollController.position;
      final targetX = chartWidth * next / 24;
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

  void _stepSelectedHour(int delta, double chartWidth) {
    if ((_selectedHour + delta).clamp(0, 23) == _selectedHour) return;
    _selectHour(_selectedHour + delta, chartWidth);
  }

  void addPoint(Offset localPosition, Size size) {
    if (_isLocked) return;
    final hour = _hourFromOffset(localPosition, size);
    final tension = _tensionFromOffset(localPosition, size);
    _setPointForHour(hour, tension);
  }

  bool _isRecentCrisisPoint(TensionPoint point) {
    final now = DateTime.now();
    final cycleStart = DateTime(
      widget.date.year,
      widget.date.month,
      widget.date.day,
      widget.config.cycle.startHour,
    );
    final pointTime = cycleStart.add(Duration(hours: point.hour));
    final age = now.difference(pointTime);
    return !age.isNegative &&
        age.inMinutes <= widget.config.crisisPopupWindowMinutes;
  }

  void deletePoint(Offset localPosition, Size size) {
    if (_isLocked) return;
    final hour = (localPosition.dx / size.width * 24).round().clamp(0, 23);
    final removed = points.where((point) => point.hour == hour).toList();
    if (removed.isEmpty) return;
    setState(() => points.removeWhere((point) => point.hour == hour));
    widget.database.deleteTensionPoint(_dayKey, hour);
  }

  String _hourLabel(int hour) {
    final actualHour = (widget.config.cycle.startHour + hour) % 24;
    return '${actualHour.toString().padLeft(2, '0')}:00';
  }

  int get _dayKey => dayKeyFromDate(widget.date);

  String _crisisKey(TensionPoint point) => '$_dayKey-${point.hour}';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final highTension = points.any((point) => point.tension >= 7);
    final crisisPoints = [...points.where((point) => point.tension >= 7)]
      ..sort((a, b) => a.hour.compareTo(b.hour));

    final showDiss = widget.config.showDissociationDiary;
    final dissByHour = showDiss
        ? {for (final e in dissociationEntries) e.hour: e}
        : const <int, DissociationEntry>{};
    final crisisStatuses = <int, CrisisPointStatus>{
      for (final point in crisisPoints)
        point.hour: () {
          if (dissByHour.containsKey(point.hour)) {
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
              _previewHour = null;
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
                  final chartWidth = math.max(
                    constraints.maxWidth - 32,
                    24 * 26.0,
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
                              selectedHour: _isLocked ? null : _selectedHour,
                              previewHour: _previewHour,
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
                                                    final tappedHour =
                                                        _hourFromOffset(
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
                                                              p.hour ==
                                                              tappedHour,
                                                        )
                                                        .firstOrNull;
                                                    setState(() {
                                                      if (tappedHour ==
                                                              _selectedHour &&
                                                          !(existing != null &&
                                                              existing.tension ==
                                                                  tappedTension)) {
                                                        _previewHour =
                                                            tappedHour;
                                                        _previewTension =
                                                            tappedTension;
                                                      } else {
                                                        _previewHour = null;
                                                        _previewTension = null;
                                                      }
                                                    });
                                                  },
                                            onTapUp: (details) {
                                              final size = Size(
                                                chartWidth,
                                                curveHeight,
                                              );
                                              final tappedHour =
                                                  _hourFromOffset(
                                                details.localPosition,
                                                size,
                                              );
                                              if (!_isLocked &&
                                                  tappedHour == _selectedHour) {
                                                final tappedTension =
                                                    _tensionFromOffset(
                                                  details.localPosition,
                                                  size,
                                                );
                                                final existing = points
                                                    .where(
                                                      (p) =>
                                                          p.hour == tappedHour,
                                                    )
                                                    .firstOrNull;
                                                if (existing != null &&
                                                    existing.tension ==
                                                        tappedTension) {
                                                  _deletePointForHour(
                                                    tappedHour,
                                                  );
                                                } else {
                                                  addPoint(
                                                    details.localPosition,
                                                    size,
                                                  );
                                                }
                                              } else {
                                                setState(() {
                                                  _selectedHour = tappedHour;
                                                  _previewHour = null;
                                                  _previewTension = null;
                                                });
                                              }
                                            },
                                            onTapCancel: () {
                                              setState(() {
                                                _previewHour = null;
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
                                                      _previewHour =
                                                          _hourFromOffset(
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
                                                    if (_previewHour != null &&
                                                        _previewTension !=
                                                            null) {
                                                      _setPointForHour(
                                                        _previewHour!,
                                                        _previewTension!,
                                                      );
                                                    }
                                                  },
                                            onVerticalDragCancel: _isLocked
                                                ? null
                                                : () {
                                                    setState(() {
                                                      _previewHour = null;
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
                                                      _previewHour =
                                                          _hourFromOffset(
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
                                                      _previewHour =
                                                          _hourFromOffset(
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
                                                    if (_previewHour != null &&
                                                        _previewTension !=
                                                            null) {
                                                      _setPointForHour(
                                                        _previewHour!,
                                                        _previewTension!,
                                                      );
                                                    }
                                                  },
                                            child: const SizedBox.expand(),
                                          ),
                                        ),
                                          if (_previewHour != null &&
                                              _previewTension != null)
                                            Positioned(
                                              left: (chartWidth *
                                                          _previewHour! /
                                                          24 -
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
                                                  '${_hourLabel(_previewHour!)} · $_previewTension/10',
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
                                      _selectHour(index * 2, chartWidth),
                                  child: Text(
                                    _hourLabel(index * 2),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: _selectedHour == index * 2
                                          ? LogbookColors.aqua
                                          : LogbookColors.muted,
                                      fontWeight: _selectedHour == index * 2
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
                          selectedHour: _selectedHour,
                          hourLabel: _hourLabel(_selectedHour),
                          isViewingToday: _isViewingToday,
                          currentCycleHour: _currentCycleHour,
                          currentTension: points
                              .where((p) => p.hour == _selectedHour)
                              .firstOrNull
                              ?.tension,
                          isLocked: _isLocked,
                          onStepHour: (delta) =>
                              _stepSelectedHour(delta, chartWidth),
                          onSelectNow: () =>
                              _selectHour(_currentCycleHour, chartWidth),
                          onDeletePoint: () =>
                              _deletePointForHour(_selectedHour),
                          onSetPoint: (level) =>
                              _setPointForHour(_selectedHour, level),
                          currentCrisisStatus: crisisStatuses[_selectedHour],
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
            if (crisisStatuses[point.hour] == CrisisPointStatus.dissociation)
              DissociationPointCard(
                entry: dissByHour[point.hour]!,
                hourLabel: _hourLabel(point.hour),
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
                hourLabel: _hourLabel(point.hour),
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
