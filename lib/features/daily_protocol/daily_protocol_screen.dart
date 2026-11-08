import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/models/logbook_config.dart';
import '../crisis/crisis_safety_sheet.dart';

class DailyProtocolScreen extends StatefulWidget {
  const DailyProtocolScreen({super.key, required this.config});

  final LogbookConfig config;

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

  Future<void> _updateSuicidalIdeation(double value) async {
    final score = value.round();
    setState(() => suicidalIdeation = score);
    if (score >= 4) {
      await showCrisisSafetySheet(
        context,
        reason:
            'Your suicidal ideation score is $score/6. You do not have to complete the rest of the log right now.',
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
                (value) => setState(() => distress = value),
              ),
              _metricSlider(
                'Selbstmitgefühl',
                'Self-compassion',
                selfCompassion,
                5,
                (value) => setState(() => selfCompassion = value),
              ),
              _metricSlider(
                'Dissoziative Symptome',
                'Dissociation',
                dissociation,
                5,
                (value) => setState(() => dissociation = value),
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
                activeColor: suicidalIdeation >= 4
                    ? LogbookColors.coral
                    : LogbookColors.aqua,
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
        Slider(
          value: value.toDouble(),
          min: 0,
          max: max.toDouble(),
          divisions: max,
          activeColor: value >= 4 ? LogbookColors.amber : LogbookColors.aqua,
          inactiveColor: LogbookColors.panelLight,
          onChanged: (next) => onChanged(next.round()),
        ),
      ],
    ),
  );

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
                onSelected: (value) => setState(() {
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
