import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import 'data/predefined_skills.dart';
import 'models/skill_models.dart';
import 'widgets/add_skill_sheet.dart';
import 'widgets/custom_skill_dialog.dart';
import 'widgets/skill_guidance_sheet.dart';
import 'widgets/skillskette_sheet.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({
    super.key,
    required this.config,
    required this.database,
  });

  final LogbookConfig config;
  final LogbookDatabase database;

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  SkillLibraryState get _libraryState => widget.config.skillsLibrary;

  Future<void> _updateLibraryState(SkillLibraryState newState) async {
    setState(() {
      widget.config.skillsLibrary = newState;
    });
    await widget.database.saveConfig(widget.config);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        _buildSkillsketteSection(l10n),
        const SizedBox(height: LogbookGaps.section),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.crisis,
          title: l10n.skills.crisisCategoryTitle,
          subtitle: l10n.skills.crisisCategorySubtitle,
        ),
        const SizedBox(height: LogbookGaps.section),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.emotion,
          title: l10n.skills.emotionCategoryTitle,
          subtitle: l10n.skills.emotionCategorySubtitle,
        ),
        const SizedBox(height: LogbookGaps.section),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.mindfulness,
          title: l10n.skills.mindfulnessCategoryTitle,
          subtitle: l10n.skills.mindfulnessCategorySubtitle,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Skillskette Section
  // ---------------------------------------------------------------------------
  Widget _buildSkillsketteSection(AppLocalizations l10n) {
    final chain = _libraryState.skillskette;

    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.link_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.skills.chainTitle,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textLarge,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.tiny),
          Text(
            l10n.skills.chainSubtitle,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.35,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Row(
            children: [
              for (int i = 0; i < 4; i++) ...[
                Expanded(
                  child: _buildSkillsketteSlot(
                    l10n,
                    i,
                    i < chain.length ? chain[i] : '',
                  ),
                ),
                if (i < 3) const SizedBox(width: LogbookGaps.small),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsketteSlot(
    AppLocalizations l10n,
    int slotIndex,
    String skillId,
  ) {
    final skill = skillId.isNotEmpty
        ? PredefinedSkills.findById(
            skillId,
            customSkills: _libraryState.customSkills,
          )
        : null;

    final isAssigned = skill != null;

    return InkWell(
      onTap: () {
        if (skill != null) {
          showSkillGuidanceSheet(
            context,
            skill: skill,
            libraryState: _libraryState,
            onSave: _updateLibraryState,
          );
        }
      },
      borderRadius: BorderRadius.circular(LogbookRadii.medium),
      child: Container(
        height: 82,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        decoration: BoxDecoration(
          color: isAssigned
              ? LogbookColors.aqua.withValues(alpha: .12)
              : LogbookColors.panel,
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          border: Border.all(
            color: isAssigned ? LogbookColors.aqua : LogbookColors.panelLight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${slotIndex + 1}',
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  skill?.iconData ?? Icons.add_circle_outline_rounded,
                  color: isAssigned ? LogbookColors.aqua : LogbookColors.muted,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              skill?.localizedName(l10n) ?? 'Slot ${slotIndex + 1}',
              style: TextStyle(
                color: isAssigned ? LogbookColors.mint : LogbookColors.muted,
                fontWeight: isAssigned ? FontWeight.w700 : FontWeight.w500,
                fontSize: LogbookFontSizes.textTiny,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Category Section
  // ---------------------------------------------------------------------------
  Widget _buildCategorySection({
    required AppLocalizations l10n,
    required SkillCategory category,
    required String title,
    required String subtitle,
  }) {
    final activeIds = _libraryState.activeSkillIds[category] ?? [];
    final activeSkills = <DbtSkill>[];

    for (final id in activeIds) {
      final s = PredefinedSkills.findById(
        id,
        customSkills: _libraryState.customSkills,
      );
      if (s != null) {
        activeSkills.add(s);
      }
    }

    final displaySkills = activeSkills;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textLarge,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.add_circle_rounded, color: LogbookColors.aqua, size: 28),
              tooltip: l10n.skills.addSkillTooltip,
              onPressed: () => showAddSkillSheet(
                context,
                category: category,
                libraryState: _libraryState,
                onSave: _updateLibraryState,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        if (displaySkills.isEmpty)
          Container(
            padding: LogbookInsets.card,
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Text(
              l10n.skills.emptyCategory,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          )
        else
          for (final skill in displaySkills) ...[
            _buildSkillCard(skill, l10n),
            const SizedBox(height: LogbookGaps.small),
          ],
      ],
    );
  }

  Widget _buildSkillCard(DbtSkill skill, AppLocalizations l10n) {
    final isFavorited = _libraryState.skillskette.contains(skill.id);

    return InkWell(
      onTap: () => showSkillGuidanceSheet(
        context,
        skill: skill,
        libraryState: _libraryState,
        onSave: _updateLibraryState,
      ),
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      child: Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(
            color: isFavorited
                ? LogbookColors.aqua.withValues(alpha: .6)
                : LogbookColors.panelLight,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
              ),
              child: Icon(skill.iconData, color: LogbookColors.aqua, size: 20),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          skill.localizedName(l10n),
                          style: TextStyle(
                            color: LogbookColors.mint,
                            fontSize: LogbookFontSizes.textMedium,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (skill.isCustom) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: LogbookColors.panel,
                            borderRadius:
                                BorderRadius.circular(LogbookRadii.small),
                          ),
                          child: Text(
                            l10n.skills.customBadge,
                            style: TextStyle(
                              color: LogbookColors.muted,
                              fontSize: LogbookFontSizes.textTiny,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    skill.localizedDescription(l10n),
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            if (skill.isCustom)
              IconButton(
                icon: Icon(Icons.edit_outlined, color: LogbookColors.aqua, size: 20),
                tooltip: l10n.edit,
                onPressed: () => showCustomSkillEditDialog(
                  context,
                  category: skill.category,
                  libraryState: _libraryState,
                  skillToEdit: skill,
                  onSave: _updateLibraryState,
                ),
              ),
            IconButton(
              icon: Icon(
                isFavorited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: isFavorited ? LogbookColors.coral : LogbookColors.muted,
              ),
              tooltip: l10n.skills.assignToChainTooltip,
              onPressed: () => showSkillsketteAssignmentSheet(
                context,
                skill: skill,
                libraryState: _libraryState,
                onSave: _updateLibraryState,
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.archive_outlined,
                color: isFavorited
                    ? LogbookColors.muted.withValues(alpha: .3)
                    : LogbookColors.muted,
                size: 20,
              ),
              tooltip: isFavorited
                  ? l10n.favoritedCannotBeArchivedTooltip
                  : l10n.archiveSkillTooltip,
              onPressed: isFavorited ? null : () => _archiveSkill(skill, l10n),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _archiveSkill(DbtSkill skill, AppLocalizations l10n) async {
    final activeMap = Map<SkillCategory, List<String>>.from(
      _libraryState.activeSkillIds,
    );
    final list = List<String>.from(activeMap[skill.category] ?? []);
    list.remove(skill.id);
    activeMap[skill.category] = list;

    final updated = _libraryState.copyWith(activeSkillIds: activeMap);
    await _updateLibraryState(updated);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.skillArchivedSnackbar(skill.localizedName(l10n))),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () async {
            final restoreMap = Map<SkillCategory, List<String>>.from(
              _libraryState.activeSkillIds,
            );
            final rList = List<String>.from(restoreMap[skill.category] ?? []);
            if (!rList.contains(skill.id)) {
              rList.add(skill.id);
              restoreMap[skill.category] = rList;
              await _updateLibraryState(
                _libraryState.copyWith(activeSkillIds: restoreMap),
              );
            }
          },
        ),
      ),
    );
  }
}
