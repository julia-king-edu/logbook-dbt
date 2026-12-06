import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/tension_point.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../chain_analysis/deferred_chain_analysis_sheet.dart';
import '../crisis/emergency_skill_kit.dart';
import '../notifications/local_check_in_service.dart';
import '../shared/day_selector.dart';
import '../shared/tab_notification_card.dart';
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

class _TensionCurveScreenState extends State<TensionCurveScreen> {
  final List<TensionPoint> points = [];
  final Map<String, CrisisAnalysis> crisisAnalyses = {};
  final Set<int> safetyShownHours = {};
  final ScrollController _curveScrollController = ScrollController();
  bool _didInitialCenter = false;
  late int _selectedHour;
  int? _previewHour;
  int? _previewTension;
  bool _showSettings = false;
  bool _canToggleLock = false;
  bool _isLocked = false;
  late int _lastLoadedStartHour = widget.config.cycle.startHour;

  @override
  void initState() {
    super.initState();
    widget.closeSettingsSignal?.addListener(_handleCloseSettingsSignal);
    _selectedHour =
        (DateTime.now().hour - widget.config.cycle.startHour + 24) % 24;
    _loadData(resetLock: true);
    WidgetsBinding.instance.addPostFrameCallback((_) => _centerPlot());
  }

  void _handleCloseSettingsSignal() {
    if (widget.isActive && _showSettings && mounted) {
      setState(() => _showSettings = false);
    }
  }

  @override
  void dispose() {
    widget.closeSettingsSignal?.removeListener(_handleCloseSettingsSignal);
    _curveScrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant TensionCurveScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.closeSettingsSignal != widget.closeSettingsSignal) {
      oldWidget.closeSettingsSignal?.removeListener(_handleCloseSettingsSignal);
      widget.closeSettingsSignal?.addListener(_handleCloseSettingsSignal);
    }
    if (oldWidget.isActive && !widget.isActive && _showSettings) {
      _showSettings = false;
    }
    if (oldWidget.date != widget.date ||
        _lastLoadedStartHour != widget.config.cycle.startHour) {
      _lastLoadedStartHour = widget.config.cycle.startHour;
      _selectedHour = _currentCycleHour;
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
    final allAnalyses = await widget.database.loadCrisisAnalyses(
      dayStartHour: dayStartHour,
    );
    if (!mounted || requestedDayKey != _dayKey) return;
    setState(() {
      points
        ..clear()
        ..addAll(saved);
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
    setState(() {
      _selectedHour = hour;
      _previewHour = null;
      _previewTension = null;
      points.removeWhere((existing) => existing.hour == hour);
      points.add(point);
    });
    widget.database.saveTensionPoint(
      _dayKey,
      point,
      dayStartHour: dayStartHour,
    );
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
    final removed = points.where((point) => point.hour == hour).toList();
    if (removed.isEmpty) return;
    setState(() => points.removeWhere((point) => point.hour == hour));
    widget.database.deleteTensionPoint(
      _dayKey,
      hour,
      dayStartHour: widget.config.cycle.startHour,
    );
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
    final defaultLocked = _isViewingToday
        ? false
        : switch (widget.config.curveLockMode) {
            LogbookConfig.curveLockAllOff => false,
            LogbookConfig.curveLockAllOn => true,
            _ => points.isNotEmpty,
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

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        DaySelector(
          date: widget.date,
          onChanged: widget.onDateChanged,
          dayStartHour: widget.config.cycle.startHour,
          onOpenSettings: () => setState(() => _showSettings = !_showSettings),
          settingsExpanded: _showSettings,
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
          expanded: _showSettings,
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
            _showSettings,
            () => setState(() => _showSettings = false),
          ),
        if (!_showSettings) ...[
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

                  return Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 24,
                            height: 260,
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
                          ),
                          const SizedBox(width: LogbookGaps.small),
                          Expanded(
                            child: SingleChildScrollView(
                              controller: _curveScrollController,
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: chartWidth,
                                    height: 260,
                                    child: Stack(
                                      children: [
                                        GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTapDown: _isLocked
                                              ? null
                                              : (details) {
                                            final size = Size(chartWidth, 260);
                                            final tappedHour = _hourFromOffset(
                                              details.localPosition,
                                              size,
                                            );
                                            setState(() {
                                              if (tappedHour == _selectedHour) {
                                                _previewHour = tappedHour;
                                                _previewTension =
                                                    _tensionFromOffset(
                                                  details.localPosition,
                                                  size,
                                                );
                                              } else {
                                                _previewHour = null;
                                                _previewTension = null;
                                              }
                                            });
                                          },
                                          onTapUp: (details) {
                                            final size = Size(chartWidth, 260);
                                            final tappedHour = _hourFromOffset(
                                              details.localPosition,
                                              size,
                                            );
                                            if (!_isLocked &&
                                                tappedHour == _selectedHour) {
                                              addPoint(
                                                details.localPosition,
                                                size,
                                              );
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
                                            final size = Size(chartWidth, 260);
                                            setState(() {
                                              _previewHour = _hourFromOffset(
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
                                            final size = Size(chartWidth, 260);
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
                                                _previewTension != null) {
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
                                            final size = Size(chartWidth, 260);
                                            setState(() {
                                              _previewHour = _hourFromOffset(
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
                                            final size = Size(chartWidth, 260);
                                            setState(() {
                                              _previewHour = _hourFromOffset(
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
                                                _previewTension != null) {
                                              _setPointForHour(
                                                _previewHour!,
                                                _previewTension!,
                                              );
                                            }
                                          },
                                          child: CustomPaint(
                                            painter: TensionCurvePainter(
                                              points: points,
                                              selectedHour: _isLocked
                                                  ? null
                                                  : _selectedHour,
                                              previewHour: _previewHour,
                                              previewTension: _previewTension,
                                            ),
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
                                  ),
                                  const SizedBox(height: LogbookGaps.small),
                                  SizedBox(
                                    width: chartWidth,
                                    height: 42,
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: List.generate(
                                        13,
                                        (index) => Positioned(
                                          left:
                                              index * hourWidth * 2 - hourWidth,
                                          width: hourWidth * 2,
                                          top: 0,
                                          child: Transform.translate(
                                            offset: const Offset(-8, 0),
                                            child: Transform.rotate(
                                              angle: -math.pi / 4,
                                              alignment: Alignment.topCenter,
                                              child: GestureDetector(
                                                onTap: () => _selectHour(
                                                  index * 2,
                                                  chartWidth,
                                                ),
                                                child: Text(
                                                  _hourLabel(index * 2),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: _selectedHour ==
                                                            index * 2
                                                        ? LogbookColors.aqua
                                                        : LogbookColors.muted,
                                                    fontWeight: _selectedHour ==
                                                            index * 2
                                                        ? FontWeight.w700
                                                        : FontWeight.normal,
                                                    fontSize: LogbookFontSizes
                                                        .textTiny,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: LogbookGaps.small),
                      _selectedHourControlBar(chartWidth),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        _legend(l10n),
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
          Column(
            children: crisisPoints.map((point) {
              final analysis = crisisAnalyses[_crisisKey(point)];
              final hasAnswers = analysis != null &&
                  analysis.answers.any((ans) => ans.trim().isNotEmpty);

              return Padding(
                padding: const EdgeInsets.only(
                  bottom: LogbookPaddings.padSmall,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    wrapLockedOpacity(
                      enabled: _isLocked,
                      child: OutlinedButton.icon(
                      onPressed: _isLocked
                          ? null
                          : () async {
                        await showDeferredChainAnalysisSheet(
                          context,
                          database: widget.database,
                          crisisKey: analysis?.crisisKey ?? _crisisKey(point),
                          dayKey: _dayKey,
                          hour: point.hour,
                          tension: point.tension,
                          occurredAt: point.occurredAt,
                          trigger: l10n.deferredAnalysisTrigger(
                            _hourLabel(point.hour),
                            point.tension,
                          ),
                        );
                        _loadData();
                      },
                      icon: Icon(
                        hasAnswers
                            ? Icons.check_circle_outline_rounded
                            : Icons.history_edu_rounded,
                        color: hasAnswers ? LogbookColors.aqua : null,
                      ),
                      label: Text(
                        hasAnswers
                            ? l10n.editCrisisAnalysis(_hourLabel(point.hour))
                            : l10n.analyzeCrisisPoint(_hourLabel(point.hour)),
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    ),
                    if (hasAnswers) ...[
                      const SizedBox(height: LogbookGaps.tiny),
                      InkWell(
                        borderRadius: BorderRadius.circular(LogbookRadii.card),
                        onTap: _isLocked
                            ? null
                            : () async {
                          await showDeferredChainAnalysisSheet(
                            context,
                            database: widget.database,
                            crisisKey: analysis.crisisKey,
                            dayKey: _dayKey,
                            hour: point.hour,
                            tension: point.tension,
                            occurredAt: point.occurredAt,
                            trigger: l10n.deferredAnalysisTrigger(
                              _hourLabel(point.hour),
                              point.tension,
                            ),
                          );
                          _loadData();
                        },
                        child: Container(
                        padding: LogbookInsets.cardTight,
                        decoration: BoxDecoration(
                          color: LogbookColors.panel,
                          borderRadius: BorderRadius.circular(
                            LogbookRadii.card,
                          ),
                          border: Border.all(color: LogbookColors.panelLight),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (analysis.situation.trim().isNotEmpty)
                              _analysisAnswerRow(
                                l10n.stepSituationTitle,
                                analysis.situation.trim(),
                              ),
                            if (analysis.thoughts.trim().isNotEmpty)
                              _analysisAnswerRow(
                                l10n.stepThoughtsTitle,
                                analysis.thoughts.trim(),
                              ),
                            if (analysis.feelings.trim().isNotEmpty)
                              _analysisAnswerRow(
                                l10n.stepFeelingsTitle,
                                analysis.feelings.trim(),
                              ),
                            if (analysis.behavior.trim().isNotEmpty)
                              _analysisAnswerRow(
                                l10n.stepBehaviorTitle,
                                analysis.behavior.trim(),
                              ),
                            if (analysis.consequences.trim().isNotEmpty)
                              _analysisAnswerRow(
                                l10n.stepConsequencesTitle,
                                analysis.consequences.trim(),
                              ),
                          ],
                        ),
                      ),
                      ),
                    ],
                  ],
                ),
              );
            }).toList(),
          ),
        ],
        ],
      ],
    );
  }

  Widget _selectedHourControlBar(double chartWidth) {
    final currentPoint =
        points.where((p) => p.hour == _selectedHour).firstOrNull;
    final currentTension = currentPoint?.tension;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: _selectedHour > 0
                    ? () => _stepSelectedHour(-1, chartWidth)
                    : null,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Text(
                _hourLabel(_selectedHour),
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: _selectedHour < 23
                    ? () => _stepSelectedHour(1, chartWidth)
                    : null,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
              if (_isViewingToday && _selectedHour != _currentCycleHour)
                TextButton(
                  style: TextButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor: LogbookColors.aqua.withValues(alpha: .15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                    ),
                  ),
                  onPressed: () => _selectHour(_currentCycleHour, chartWidth),
                  child: Text(
                    AppLocalizations.of(context).nowButton,
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textTiny,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const Spacer(),
              if (currentTension != null)
                Text(
                  '$currentTension/10',
                  style: TextStyle(
                    color: currentTension >= 7
                        ? LogbookColors.coral
                        : LogbookColors.aqua,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              if (currentTension != null)
                wrapLockedOpacity(
                  enabled: _isLocked,
                  child: IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: _isLocked
                        ? null
                        : () => _deletePointForHour(_selectedHour),
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: LogbookColors.muted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          wrapLockedOpacity(
            enabled: _isLocked,
            child: Row(
            children: List.generate(10, (index) {
              final level = index + 1;
              final isSelected = currentTension == level;
              final accent =
                  level >= 7 ? LogbookColors.coral : LogbookColors.aqua;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                    onTap: _isLocked
                        ? null
                        : () {
                      if (isSelected) {
                        _deletePointForHour(_selectedHour);
                      } else {
                        _setPointForHour(_selectedHour, level);
                      }
                    },
                    child: Container(
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? accent.withValues(alpha: .22)
                            : (_isLocked
                                ? Colors.transparent
                                : LogbookColors.ink),
                        borderRadius: BorderRadius.circular(LogbookRadii.small),
                        border: Border.all(
                          color: isSelected
                              ? accent
                              : (_isLocked
                                  ? Colors.transparent
                                  : LogbookColors.panelLight),
                        ),
                      ),
                      child: Text(
                        '$level',
                        style: TextStyle(
                          color: isSelected ? accent : LogbookColors.mint,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _analysisAnswerRow(String title, String content) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 105,
          child: Text(
            title,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
        ),
        Expanded(
          child: Text(
            content,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.3,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _legend(AppLocalizations l10n) => Row(
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: LogbookColors.mint,
          shape: BoxShape.circle,
          border: Border.all(color: LogbookColors.ink, width: 2),
        ),
      ),
      const SizedBox(width: LogbookGaps.small),
      Text(
        l10n.loggedTension,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
        ),
      ),
      const SizedBox(width: LogbookGaps.large),
      Container(
        width: 14,
        height: 2.5,
        color: LogbookColors.panelLight,
      ),
      const SizedBox(width: 6),
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: LogbookColors.mint,
          shape: BoxShape.circle,
          border: Border.all(color: LogbookColors.coral, width: 2),
        ),
      ),
      const SizedBox(width: LogbookGaps.small),
      Text(
        l10n.groundingThreshold,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
        ),
      ),
    ],
  );
}
