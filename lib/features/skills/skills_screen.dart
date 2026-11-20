import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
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
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _favoritesOnly = false;

  SkillLibraryState get _libraryState => widget.config.skillsLibrary;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _updateLibraryState(SkillLibraryState newState) async {
    setState(() {
      widget.config.skillsLibrary = newState;
    });
    await widget.database.saveConfig(widget.config);
  }

  List<DbtSkill> _filteredSkillsForCategory(
    SkillCategory category,
    AppLocalizations l10n,
  ) {
    final activeIds = _libraryState.activeSkillIds[category] ?? [];
    final q = _searchQuery.trim().toLowerCase();
    final result = <DbtSkill>[];
    for (final id in activeIds) {
      final s = PredefinedSkills.findById(
        id,
        customSkills: _libraryState.customSkills,
      );
      if (s == null) continue;
      if (_favoritesOnly && !_libraryState.skillskette.contains(s.id)) {
        continue;
      }
      if (q.isNotEmpty) {
        final name = s.localizedName(l10n).toLowerCase();
        final desc = s.localizedDescription(l10n).toLowerCase();
        if (!name.contains(q) && !desc.contains(q)) continue;
      }
      result.add(s);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isFiltering = _searchQuery.trim().isNotEmpty || _favoritesOnly;
    final crisisSkills = _filteredSkillsForCategory(SkillCategory.crisis, l10n);
    final stressToleranceSkills =
        _filteredSkillsForCategory(SkillCategory.stressTolerance, l10n);
    final emotionSkills =
        _filteredSkillsForCategory(SkillCategory.emotion, l10n);
    final mindfulnessSkills =
        _filteredSkillsForCategory(SkillCategory.mindfulness, l10n);
    final anyVisible = !isFiltering ||
        crisisSkills.isNotEmpty ||
        stressToleranceSkills.isNotEmpty ||
        emotionSkills.isNotEmpty ||
        mindfulnessSkills.isNotEmpty;

    return ListView(
      padding: LogbookInsets.screen,
      children: [
        _buildSkillsketteSection(l10n),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: l10n.searchSkillsHint,
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: LogbookColors.muted,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  isDense: true,
                  filled: true,
                  fillColor: LogbookColors.deepTeal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            FilterChip(
              selected: _favoritesOnly,
              onSelected: (selected) =>
                  setState(() => _favoritesOnly = selected),
              avatar: Icon(
                _favoritesOnly
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                size: 16,
                color: _favoritesOnly ? LogbookColors.aqua : LogbookColors.muted,
              ),
              label: Text(
                l10n.favoritesFilterLabel,
                style: TextStyle(
                  fontSize: LogbookFontSizes.textSmall,
                  color:
                      _favoritesOnly ? LogbookColors.mint : LogbookColors.muted,
                ),
              ),
              backgroundColor: LogbookColors.deepTeal,
              selectedColor: LogbookColors.aqua.withValues(alpha: .18),
              side: BorderSide(
                color: _favoritesOnly
                    ? LogbookColors.aqua
                    : LogbookColors.panelLight,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.section),
        if (!anyVisible)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text(
                l10n.noMatchingSkills,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
          ),
        if (!isFiltering || crisisSkills.isNotEmpty) ...[
          _buildCategorySection(
            l10n: l10n,
            category: SkillCategory.crisis,
            title: l10n.skills.crisisCategoryTitle,
            subtitle: l10n.skills.crisisCategorySubtitle,
            displaySkills: crisisSkills,
          ),
          const SizedBox(height: LogbookGaps.section),
        ],
        if (!isFiltering || stressToleranceSkills.isNotEmpty) ...[
          _buildCategorySection(
            l10n: l10n,
            category: SkillCategory.stressTolerance,
            title: l10n.skills.stressToleranceCategoryTitle,
            subtitle: l10n.skills.stressToleranceCategorySubtitle,
            displaySkills: stressToleranceSkills,
          ),
          const SizedBox(height: LogbookGaps.section),
        ],
        if (!isFiltering || emotionSkills.isNotEmpty) ...[
          _buildCategorySection(
            l10n: l10n,
            category: SkillCategory.emotion,
            title: l10n.skills.emotionCategoryTitle,
            subtitle: l10n.skills.emotionCategorySubtitle,
            displaySkills: emotionSkills,
          ),
          const SizedBox(height: LogbookGaps.section),
        ],
        if (!isFiltering || mindfulnessSkills.isNotEmpty)
          _buildCategorySection(
            l10n: l10n,
            category: SkillCategory.mindfulness,
            title: l10n.skills.mindfulnessCategoryTitle,
            subtitle: l10n.skills.mindfulnessCategorySubtitle,
            displaySkills: mindfulnessSkills,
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
              if (chain.isNotEmpty)
                TextButton.icon(
                  style: TextButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor: LogbookColors.aqua.withValues(alpha: .15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                    ),
                  ),
                  onPressed: () => _startSkillsketteGuide(l10n),
                  icon: Icon(
                    Icons.play_arrow_rounded,
                    size: 16,
                    color: LogbookColors.aqua,
                  ),
                  label: Text(
                    l10n.startSkillChain,
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textSmall,
                      fontWeight: FontWeight.w700,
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
          Builder(
            builder: (context) {
              final slotCount =
                  chain.length >= 5 && chain[4].isNotEmpty ? 5 : 4;
              return Row(
                children: [
                  for (int i = 0; i < slotCount; i++) ...[
                    if (i == 3) ...[
                      Container(
                        width: 2,
                        height: 72,
                        margin: const EdgeInsets.symmetric(
                          horizontal: LogbookGaps.medium,
                        ),
                        decoration: BoxDecoration(
                          color: LogbookColors.mint.withValues(alpha: .45),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ],
                    Expanded(
                      child: _buildSkillsketteSlot(
                        l10n,
                        i,
                        i < chain.length ? chain[i] : '',
                      ),
                    ),
                    if (i < slotCount - 1 && i != 2)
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

  void _startSkillsketteGuide(AppLocalizations l10n) {
    final chainSkills = <DbtSkill>[];
    for (final id in _libraryState.skillskette) {
      final skill = PredefinedSkills.findById(
        id,
        customSkills: _libraryState.customSkills,
      );
      if (skill != null) chainSkills.add(skill);
    }
    if (chainSkills.isEmpty) return;

    var currentIndex = 0;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final skill = chainSkills[currentIndex];
          return AlertDialog(
            backgroundColor: LogbookColors.deepTeal,
            title: Row(
              children: [
                Icon(skill.iconData, color: LogbookColors.aqua),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    skill.localizedName(l10n),
                    style: TextStyle(color: LogbookColors.mint),
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.skillChainStepOf(currentIndex + 1, chainSkills.length),
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: LogbookGaps.small),
                Text(
                  skill.localizedDescription(l10n),
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textMedium,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: LogbookGaps.medium),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    showSkillGuidanceSheet(
                      this.context,
                      skill: skill,
                      libraryState: _libraryState,
                      onSave: _updateLibraryState,
                    );
                  },
                  icon: const Icon(Icons.open_in_new_rounded, size: 16),
                  label: Text(l10n.openSkillGuide),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: currentIndex > 0
                    ? () => setDialogState(() => currentIndex--)
                    : null,
                child: Text(l10n.previousStep),
              ),
              if (currentIndex < chainSkills.length - 1)
                FilledButton(
                  onPressed: () => setDialogState(() => currentIndex++),
                  child: Text(l10n.nextStep),
                )
              else
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.done),
                ),
            ],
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
    showAppSnackBar(
      context,
      l10n.skillArchivedSnackbar(skill.localizedName(l10n)),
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
    );
  }
}
