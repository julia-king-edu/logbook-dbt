import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../models/skill_models.dart';

const List<IconData> kSelectableCustomSkillIcons = [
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

Future<void> showCustomSkillEditDialog(
  BuildContext context, {
  required SkillCategory category,
  required SkillLibraryState libraryState,
  DbtSkill? skillToEdit,
  required Future<void> Function(SkillLibraryState newState) onSave,
}) async {
  await showDialog<void>(
    context: context,
    builder: (dialogCtx) => _CustomSkillDialog(
      category: category,
      libraryState: libraryState,
      skillToEdit: skillToEdit,
      onSave: onSave,
    ),
  );
}

class _CustomSkillDialog extends StatefulWidget {
  const _CustomSkillDialog({
    required this.category,
    required this.libraryState,
    this.skillToEdit,
    required this.onSave,
  });

  final SkillCategory category;
  final SkillLibraryState libraryState;
  final DbtSkill? skillToEdit;
  final Future<void> Function(SkillLibraryState newState) onSave;

  @override
  State<_CustomSkillDialog> createState() => _CustomSkillDialogState();
}

class _CustomSkillDialogState extends State<_CustomSkillDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late IconData _selectedIcon;

  @override
  void initState() {
    super.initState();
    final isEditing = widget.skillToEdit != null;
    _nameCtrl = TextEditingController(text: isEditing ? widget.skillToEdit!.name : '');
    _descCtrl = TextEditingController(text: isEditing ? widget.skillToEdit!.description : '');
    _selectedIcon = isEditing ? widget.skillToEdit!.iconData : kSelectableCustomSkillIcons.first;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isEditing = widget.skillToEdit != null;

    return AlertDialog(
      backgroundColor: LogbookColors.deepTeal,
      title: Text(
        isEditing ? l10n.skills.editCustomTitle : l10n.skills.createCustomTitle,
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
              controller: _nameCtrl,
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
              children: kSelectableCustomSkillIcons.map((icon) {
                final isSelected = icon == _selectedIcon;
                return InkWell(
                  onTap: () => setState(() => _selectedIcon = icon),
                  borderRadius: BorderRadius.circular(LogbookRadii.small),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? LogbookColors.aqua.withValues(alpha: .24)
                          : LogbookColors.panel,
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                      border: Border.all(
                        color: isSelected ? LogbookColors.aqua : Colors.transparent,
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: isSelected ? LogbookColors.aqua : LogbookColors.mint,
                      size: 22,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: LogbookGaps.medium),
            TextField(
              controller: _descCtrl,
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
          onPressed: () => Navigator.pop(context),
          child: Text(
            l10n.skills.customCancelAction,
            style: TextStyle(color: LogbookColors.muted),
          ),
        ),
        FilledButton(
          onPressed: () async {
            final name = _nameCtrl.text.trim();
            if (name.isEmpty) return;

            final libraryState = widget.libraryState;
            if (isEditing) {
              final skillToEdit = widget.skillToEdit!;
              final updatedSkill = DbtSkill(
                id: skillToEdit.id,
                category: skillToEdit.category,
                name: name,
                description: _descCtrl.text.trim(),
                iconData: _selectedIcon,
                isCustom: true,
              );

              final newCustoms = List<DbtSkill>.from(libraryState.customSkills);
              final idx = newCustoms.indexWhere((s) => s.id == skillToEdit.id);
              if (idx != -1) {
                newCustoms[idx] = updatedSkill;
              } else {
                newCustoms.add(updatedSkill);
              }

              final updated = libraryState.copyWith(customSkills: newCustoms);
              await widget.onSave(updated);

              if (context.mounted) Navigator.pop(context);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.skills.customEditedSnackbar(name)),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            } else {
              final customId = 'custom_${DateTime.now().millisecondsSinceEpoch}';
              final newSkill = DbtSkill(
                id: customId,
                category: widget.category,
                name: name,
                description: _descCtrl.text.trim(),
                iconData: _selectedIcon,
                isCustom: true,
              );

              final newCustoms = List<DbtSkill>.from(libraryState.customSkills)
                ..add(newSkill);

              final newActive = Map<SkillCategory, List<String>>.from(
                libraryState.activeSkillIds,
              );
              final list = List<String>.from(newActive[widget.category] ?? []);
              list.add(customId);
              newActive[widget.category] = list;

              final updated = libraryState.copyWith(
                activeSkillIds: newActive,
                customSkills: newCustoms,
              );

              await widget.onSave(updated);
              if (context.mounted) Navigator.pop(context);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.skills.customCreatedSnackbar(name)),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            }
          },
          style: FilledButton.styleFrom(
            backgroundColor: LogbookColors.aqua,
            foregroundColor: LogbookColors.ink,
          ),
          child: Text(isEditing ? l10n.skills.customSaveAction : l10n.skills.customCreateAction),
        ),
      ],
    );
  }
}
