import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';
import '../../shared/app_snackbar.dart';
import '../data/predefined_skills.dart';
import '../models/skill_models.dart';

Future<void> showSkillsketteAssignmentSheet(
  BuildContext context, {
  required DbtSkill skill,
  required SkillLibraryState libraryState,
  required Future<void> Function(SkillLibraryState newState) onSave,
  bool isDissociation = false,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _SkillsketteAssignmentSheet(
      skill: skill,
      libraryState: libraryState,
      onSave: onSave,
      isDissociation: isDissociation,
    ),
  );
}

class _SkillsketteAssignmentSheet extends StatelessWidget {
  const _SkillsketteAssignmentSheet({
    required this.skill,
    required this.libraryState,
    required this.onSave,
    required this.isDissociation,
  });

  final DbtSkill skill;
  final SkillLibraryState libraryState;
  final Future<void> Function(SkillLibraryState newState) onSave;
  final bool isDissociation;

  List<String> get _activeChain => isDissociation
      ? libraryState.dissociationSkillskette
      : libraryState.skillskette;

  Color get _accentColor =>
      isDissociation ? LogbookColors.amber : LogbookColors.purple;

  IconData get _accentIcon =>
      isDissociation ? Icons.blur_on_rounded : Icons.show_chart_rounded;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slotRecommendations = [
      l10n.skills.slot1Rec,
      l10n.skills.slot2Rec,
      l10n.skills.slot3Rec,
      l10n.skills.slot4Rec,
      l10n.skills.slot5Rec,
    ];
    final sheetTitle = isDissociation
        ? l10n.skills.assignDissociationSheetTitle
        : l10n.skills.assignHighStressSheetTitle;
    final recommendation = isDissociation
        ? l10n.skills.assignDissociationRecommendation
        : l10n.skills.assignRecommendation;

    return SafeArea(
      child: SingleChildScrollView(
        padding: LogbookInsets.dialog,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_accentIcon, color: _accentColor),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    sheetTitle,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textTitle,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.tiny),
            Text(
              '${l10n.skills.assignSelectedPrefix} ${skill.localizedName(l10n)}\n'
              '$recommendation',
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
                height: 1.35,
              ),
            ),
            const SizedBox(height: LogbookGaps.medium),
            for (int i = 0; i < 5; i++) ...[
              if (i == 3)
                Container(
                  height: 2,
                  margin: const EdgeInsets.symmetric(
                    horizontal: LogbookGaps.small,
                    vertical: LogbookGaps.small,
                  ),
                  decoration: BoxDecoration(
                    color: _accentColor.withValues(alpha: .45),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              _buildSlotCard(
                context,
                l10n,
                i,
                isDissociation ? 'Slot ${i + 1}' : slotRecommendations[i],
              ),
              if (i < 4 && i != 2) const SizedBox(height: LogbookGaps.small),
            ],
            const SizedBox(height: LogbookGaps.medium),
          ],
        ),
      ),
    );
  }

  Widget _buildSlotCard(
    BuildContext context,
    AppLocalizations l10n,
    int slotIndex,
    String recommendation,
  ) {
    final chain = _activeChain;
    final currentSkillId = slotIndex < chain.length ? chain[slotIndex] : null;
    final currentSkill = currentSkillId != null && currentSkillId.isNotEmpty
        ? PredefinedSkills.findById(
            currentSkillId,
            customSkills: libraryState.customSkills,
          )
        : null;

    final isCurrentlySelected = currentSkillId == skill.id;

    return InkWell(
      onTap: () async {
        final newChain = List<String>.from(chain);
        while (newChain.length < 5) {
          newChain.add('');
        }
        newChain[slotIndex] = skill.id;

        final updated = isDissociation
            ? libraryState.copyWith(dissociationSkillskette: newChain)
            : libraryState.copyWith(skillskette: newChain);

        await onSave(updated);
        if (context.mounted) {
          Navigator.pop(context);
          showAppSnackBar(
            context,
            l10n.skills.slotAssignedSnackbar(
              skill.localizedName(l10n),
              slotIndex + 1,
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      child: Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(
            color: isCurrentlySelected
                ? _accentColor
                : LogbookColors.panelLight,
            width: isCurrentlySelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isCurrentlySelected
                    ? _accentColor
                    : LogbookColors.panel,
                shape: BoxShape.circle,
              ),
              child: Text(
                '${slotIndex + 1}',
                style: TextStyle(
                  color: isCurrentlySelected
                      ? LogbookColors.ink
                      : LogbookColors.mint,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recommendation,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textTiny,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    currentSkill != null
                        ? currentSkill.localizedName(l10n)
                        : l10n.skills.slotUnassigned,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textMedium,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isCurrentlySelected
                  ? Icons.check_circle_rounded
                  : Icons.swap_horiz_rounded,
              color: isCurrentlySelected
                  ? _accentColor
                  : LogbookColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}
