import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../data/predefined_skills.dart';
import '../models/skill_models.dart';

Future<void> showAddSkillSheet(
  BuildContext context, {
  required SkillCategory category,
  required SkillLibraryState libraryState,
  required Future<void> Function(SkillLibraryState newState) onSave,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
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
  static const List<IconData> _selectableIcons = [
    Icons.star_rounded,
    Icons.favorite_rounded,
    Icons.fitness_center_rounded,
    Icons.spa_rounded,
    Icons.self_improvement_rounded,
    Icons.air_rounded,
    Icons.directions_walk_rounded,
    Icons.music_note_rounded,
    Icons.coffee_rounded,
    Icons.book_rounded,
    Icons.menu_book_rounded,
    Icons.wb_sunny_rounded,
    Icons.bedtime_rounded,
    Icons.pets_rounded,
    Icons.brush_rounded,
    Icons.palette_rounded,
    Icons.headphones_rounded,
    Icons.call_rounded,
    Icons.chat_bubble_outline_rounded,
    Icons.healing_rounded,
    Icons.nature_rounded,
    Icons.local_fire_department_rounded,
    Icons.water_drop_rounded,
    Icons.ac_unit_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final activeIds = widget.libraryState.activeSkillIds[widget.category] ?? [];
    final templates = PredefinedSkills.forCategory(widget.category)
        .where((skill) => !activeIds.contains(skill.id))
        .toList();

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
    return Container(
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
            onPressed: () async {
              final newActive = Map<SkillCategory, List<String>>.from(
                widget.libraryState.activeSkillIds,
              );
              final list = List<String>.from(newActive[widget.category] ?? []);
              if (!list.contains(template.id)) {
                list.add(template.id);
                newActive[widget.category] = list;
              }

              final updated = SkillLibraryState(
                activeSkillIds: newActive,
                customSkills: widget.libraryState.customSkills,
                skillskette: widget.libraryState.skillskette,
                favoriteSenseItems: widget.libraryState.favoriteSenseItems,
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
            },
          ),
        ],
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

  void _openCustomSkillDialog(AppLocalizations l10n) {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    IconData selectedIcon = _selectableIcons.first;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: LogbookColors.deepTeal,
            title: Text(
              l10n.skills.createCustomTitle,
              style: TextStyle(
                color: LogbookColors.mint,
                fontSize: LogbookFontSizes.textLarge,
                fontWeight: FontWeight.w700,
              ),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.skills.customNameLabel,
                      labelStyle: TextStyle(color: LogbookColors.muted),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: LogbookColors.panelLight),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: LogbookColors.aqua),
                      ),
                    ),
                    style: TextStyle(color: LogbookColors.mint),
                  ),
                  const SizedBox(height: LogbookGaps.medium),
                  Text(
                    l10n.skills.customChooseIcon,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                  const SizedBox(height: LogbookGaps.tiny),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _selectableIcons.map((icon) {
                      final isSelected = icon == selectedIcon;
                      return InkWell(
                        onTap: () => setDialogState(() => selectedIcon = icon),
                        borderRadius: BorderRadius.circular(LogbookRadii.small),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? LogbookColors.aqua.withValues(alpha: .24)
                                : LogbookColors.panel,
                            borderRadius:
                                BorderRadius.circular(LogbookRadii.small),
                            border: Border.all(
                              color: isSelected
                                  ? LogbookColors.aqua
                                  : Colors.transparent,
                            ),
                          ),
                          child: Icon(
                            icon,
                            color: isSelected
                                ? LogbookColors.aqua
                                : LogbookColors.mint,
                            size: 22,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: LogbookGaps.medium),
                  TextField(
                    controller: descCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: l10n.skills.customDescLabel,
                      labelStyle: TextStyle(color: LogbookColors.muted),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: LogbookColors.panelLight),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: LogbookColors.aqua),
                      ),
                    ),
                    style: TextStyle(color: LogbookColors.mint),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx),
                child: Text(
                  l10n.skills.customCancelAction,
                  style: TextStyle(color: LogbookColors.muted),
                ),
              ),
              FilledButton(
                onPressed: () async {
                  final name = nameCtrl.text.trim();
                  if (name.isEmpty) return;

                  final customId = 'custom_${DateTime.now().millisecondsSinceEpoch}';
                  final newSkill = DbtSkill(
                    id: customId,
                    category: widget.category,
                    name: name,
                    description: descCtrl.text.trim(),
                    iconData: selectedIcon,
                    isCustom: true,
                  );

                  final newCustoms = List<DbtSkill>.from(
                    widget.libraryState.customSkills,
                  )..add(newSkill);

                  final newActive = Map<SkillCategory, List<String>>.from(
                    widget.libraryState.activeSkillIds,
                  );
                  final list = List<String>.from(newActive[widget.category] ?? []);
                  list.add(customId);
                  newActive[widget.category] = list;

                  final updated = SkillLibraryState(
                    activeSkillIds: newActive,
                    customSkills: newCustoms,
                    skillskette: widget.libraryState.skillskette,
                    favoriteSenseItems: widget.libraryState.favoriteSenseItems,
                  );

                  final sheetNav = Navigator.of(context);
                  final messenger = ScaffoldMessenger.of(context);

                  await widget.onSave(updated);
                  if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                  if (mounted) {
                    sheetNav.pop();
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n.skills.customCreatedSnackbar(name),
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: LogbookColors.aqua,
                  foregroundColor: LogbookColors.ink,
                ),
                child: Text(l10n.skills.customCreateAction),
              ),
            ],
          );
        },
      ),
    );
  }
}
