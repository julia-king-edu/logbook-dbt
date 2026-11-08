import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';

Future<void> showCrisisSafetySheet(
  BuildContext context, {
  required String reason,
  bool showContacts = true,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: LogbookColors.coral.withValues(alpha: .14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.shield_rounded,
                  color: LogbookColors.coral,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Let us make this moment safer.',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            reason,
            style: const TextStyle(color: LogbookColors.muted, height: 1.4),
          ),
          const SizedBox(height: 18),
          _groundingCard(
            Icons.ac_unit_rounded,
            'Temperature',
            'Hold something cold against your cheeks for 30 seconds.',
          ),
          const SizedBox(height: 10),
          _groundingCard(
            Icons.air_rounded,
            'Paced breathing',
            'Inhale for 4 seconds. Exhale for 6. Repeat five times.',
          ),
          const SizedBox(height: 10),
          _groundingCard(
            Icons.self_improvement_rounded,
            'Release tension',
            'Press your feet into the floor, then let your shoulders drop.',
          ),
          const SizedBox(height: 18),
          if (showContacts)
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
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('I am safe enough to continue'),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _groundingCard(IconData icon, String title, String detail) => Container(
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
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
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
