import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/logbook_config.dart';
import '../../core/models/slider_polarity.dart';
import '../crisis/crisis_safety_sheet.dart';
import '../shared/day_selector.dart';

class DailyProtocolScreen extends StatefulWidget {
  const DailyProtocolScreen({
    super.key,
    required this.config,
    required this.database,
    required this.date,
    required this.onDateChanged,
  });

  final LogbookConfig config;
  final LogbookDatabase database;
  final DateTime date;
  final ValueChanged<DateTime> onDateChanged;

  @override
  State<DailyProtocolScreen> createState() => _DailyProtocolScreenState();
}

class _DailyProtocolScreenState extends State<DailyProtocolScreen> {
  int distress = 0;
  int selfCompassion = 0;
  int dissociation = 0;
  int suicidalIdeation = 0;
  final Set<String> pleasantEvents = {};
  final Set<String> difficultEvents = {};

  int get dayKey {
    return widget.date.year * 10000 + widget.date.month * 100 + widget.date.day;
  }

  @override
  void initState() {
    super.initState();
    _loadLog();
  }

  @override
  void didUpdateWidget(covariant DailyProtocolScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.date != widget.date) _loadLog();
  }

  Future<void> _loadLog() async {
    final requestedDayKey = dayKey;
    final log = await widget.database.loadDailyLog(requestedDayKey);
    if (!mounted || requestedDayKey != dayKey) return;
    if (log == null) {
      setState(() {
        distress = 0;
        selfCompassion = 0;
        dissociation = 0;
        suicidalIdeation = 0;
        pleasantEvents.clear();
        difficultEvents.clear();
      });
      await _saveLog();
      return;
    }
    setState(() {
      distress = log.distress;
      selfCompassion = log.selfCompassion;
      dissociation = log.dissociation;
      suicidalIdeation = log.suicidalIdeation;
      pleasantEvents
        ..clear()
        ..addAll(log.pleasantEvents);
      difficultEvents
        ..clear()
        ..addAll(log.difficultEvents);
    });
  }

  Future<void> _saveLog() => widget.database.saveDailyLog(
    DailyProtocolLog(
      dayKey: dayKey,
      distress: distress,
      selfCompassion: selfCompassion,
      dissociation: dissociation,
      suicidalIdeation: suicidalIdeation,
      pleasantEvents: pleasantEvents.toList(),
      difficultEvents: difficultEvents.toList(),
    ),
  );

  void _update(VoidCallback change) {
    setState(change);
    _saveLog();
  }

  Future<void> _updateSuicidalIdeation(double value) async {
    final score = value.round();
    setState(() => suicidalIdeation = score);
    await _saveLog();
    if (!mounted) return;
    if (score >= 4) {
      await showCrisisSafetySheet(
        context,
        reason:
            'Your suicidal ideation score is $score/6. You do not have to complete the rest of the log right now.',
        showContacts: widget.config.showCrisisContacts,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
      children: [
        const Text(
          'DAILY LOG',
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        DaySelector(date: widget.date, onChanged: widget.onDateChanged),
        const SizedBox(height: 16),
        const Text(
          'How is today landing?',
          style: TextStyle(
            fontSize: 30,
            height: 1.05,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'A few taps are enough. You can leave the rest blank.',
          style: TextStyle(color: LogbookColors.muted, height: 1.4),
        ),
        const SizedBox(height: 20),
        _section(
          'Core metrics',
          Icons.tune_rounded,
          Column(
            children: [
              _metricSlider(
                'Not / Elend',
                'Distress',
                distress,
                5,
                SliderPolarity.negative,
                (value) => _update(() => distress = value),
              ),
              _metricSlider(
                'Selbstmitgefühl',
                'Self-compassion',
                selfCompassion,
                5,
                SliderPolarity.positive,
                (value) => _update(() => selfCompassion = value),
              ),
              _metricSlider(
                'Dissoziative Symptome',
                'Dissociation',
                dissociation,
                5,
                SliderPolarity.negative,
                (value) => _update(() => dissociation = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _section(
          'Safety anchor',
          Icons.shield_outlined,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Suicidal ideation',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              const Text(
                '0 = none  •  6 = action',
                style: TextStyle(color: LogbookColors.muted, fontSize: 12),
              ),
              const SizedBox(height: 6),
              Slider(
                value: suicidalIdeation.toDouble(),
                min: 0,
                max: 6,
                divisions: 6,
                activeColor: _sliderColor(
                  suicidalIdeation,
                  6,
                  SliderPolarity.negative,
                ),
                inactiveColor: LogbookColors.panelLight,
                onChanged: _updateSuicidalIdeation,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '0',
                    style: TextStyle(color: LogbookColors.muted, fontSize: 12),
                  ),
                  Text(
                    '$suicidalIdeation / 6',
                    style: TextStyle(
                      color: suicidalIdeation >= 4
                          ? LogbookColors.coral
                          : LogbookColors.mint,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Text(
                    '6',
                    style: TextStyle(color: LogbookColors.muted, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _section(
          'What happened?',
          Icons.event_note_outlined,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pleasant moments',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 9),
              _eventChips(
                ['Sunlight', 'A kind message', 'Good food'],
                pleasantEvents,
                LogbookColors.aqua,
              ),
              const SizedBox(height: 18),
              const Text(
                'Difficult moments',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 9),
              _eventChips(
                ['Conflict', 'Loneliness', 'Overwhelm'],
                difficultEvents,
                LogbookColors.coral,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _section(
          'Your configured supports',
          Icons.auto_awesome_outlined,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.config.skills.length} skill${widget.config.skills.length == 1 ? '' : 's'} ready when you need them.',
                style: const TextStyle(color: LogbookColors.mint),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.config.skills
                    .map(
                      (skill) => Chip(
                        label: Text(skill),
                        backgroundColor: LogbookColors.panel,
                        side: BorderSide(color: LogbookColors.panelLight),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _metricSlider(
    String title,
    String subtitle,
    int value,
    int max,
    SliderPolarity polarity,
    ValueChanged<int> onChanged,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              '$value / $max',
              style: const TextStyle(
                color: LogbookColors.mint,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: const TextStyle(color: LogbookColors.muted, fontSize: 12),
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 6,
            activeTrackColor: _sliderColor(value, max, polarity),
            inactiveTrackColor: LogbookColors.panelLight,
            thumbColor: _sliderColor(value, max, polarity),
          ),
          child: Slider(
            value: value.toDouble(),
            min: 0,
            max: max.toDouble(),
            divisions: max,
            onChanged: (next) => onChanged(next.round()),
          ),
        ),
      ],
    ),
  );

  Color _sliderColor(int value, int max, SliderPolarity polarity) {
    final progress = value / max;
    if (polarity == SliderPolarity.neutral) return LogbookColors.aqua;
    final semanticProgress = polarity == SliderPolarity.positive
        ? 1 - progress
        : progress;
    if (semanticProgress <= .65) {
      return Color.lerp(
        LogbookColors.positiveGreen,
        LogbookColors.amber,
        semanticProgress / .65,
      )!;
    }
    return Color.lerp(
      LogbookColors.amber,
      LogbookColors.coral,
      (semanticProgress - .65) / .35,
    )!;
  }

  Widget _section(String title, IconData icon, Widget content) => Container(
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: ExpansionTile(
      initiallyExpanded: true,
      tilePadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 3),
      childrenPadding: const EdgeInsets.fromLTRB(17, 0, 17, 17),
      leading: Icon(icon, color: LogbookColors.aqua),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      children: [content],
    ),
  );

  Widget _eventChips(List<String> labels, Set<String> selected, Color color) =>
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: labels
            .map(
              (label) => FilterChip(
                label: Text(label),
                selected: selected.contains(label),
                selectedColor: color.withValues(alpha: .18),
                checkmarkColor: color,
                side: BorderSide(
                  color: selected.contains(label)
                      ? color
                      : LogbookColors.panelLight,
                ),
                onSelected: (value) => _update(() {
                  if (value) {
                    selected.add(label);
                  } else {
                    selected.remove(label);
                  }
                }),
              ),
            )
            .toList(),
      );
}
