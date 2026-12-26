import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';
import '../../shared/app_snackbar.dart';
import '../data/predefined_skills.dart';
import '../models/skill_models.dart';

import 'custom_skill_dialog.dart';

Future<void> showAddSkillSheet(
  BuildContext context, {
  required SkillCategory category,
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
    builder: (context) => _AddSkillSheet(
      category: category,
      libraryState: libraryState,
      onSave: onSave,
      isDissociation: isDissociation,
    ),
  );
}

class _AddSkillSheet extends StatefulWidget {
  const _AddSkillSheet({
    required this.category,
    required this.libraryState,
    required this.onSave,
    required this.isDissociation,
  });

  final SkillCategory category;
  final SkillLibraryState libraryState;
  final Future<void> Function(SkillLibraryState newState) onSave;
  final bool isDissociation;

  @override
  State<_AddSkillSheet> createState() => _AddSkillSheetState();
}

class _AddSkillSheetState extends State<_AddSkillSheet> {
  late SkillLibraryState _libraryState = widget.libraryState;

  Map<SkillCategory, List<String>> get _activeMap => widget.isDissociation
      ? _libraryState.dissociationActiveSkillIds
      : _libraryState.activeSkillIds;

  Map<SkillCategory, List<String>> get _otherActiveMap => widget.isDissociation
      ? _libraryState.activeSkillIds
      : _libraryState.dissociationActiveSkillIds;

  List<String> get _otherChain => widget.isDissociation
      ? _libraryState.skillskette
      : _libraryState.dissociationSkillskette;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activeIds = _activeMap[widget.category] ?? [];
    final predefinedTemplates = PredefinedSkills.forCategory(widget.category)
        .where((skill) => !activeIds.contains(skill.id))
        .toList();
    final customTemplates = _libraryState.customSkills
        .where((skill) => skill.category == widget.category && !activeIds.contains(skill.id))
        .toList();
    final templates = [...predefinedTemplates, ...customTemplates];

    final categoryTitle = switch (widget.category) {
      SkillCategory.crisis => l10n.skills.crisisCategoryTitle,
      SkillCategory.stressTolerance => l10n.skills.stressToleranceCategoryTitle,
      SkillCategory.emotion => l10n.skills.emotionCategoryTitle,
      SkillCategory.mindfulness => l10n.skills.mindfulnessCategoryTitle,
    };

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: Padding(
          padding: LogbookInsets.dialog,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.skills.addSheetTitle,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textTitle,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: LogbookGaps.tiny),
              Text(
                categoryTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontSize: LogbookFontSizes.textSmall,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: LogbookGaps.medium),
              Expanded(
                child: ListView(
                  children: [
                    if (templates.isEmpty)
                      Container(
                        padding: LogbookInsets.card,
                        margin: const EdgeInsets.only(bottom: LogbookGaps.medium),
                        decoration: BoxDecoration(
                          color: LogbookColors.deepTeal,
                          borderRadius: BorderRadius.circular(LogbookRadii.card),
                        ),
                        child: Text(
                          l10n.skills.allTemplatesAdded,
                          style: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textSmall,
                          ),
                        ),
                      )
                    else ...[
                      Text(
                        l10n.skills.fromTemplatesTitle,
                        style: TextStyle(
                          color: LogbookColors.mint,
                          fontSize: LogbookFontSizes.textSmall,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: LogbookGaps.small),
                      for (final template in templates) ...[
                        _buildTemplateCard(template, l10n),
                        const SizedBox(height: LogbookGaps.small),
                      ],
                    ],
                    const SizedBox(height: LogbookGaps.medium),
                    _buildCustomSkillButton(l10n),
                    const SizedBox(height: LogbookGaps.large),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTemplateCard(DbtSkill template, AppLocalizations l10n) {
    final inOtherChain = _otherChain.contains(template.id);
    final activeInOtherTab =
        (_otherActiveMap[widget.category] ?? []).contains(template.id);

    Future<void> addTemplate() async {
      final newActive = Map<SkillCategory, List<String>>.from(_activeMap);
      final list = List<String>.from(newActive[widget.category] ?? []);
      if (!list.contains(template.id)) {
        list.add(template.id);
        newActive[widget.category] = list;
      }

      final updated = widget.isDissociation
          ? _libraryState.copyWith(dissociationActiveSkillIds: newActive)
          : _libraryState.copyWith(activeSkillIds: newActive);

      await widget.onSave(updated);
      if (mounted) {
        Navigator.pop(context);
        showAppSnackBar(
          context,
          l10n.skills.templateAddedSnackbar(
            template.localizedName(l10n),
          ),
        );
      }
    }

    Future<void> deleteCustomSkill() async {
      if (inOtherChain) {
        await showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: LogbookColors.deepTeal,
            title: Text(l10n.skills.customDeleteAction),
            content: Text(l10n.skills.customDeleteBlockedInOtherChain),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(MaterialLocalizations.of(dialogContext).okButtonLabel),
              ),
            ],
          ),
        );
        return;
      }
      final message = activeInOtherTab
          ? l10n.skills.customDeleteOtherTabWarning(template.name)
          : l10n.skills.customDeleteConfirm(template.name);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: LogbookColors.deepTeal,
          title: Text(l10n.skills.customDeleteAction),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.coral,
                foregroundColor: LogbookColors.ink,
              ),
              child: Text(l10n.skills.customDeleteAction),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      final updatedCustom = _libraryState.customSkills
          .where((s) => s.id != template.id)
          .toList();
      final updatedSkette = _libraryState.skillskette
          .map((id) => id == template.id ? '' : id)
          .toList();
      final updatedDissSkette = _libraryState.dissociationSkillskette
          .map((id) => id == template.id ? '' : id)
          .toList();
      final updatedActive = Map<SkillCategory, List<String>>.from(
        _libraryState.activeSkillIds,
      );
      final updatedDissActive = Map<SkillCategory, List<String>>.from(
        _libraryState.dissociationActiveSkillIds,
      );
      for (final cat in SkillCategory.values) {
        updatedActive[cat] = List<String>.from(updatedActive[cat] ?? [])
          ..remove(template.id);
        updatedDissActive[cat] =
            List<String>.from(updatedDissActive[cat] ?? [])
              ..remove(template.id);
      }
      final updated = _libraryState.copyWith(
        customSkills: updatedCustom,
        skillskette: updatedSkette,
        dissociationSkillskette: updatedDissSkette,
        activeSkillIds: updatedActive,
        dissociationActiveSkillIds: updatedDissActive,
      );
      await widget.onSave(updated);
      if (mounted) {
        setState(() => _libraryState = updated);
        showAppSnackBar(
          context,
          l10n.skills.customDeletedSnackbar(template.name),
        );
      }
    }

    return InkWell(
      onTap: addTemplate,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      child: Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
              ),
              child: Icon(template.iconData, color: LogbookColors.aqua, size: 20),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template.localizedName(l10n),
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    template.localizedDescription(l10n),
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            if (template.isCustom)
              IconButton(
                tooltip: l10n.skills.customDeleteAction,
                onPressed: deleteCustomSkill,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: inOtherChain
                      ? LogbookColors.muted.withValues(alpha: .5)
                      : LogbookColors.coral,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomSkillButton(AppLocalizations l10n) {
    return OutlinedButton.icon(
      onPressed: () => _openCustomSkillDialog(l10n),
      icon: Icon(Icons.add_rounded, color: LogbookColors.aqua),
      label: Text(
        l10n.skills.createCustomButton,
        style: TextStyle(
          color: LogbookColors.aqua,
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textMedium,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: LogbookColors.aqua),
        padding: LogbookInsets.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(LogbookRadii.card),
        ),
      ),
    );
  }

  Future<void> _openCustomSkillDialog(AppLocalizations l10n) async {
    final nav = Navigator.of(context);
    await showCustomSkillEditDialog(
      context,
      category: widget.category,
      libraryState: _libraryState,
      onSave: (newState) async {
        if (!widget.isDissociation) {
          await widget.onSave(newState);
          return;
        }
        final oldIds = _libraryState.customSkills.map((s) => s.id).toSet();
        final created = newState.customSkills
            .where((s) => !oldIds.contains(s.id))
            .toList();
        if (created.isEmpty) {
          await widget.onSave(newState);
          return;
        }
        final updatedActive = Map<SkillCategory, List<String>>.from(
          newState.activeSkillIds,
        );
        final updatedDissActive = Map<SkillCategory, List<String>>.from(
          newState.dissociationActiveSkillIds,
        );
        for (final skill in created) {
          updatedActive[skill.category] =
              List<String>.from(updatedActive[skill.category] ?? [])
                ..remove(skill.id);
          final dissList =
              List<String>.from(updatedDissActive[skill.category] ?? []);
          if (!dissList.contains(skill.id)) {
            dissList.add(skill.id);
          }
          updatedDissActive[skill.category] = dissList;
        }
        await widget.onSave(
          newState.copyWith(
            activeSkillIds: updatedActive,
            dissociationActiveSkillIds: updatedDissActive,
          ),
        );
      },
    );
    if (mounted) nav.pop();
  }
}
