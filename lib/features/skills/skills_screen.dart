import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_extras.dart';
import '../shared/app_snackbar.dart';
import 'data/predefined_skills.dart';
import 'models/skill_models.dart';
import 'widgets/add_skill_sheet.dart';
import 'widgets/custom_skill_dialog.dart';
import 'widgets/skill_guidance_sheet.dart';
import 'widgets/skillskette_sheet.dart';

/// Skills library tab featuring the 4-slot Skillskette, search/favorites
/// filtering, guided chain execution, and interactive skill exercises.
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
  int _activeTabIndex = 0; // 0: High Tension, 1: Dissociation

  SkillLibraryState get _libraryState => widget.config.skillsLibrary;

  Future<void> _updateLibraryState(SkillLibraryState newState) async {
    setState(() {
      widget.config.skillsLibrary = newState;
    });
    await widget.database.saveConfig(widget.config);
  }

  Map<SkillCategory, List<String>> _activeMapForTab(bool isDissociation) =>
      isDissociation
          ? _libraryState.dissociationActiveSkillIds
          : _libraryState.activeSkillIds;

  List<String> _chainForTab(bool isDissociation) => isDissociation
      ? _libraryState.dissociationSkillskette
      : _libraryState.skillskette;

  List<DbtSkill> _skillsForCategory(
    SkillCategory category, {
    required bool isDissociation,
  }) {
    final activeIds = _activeMapForTab(isDissociation)[category] ?? [];
    final result = <DbtSkill>[];
    for (final id in activeIds) {
      final s = PredefinedSkills.findById(
        id,
        customSkills: _libraryState.customSkills,
      );
      if (s != null) {
        result.add(s);
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showDissociation = widget.config.showDissociationDiary;

    if (!showDissociation && _activeTabIndex != 0) {
      _activeTabIndex = 0;
    }

    final isDissociation = showDissociation && _activeTabIndex == 1;
    final crisisSkills = _skillsForCategory(
      SkillCategory.crisis,
      isDissociation: isDissociation,
    );
    final stressToleranceSkills = _skillsForCategory(
      SkillCategory.stressTolerance,
      isDissociation: isDissociation,
    );
    final emotionSkills = _skillsForCategory(
      SkillCategory.emotion,
      isDissociation: isDissociation,
    );
    final mindfulnessSkills = _skillsForCategory(
      SkillCategory.mindfulness,
      isDissociation: isDissociation,
    );

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        _buildSkillsketteSection(l10n),
        if (showDissociation) ...[
          const SizedBox(height: LogbookGaps.small),
          _buildSkillsModeTabBar(l10n),
        ],
        const SizedBox(height: LogbookGaps.medium),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.crisis,
          title: l10n.skills.crisisCategoryTitle,
          subtitle: l10n.skills.crisisCategorySubtitle,
          displaySkills: crisisSkills,
          isDissociation: isDissociation,
        ),
        const SizedBox(height: LogbookGaps.section),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.stressTolerance,
          title: l10n.skills.stressToleranceCategoryTitle,
          subtitle: l10n.skills.stressToleranceCategorySubtitle,
          displaySkills: stressToleranceSkills,
          isDissociation: isDissociation,
        ),
        const SizedBox(height: LogbookGaps.section),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.emotion,
          title: l10n.skills.emotionCategoryTitle,
          subtitle: l10n.skills.emotionCategorySubtitle,
          displaySkills: emotionSkills,
          isDissociation: isDissociation,
        ),
        const SizedBox(height: LogbookGaps.section),
        _buildCategorySection(
          l10n: l10n,
          category: SkillCategory.mindfulness,
          title: l10n.skills.mindfulnessCategoryTitle,
          subtitle: l10n.skills.mindfulnessCategorySubtitle,
          displaySkills: mindfulnessSkills,
          isDissociation: isDissociation,
        ),
      ],
    );
  }

  Widget _buildSkillsModeTabBar(AppLocalizations l10n) {
    Widget buildTabButton({
      required int index,
      required String label,
      required IconData icon,
      required Color color,
    }) {
      final isSelected = _activeTabIndex == index;
      return Expanded(
        child: InkWell(
          key: ValueKey(index == 0 ? 'skills_tab_high_tension' : 'skills_tab_dissociation'),
          onTap: () => setState(() => _activeTabIndex = index),
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? color.withValues(alpha: .16)
                  : LogbookColors.panel,
              borderRadius: BorderRadius.circular(LogbookRadii.medium),
              border: Border.all(
                color: isSelected ? color : LogbookColors.panelLight,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: isSelected ? color : LogbookColors.muted,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isSelected ? LogbookColors.mint : LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      fontWeight:
                          isSelected ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        buildTabButton(
          index: 0,
          label: l10n.skills.tabHighTension,
          icon: Icons.show_chart_rounded,
          color: LogbookColors.purple,
        ),
        const SizedBox(width: LogbookGaps.small),
        buildTabButton(
          index: 1,
          label: l10n.skills.tabDissociation,
          icon: Icons.blur_on_rounded,
          color: LogbookColors.amber,
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Skillskette Section
  // ---------------------------------------------------------------------------
  Widget _buildSkillsketteSection(AppLocalizations l10n) {
    final showDissociation = widget.config.showDissociationDiary;

    return Column(
      children: [
        _buildSingleSkillsketteCard(
          l10n: l10n,
          title: showDissociation
              ? l10n.skills.chainHighStressTitle
              : l10n.skills.chainTitle,
          chain: _libraryState.skillskette,
          accentColor: LogbookColors.purple,
          accentIcon: Icons.show_chart_rounded,
          showDividerAfterSlot3: true,
          isDissociation: false,
        ),
        if (showDissociation) ...[
          const SizedBox(height: LogbookGaps.small),
          _buildSingleSkillsketteCard(
            l10n: l10n,
            title: l10n.skills.chainDissociationTitle,
            chain: _libraryState.dissociationSkillskette,
            accentColor: LogbookColors.amber,
            accentIcon: Icons.blur_on_rounded,
            showDividerAfterSlot3: true,
            isDissociation: true,
          ),
        ],
      ],
    );
  }

  Widget _buildSingleSkillsketteCard({
    required AppLocalizations l10n,
    required String title,
    required List<String> chain,
    required Color accentColor,
    required IconData accentIcon,
    required bool showDividerAfterSlot3,
    required bool isDissociation,
  }) {
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: accentColor.withValues(alpha: .35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(accentIcon, color: accentColor, size: 20),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textMedium,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          Builder(
            builder: (context) {
              final slotCount =
                  chain.length >= 5 && chain[4].isNotEmpty ? 5 : 4;
              return Row(
                children: [
                  for (int i = 0; i < slotCount; i++) ...[
                    if (showDividerAfterSlot3 && i == 3) ...[
                      Container(
                        width: 2,
                        height: 50,
                        margin: const EdgeInsets.symmetric(
                          horizontal: LogbookGaps.small,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: .45),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ],
                    Expanded(
                      child: _buildSkillsketteSlot(
                        l10n,
                        i,
                        i < chain.length ? chain[i] : '',
                        accentColor,
                        isDissociation: isDissociation,
                      ),
                    ),
                    if (i < slotCount - 1 && (!showDividerAfterSlot3 || i != 2))
                      const SizedBox(width: LogbookGaps.small),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsketteSlot(
    AppLocalizations l10n,
    int slotIndex,
    String skillId,
    Color accentColor, {
    required bool isDissociation,
  }) {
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
      onLongPress: (slotIndex == 4 && isAssigned)
          ? () => _clearSlot5(l10n, isDissociation: isDissociation)
          : null,
      borderRadius: BorderRadius.circular(LogbookRadii.medium),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        decoration: BoxDecoration(
          color: isAssigned
              ? accentColor.withValues(alpha: .12)
              : LogbookColors.panel,
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          border: Border.all(
            color: isAssigned ? accentColor : LogbookColors.panelLight,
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
                    color: accentColor,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  skill?.iconData ?? Icons.add_circle_outline_rounded,
                  color: isAssigned ? accentColor : LogbookColors.muted,
                  size: 16,
                ),
              ],
            ),
            const SizedBox(height: 2),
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

  Future<void> _clearSlot5(
    AppLocalizations l10n, {
    required bool isDissociation,
  }) async {
    final chain = List<String>.from(_chainForTab(isDissociation));
    if (chain.length < 5 || chain[4].isEmpty) return;
    final previousId = chain[4];
    chain[4] = '';
    final updated = isDissociation
        ? _libraryState.copyWith(dissociationSkillskette: chain)
        : _libraryState.copyWith(skillskette: chain);
    await _updateLibraryState(updated);
    if (!mounted) return;
    showAppSnackBar(
      context,
      l10n.skills.slotUnassigned,
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () async {
          final restore = List<String>.from(_chainForTab(isDissociation));
          while (restore.length < 5) {
            restore.add('');
          }
          restore[4] = previousId;
          await _updateLibraryState(
            isDissociation
                ? _libraryState.copyWith(dissociationSkillskette: restore)
                : _libraryState.copyWith(skillskette: restore),
          );
        },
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
    required List<DbtSkill> displaySkills,
    required bool isDissociation,
  }) {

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
                isDissociation: isDissociation,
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
            _buildSkillCard(skill, l10n, isDissociation: isDissociation),
            const SizedBox(height: LogbookGaps.small),
          ],
      ],
    );
  }

  Widget _buildSkillCard(
    DbtSkill skill,
    AppLocalizations l10n, {
    required bool isDissociation,
  }) {
    final activeChain = _chainForTab(isDissociation);
    final isInChain = activeChain.contains(skill.id);
    final accentColor =
        isDissociation ? LogbookColors.amber : LogbookColors.purple;
    final accentIcon =
        isDissociation ? Icons.blur_on_rounded : Icons.show_chart_rounded;
    final assignTooltip = isDissociation
        ? l10n.skills.assignToDissociationTooltip
        : l10n.skills.assignToHighStressTooltip;
    final borderColor = isInChain
        ? accentColor.withValues(alpha: .6)
        : LogbookColors.panelLight;

    return InkWell(
      onTap: () => showSkillGuidanceSheet(
        context,
        skill: skill,
        libraryState: _libraryState,
        onSave: _updateLibraryState,
      ),
      onLongPress: skill.isCustom
          ? () => showCustomSkillEditDialog(
                context,
                category: skill.category,
                libraryState: _libraryState,
                skillToEdit: skill,
                onSave: _updateLibraryState,
              )
          : null,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      child: Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: borderColor),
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
            IconButton(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.all(6),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              icon: Icon(
                accentIcon,
                color: isInChain ? accentColor : LogbookColors.muted,
                size: 20,
              ),
              tooltip: assignTooltip,
              onPressed: () => showSkillsketteAssignmentSheet(
                context,
                skill: skill,
                libraryState: _libraryState,
                onSave: _updateLibraryState,
                isDissociation: isDissociation,
              ),
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.all(6),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              icon: Icon(
                Icons.archive_outlined,
                color: isInChain
                    ? LogbookColors.muted.withValues(alpha: .3)
                    : LogbookColors.muted,
                size: 20,
              ),
              tooltip: isInChain
                  ? l10n.favoritedCannotBeArchivedTooltip
                  : l10n.archiveSkillTooltip,
              onPressed: isInChain
                  ? null
                  : () => _archiveSkill(
                        skill,
                        l10n,
                        isDissociation: isDissociation,
                      ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _archiveSkill(
    DbtSkill skill,
    AppLocalizations l10n, {
    required bool isDissociation,
  }) async {
    final activeMap = Map<SkillCategory, List<String>>.from(
      _activeMapForTab(isDissociation),
    );
    final list = List<String>.from(activeMap[skill.category] ?? []);
    list.remove(skill.id);
    activeMap[skill.category] = list;

    final updated = isDissociation
        ? _libraryState.copyWith(dissociationActiveSkillIds: activeMap)
        : _libraryState.copyWith(activeSkillIds: activeMap);
    await _updateLibraryState(updated);

    if (!mounted) return;
    showAppSnackBar(
      context,
      l10n.skillArchivedSnackbar(skill.localizedName(l10n)),
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () async {
          final restoreMap = Map<SkillCategory, List<String>>.from(
            _activeMapForTab(isDissociation),
          );
          final rList = List<String>.from(restoreMap[skill.category] ?? []);
          if (!rList.contains(skill.id)) {
            rList.add(skill.id);
            restoreMap[skill.category] = rList;
            await _updateLibraryState(
              isDissociation
                  ? _libraryState.copyWith(
                      dissociationActiveSkillIds: restoreMap,
                    )
                  : _libraryState.copyWith(activeSkillIds: restoreMap),
            );
          }
        },
      ),
    );
  }
}
