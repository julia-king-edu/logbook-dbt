import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../l10n/app_localizations.dart';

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
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: LogbookInsets.dialog,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.emergencyKitTitle,
            style: const TextStyle(
              fontSize: LogbookFontSizes.textTitle,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          Text(
            l10n.emergencyKitSubtitle,
            style: const TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.4,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          _groundingCard(
            Icons.ac_unit_rounded,
            l10n.skillTemperatureTitle,
            l10n.skillTemperatureDetail,
          ),
          const SizedBox(height: LogbookGaps.small),
          _breathingCard(l10n),
          const SizedBox(height: LogbookGaps.small),
          _groundingCard(
            Icons.self_improvement_rounded,
            l10n.skillReleaseTensionTitle,
            l10n.skillReleaseTensionDetail,
          ),
          if (widget.showContacts) ...[
            const SizedBox(height: LogbookGaps.medium),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.call_outlined),
                    label: Text(
                      l10n.callTherapist,
                      style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                    ),
                  ),
                ),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.phone_in_talk_outlined),
                    label: Text(
                      l10n.crisisLine,
                      style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                    ),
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

  Widget _breathingCard(AppLocalizations l10n) => AnimatedBuilder(
    animation: breathing,
    builder: (context, child) {
      final phase = breathing.value < .4
          ? breathing.value / .4
          : breathing.value < .6
          ? 1
          : 1 - (breathing.value - .6) / .4;
      return Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 38,
              height: 38,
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
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.skillBreathingTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.skillBreathingVisualDetail,
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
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
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
              ),
              child: Icon(icon, color: LogbookColors.aqua, size: 20),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    detail,
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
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
