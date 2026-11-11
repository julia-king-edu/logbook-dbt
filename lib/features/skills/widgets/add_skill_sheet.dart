import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../data/predefined_skills.dart';
import '../models/skill_models.dart';

import 'custom_skill_dialog.dart';

Future<void> showAddSkillSheet(
  BuildContext context, {
  required SkillCategory category,
  required SkillLibraryState libraryState,
  required Future<void> Function(SkillLibraryState newState) onSave,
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
    ),
  );
}

class _AddSkillSheet extends StatefulWidget {
  const _AddSkillSheet({
    required this.category,
    required this.libraryState,
    required this.onSave,
  });

  final SkillCategory category;
  final SkillLibraryState libraryState;
  final Future<void> Function(SkillLibraryState newState) onSave;

  @override
  State<_AddSkillSheet> createState() => _AddSkillSheetState();
}

class _AddSkillSheetState extends State<_AddSkillSheet> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activeIds = widget.libraryState.activeSkillIds[widget.category] ?? [];
    final predefinedTemplates = PredefinedSkills.forCategory(widget.category)
        .where((skill) => !activeIds.contains(skill.id))
        .toList();
    final customTemplates = widget.libraryState.customSkills
        .where((skill) => skill.category == widget.category && !activeIds.contains(skill.id))
        .toList();
    final templates = [...predefinedTemplates, ...customTemplates];

    final categoryTitle = switch (widget.category) {
      SkillCategory.crisis => l10n.skills.crisisCategoryTitle,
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
    Future<void> addTemplate() async {
      final newActive = Map<SkillCategory, List<String>>.from(
        widget.libraryState.activeSkillIds,
      );
      final list = List<String>.from(newActive[widget.category] ?? []);
      if (!list.contains(template.id)) {
        list.add(template.id);
        newActive[widget.category] = list;
      }

      final updated = widget.libraryState.copyWith(
        activeSkillIds: newActive,
      );

      await widget.onSave(updated);
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.skills.templateAddedSnackbar(
                template.localizedName(l10n),
              ),
            ),
            duration: const Duration(seconds: 2),
          ),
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
            const SizedBox(width: LogbookGaps.tiny),
            IconButton(
              icon: Icon(Icons.add_circle_outline_rounded, color: LogbookColors.aqua),
              onPressed: addTemplate,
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
      libraryState: widget.libraryState,
      onSave: widget.onSave,
    );
    if (mounted) nav.pop();
  }
}
