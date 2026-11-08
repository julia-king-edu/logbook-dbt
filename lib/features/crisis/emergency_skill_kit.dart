import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';

Future<void> showEmergencySkillKit(
  BuildContext context, {
  required bool showContacts,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _EmergencySkillKit(showContacts: showContacts),
  );
}

class _EmergencySkillKit extends StatefulWidget {
  const _EmergencySkillKit({required this.showContacts});

  final bool showContacts;

  @override
  State<_EmergencySkillKit> createState() => _EmergencySkillKitState();
}

class _EmergencySkillKitState extends State<_EmergencySkillKit>
    with SingleTickerProviderStateMixin {
  late final AnimationController breathing = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  )..repeat();

  @override
  void dispose() {
    breathing.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'A softer next minute',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 7),
          const Text(
            'Choose one small thing. Nothing else needs your attention right now.',
            style: TextStyle(color: LogbookColors.muted, height: 1.4),
          ),
          const SizedBox(height: 18),
          _groundingCard(
            Icons.ac_unit_rounded,
            'Temperature',
            'Hold something cold against your cheeks for 30 seconds.',
          ),
          const SizedBox(height: 10),
          _breathingCard(),
          const SizedBox(height: 10),
          _groundingCard(
            Icons.self_improvement_rounded,
            'Release tension',
            'Press your feet into the floor, then let your shoulders drop.',
          ),
          if (widget.showContacts) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.call_outlined),
                    label: const Text('Therapist'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.phone_in_talk_outlined),
                    label: const Text('Crisis line'),
                    style: FilledButton.styleFrom(
                      backgroundColor: LogbookColors.coral,
                      foregroundColor: LogbookColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _breathingCard() => AnimatedBuilder(
    animation: breathing,
    builder: (context, child) {
      final phase = breathing.value < .4
          ? breathing.value / .4
          : breathing.value < .6
          ? 1
          : 1 - (breathing.value - .6) / .4;
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: Center(
                child: Container(
                  width: 18 + phase * 18,
                  height: 18 + phase * 18,
                  decoration: const BoxDecoration(
                    color: LogbookColors.aqua,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Paced breathing',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Inhale for 4 seconds. Exhale for 6. Follow the circle.',
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );

  Widget _groundingCard(IconData icon, String title, String detail) =>
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: LogbookColors.aqua),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    detail,
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
