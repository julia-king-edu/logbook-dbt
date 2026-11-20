import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/app_snackbar.dart';
import '../data/predefined_skills.dart';
import '../models/skill_models.dart';
import 'custom_skill_dialog.dart';

Future<void> showSkillGuidanceSheet(
  BuildContext context, {
  required DbtSkill skill,
  required SkillLibraryState libraryState,
  required Future<void> Function(SkillLibraryState newState) onSave,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _SkillGuidanceSheet(
      skill: skill,
      libraryState: libraryState,
      onSave: onSave,
    ),
  );
}

class _SkillGuidanceSheet extends StatefulWidget {
  const _SkillGuidanceSheet({
    required this.skill,
    required this.libraryState,
    required this.onSave,
  });

  final DbtSkill skill;
  final SkillLibraryState libraryState;
  final Future<void> Function(SkillLibraryState newState) onSave;

  @override
  State<_SkillGuidanceSheet> createState() => _SkillGuidanceSheetState();
}

class _StreamLeaf {
  _StreamLeaf({
    required this.id,
    required this.thought,
    required this.createdAtMs,
    required this.laneFraction,
  });
  final String id;
  final String thought;
  final int createdAtMs;
  final double laneFraction;
}

class _SkillGuidanceSheetState extends State<_SkillGuidanceSheet>
    with TickerProviderStateMixin {
  // Paced Breathing Controller (10s full loop: 3s inhale, 1s hold, 5s exhale, 1s hold)
  AnimationController? _breathingController;
  bool _breathingRunning = false;

  // Stream animation controller for Leaves on Stream
  AnimationController? _streamController;
  final List<_StreamLeaf> _activeStreamLeaves = [];

  // General Timer
  Timer? _activeTimer;
  int _timerRemainingSeconds = 0;
  int _timerTotalSeconds = 0;
  bool _timerRunning = false;

  // Hirn-Flick-Flacks / Ablenkung state
  int _mathStartVal = 25;
  int _mathSubtrahend = 3;
  int _distractionMode = 0; // 0: math, 1: words, 2: mini-runner
  int _wordLetterIndex = 0;
  int _wordCategoryIndex = 0;

  // Rhythmic eye-movement animation (used in Starke Sinnesreize)
  AnimationController? _eyeController;

  // Pro-Contra 2x2 matrices state
  final Map<String, TextEditingController> _prosConsControllers = {};
  Timer? _prosConsDebounce;

  // Sensory stimuli tab
  String _selectedSense = 'alle';
  bool _showAllSensoryItems = false;
  bool _showAllPhysicalItems = false;
  late SkillLibraryState _libraryState;

  // Grounding 5-4-3-2-1 check state
  final Set<String> _checkedGrounding = {};

  // STOP skill step
  int _stopStep = 0;

  // Problem & Solution Analysis / Four Steps step
  int _problemSolutionStep = 0;
  int _fourStepsIndex = 0;

  // PMR state
  int _pmrPhase = 0; // 0: bereit, 1: 5s anspannen, 2: 15s loslassen
  int _pmrRemaining = 0;
  int _pmrBodyPartIndex = 0;

  // Opposite action selected emotion
  String? _selectedOppositeEmotionKey;

  // Leaves on stream
  final TextEditingController _leafThoughtCtrl = TextEditingController();

  // Breath awareness counter
  int _breathCount = 1;

  // Bodyscan step
  int _bodyscanIndex = 0;

  @override
  void initState() {
    super.initState();
    _libraryState = widget.libraryState;
    if (widget.skill.id == 'paced_breathing') {
      _breathingController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 10),
      );
    } else if (widget.skill.id == 'leaves_on_stream') {
      _streamController = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 1),
      )..repeat();
    } else if (widget.skill.id == 'distraction_math') {
      _randomizeDistraction();
    } else if (widget.skill.id == 'sensory_stimuli') {
      _eyeController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1400),
      );
    } else if (widget.skill.id == 'pros_cons') {
      const keys = [
        'prob_short_pro',
        'prob_short_con',
        'prob_long_pro',
        'prob_long_con',
        'skill_short_pro',
        'skill_short_con',
        'skill_long_pro',
        'skill_long_con',
      ];
      for (final k in keys) {
        _prosConsControllers[k] = TextEditingController(
          text: _libraryState.prosConsNotes[k] ?? '',
        );
      }
    }
  }

  void _randomizeDistraction() {
    final rng = Random();
    _distractionMode = rng.nextInt(3);
    _mathStartVal = rng.nextInt(21) + 20;
    _mathSubtrahend = 3 + rng.nextInt(7); // 3..9
    _wordLetterIndex = rng.nextInt(1000);
    _wordCategoryIndex = rng.nextInt(1000);
  }

  @override
  void dispose() {
    _breathingController?.dispose();
    _streamController?.dispose();
    _eyeController?.dispose();
    _activeTimer?.cancel();
    _prosConsDebounce?.cancel();
    for (final c in _prosConsControllers.values) {
      c.dispose();
    }
    _leafThoughtCtrl.dispose();
    super.dispose();
  }

  void _startTimer(int seconds) {
    _activeTimer?.cancel();
    _eyeController?.repeat(reverse: true);
    setState(() {
      _timerTotalSeconds = seconds;
      _timerRemainingSeconds = seconds;
      _timerRunning = true;
    });

    _activeTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerRemainingSeconds > 1) {
        setState(() {
          _timerRemainingSeconds--;
        });
      } else {
        timer.cancel();
        _eyeController?.stop();
        setState(() {
          _timerRemainingSeconds = 0;
          _timerRunning = false;
        });
      }
    });
  }

  void _stopTimer() {
    _activeTimer?.cancel();
    _eyeController?.stop();
    setState(() {
      _timerRunning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Padding(
          padding: LogbookInsets.dialog,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(l10n),
              const SizedBox(height: LogbookGaps.small),
              if (widget.skill.localizedDescription(l10n).isNotEmpty) ...[
                Text(
                  widget.skill.localizedDescription(l10n),
                  style: TextStyle(
                    color: LogbookColors.mint.withValues(alpha: 0.95),
                    fontSize: 16.5,
                    height: 1.45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: LogbookGaps.medium),
              ],
              Expanded(
                child: SingleChildScrollView(
                  child: _buildSkillContent(l10n),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .15),
            borderRadius: BorderRadius.circular(LogbookRadii.medium),
          ),
          child: Icon(widget.skill.iconData, color: LogbookColors.aqua, size: 24),
        ),
        const SizedBox(width: LogbookGaps.small),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.skill.localizedName(l10n),
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textLarge,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.skills.categoryBadge(widget.skill.category),
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontSize: LogbookFontSizes.textTiny,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(Icons.close_rounded, color: LogbookColors.muted),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _buildSkillContent(AppLocalizations l10n) {
    if (widget.skill.isCustom) {
      return _buildCustomSkillContent(l10n);
    }

    return switch (widget.skill.id) {
      'sensory_stimuli' => _buildSensoryStimuliContent(l10n),
      'paced_breathing' => _buildPacedBreathingContent(l10n),
      'wallsits' => _buildPhysicalActivityContent(l10n),
      'distraction_math' => _buildDistractionMathContent(l10n),
      'stop_skill' => _buildStopSkillContent(l10n),
      'pmr' => _buildPmrContent(l10n),
      'grounding_54321' => _buildGroundingContent(l10n),
      'improve_moment' => _buildImproveMomentContent(l10n),
      'what_makes_difference' => _buildWhatMakesDifferenceContent(l10n),
      'pros_cons' => _buildProsConsContent(l10n),
      'problem_solution_analysis' => _buildProblemSolutionAnalysisContent(l10n),
      'opposite_action' => _buildOppositeActionContent(l10n),
      'check_facts' => _buildCheckFactsContent(l10n),
      'emotion_wave' => _buildEmotionWaveContent(l10n),
      'radical_acceptance' => _buildRadicalAcceptanceContent(l10n),
      'willingness' => _buildWillingnessContent(l10n),
      'half_smile' => _buildHalfSmileContent(l10n),
      'four_steps_new_way' => _buildFourStepsNewWayContent(l10n),
      'positive_events' => _buildPositiveEventsContent(l10n),
      'wise_mind' => _buildWiseMindContent(l10n),
      'connection_tether' => _buildConnectionTetherContent(l10n),
      'just_notice' => _buildJustNoticeContent(l10n),
      'describe_facts' => _buildDescribeFactsContent(l10n),
      'one_mindfully' => _buildOneMindfullyContent(l10n),
      'bodyscan' => _buildBodyscanContent(l10n),
      'breath_awareness' => _buildBreathAwarenessContent(l10n),
      'leaves_on_stream' => _buildLeavesOnStreamContent(l10n),
      _ => _buildGenericPredefinedContent(l10n),
    };
  }

  // ---------------------------------------------------------------------------
  // Custom Skill
  // ---------------------------------------------------------------------------
  Widget _buildCustomSkillContent(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.skills.customInstructionsTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontSize: LogbookFontSizes.textSmall,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                widget.skill.description.isNotEmpty
                    ? widget.skill.description
                    : l10n.skills.customNoDesc,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: 16.5,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.large),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: () async {
                final nav = Navigator.of(context);
                await showCustomSkillEditDialog(
                  context,
                  category: widget.skill.category,
                  libraryState: _libraryState,
                  skillToEdit: widget.skill,
                  onSave: widget.onSave,
                );
                if (mounted) nav.pop();
              },
              icon: Icon(Icons.edit_outlined, color: LogbookColors.aqua),
              label: Text(
                l10n.edit,
                style: TextStyle(color: LogbookColors.aqua),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            OutlinedButton.icon(
              onPressed: () async {
                final newActive = Map<SkillCategory, List<String>>.from(
                  _libraryState.activeSkillIds,
                );
                final list = List<String>.from(newActive[widget.skill.category] ?? []);
                list.remove(widget.skill.id);
                newActive[widget.skill.category] = list;

                final newCustoms = List<DbtSkill>.from(
                  _libraryState.customSkills,
                )..removeWhere((s) => s.id == widget.skill.id);

                final newChain = List<String>.from(_libraryState.skillskette);
                for (int i = 0; i < newChain.length; i++) {
                  if (newChain[i] == widget.skill.id) {
                    newChain[i] = '';
                  }
                }

                final updated = _libraryState.copyWith(
                  activeSkillIds: newActive,
                  customSkills: newCustoms,
                  skillskette: newChain,
                );

                await widget.onSave(updated);
                if (mounted) {
                  Navigator.pop(context);
                  showAppSnackBar(
                    context,
                    l10n.skills.customDeletedSnackbar(widget.skill.name),
                  );
                }
              },
              icon: Icon(Icons.delete_outline_rounded, color: LogbookColors.coral),
              label: Text(
                l10n.skills.customDeleteAction,
                style: TextStyle(color: LogbookColors.coral),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Starke Sinnesreize (Sensory stimuli)
  // ---------------------------------------------------------------------------
  List<SenseItem> _mergedSubItems(
    String parentSkillId,
    List<SenseItem> predefined,
  ) {
    final custom = _libraryState.customSenseItems
        .where((c) => c.parentSkillId == parentSkillId)
        .map(
          (c) => SenseItem(
            id: c.id,
            sense: c.sense,
            title: c.title,
            description: c.description,
            icon: parentSkillId == 'wallsits'
                ? Icons.directions_run_rounded
                : Icons.bolt_rounded,
            timerSeconds: c.timerSeconds,
          ),
        );
    return [...predefined, ...custom];
  }

  Future<void> _showAddCustomSubSkillDialog({
    required String parentSkillId,
    required AppLocalizations l10n,
  }) async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final timerCtrl = TextEditingController();
    String selectedSense = parentSkillId == 'wallsits'
        ? 'aktivität'
        : (_selectedSense == 'alle' ? 'spüren' : _selectedSense);

    final created = await showDialog<CustomSubSkillItem>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: LogbookColors.panel,
          title: Text(l10n.skills.addCustomSubSkillButton),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: l10n.skills.customSubSkillTitleLabel,
                  ),
                ),
                const SizedBox(height: LogbookGaps.small),
                TextField(
                  controller: descCtrl,
                  minLines: 2,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: l10n.skills.customSubSkillDescLabel,
                  ),
                ),
                if (parentSkillId == 'sensory_stimuli') ...[
                  const SizedBox(height: LogbookGaps.small),
                  DropdownButtonFormField<String>(
                    initialValue: selectedSense,
                    dropdownColor: LogbookColors.panel,
                    decoration: InputDecoration(
                      labelText: l10n.skills.customSubSkillCategoryLabel,
                    ),
                    items: [
                      for (final s in const [
                        'spüren',
                        'schmecken',
                        'riechen',
                        'hören',
                        'sehen',
                      ])
                        DropdownMenuItem(
                          value: s,
                          child: Text(l10n.skills.senseFilterLabel(s)),
                        ),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        setDialogState(() => selectedSense = v);
                      }
                    },
                  ),
                ],
                const SizedBox(height: LogbookGaps.small),
                TextField(
                  controller: timerCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.skills.customSubSkillTimerLabel,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                final title = titleCtrl.text.trim();
                if (title.isEmpty) return;
                final timerSec = int.tryParse(timerCtrl.text.trim());
                Navigator.pop(
                  context,
                  CustomSubSkillItem(
                    id: 'custom_sub_${DateTime.now().millisecondsSinceEpoch}',
                    parentSkillId: parentSkillId,
                    sense: selectedSense,
                    title: title,
                    description: descCtrl.text.trim(),
                    timerSeconds:
                        (timerSec != null && timerSec > 0) ? timerSec : null,
                  ),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
              child: Text(l10n.add),
            ),
          ],
        ),
      ),
    );
    titleCtrl.dispose();
    descCtrl.dispose();
    timerCtrl.dispose();

    if (created == null) return;
    final updatedCustom = [..._libraryState.customSenseItems, created];
    final updatedFavs = [..._libraryState.favoriteSenseItems, created.id];
    final updated = _libraryState.copyWith(
      customSenseItems: updatedCustom,
      favoriteSenseItems: updatedFavs,
    );
    setState(() {
      _libraryState = updated;
    });
    await widget.onSave(updated);
  }

  Widget _buildSensoryStimuliContent(AppLocalizations l10n) {
    final allItems = _mergedSubItems(
      'sensory_stimuli',
      PredefinedSkills.sensoryStimuliItems,
    );
    final favoriteIds = _libraryState.favoriteSenseItems;

    // Filter by tab
    final filtered = _selectedSense == 'alle'
        ? allItems
        : allItems.where((i) => i.sense == _selectedSense).toList();

    // Sort so favorites are at the top
    final sorted = List<SenseItem>.from(filtered)
      ..sort((a, b) {
        final aFav = favoriteIds.contains(a.id);
        final bFav = favoriteIds.contains(b.id);
        if (aFav && !bFav) return -1;
        if (!aFav && bFav) return 1;
        return 0;
      });

    final displayed = _showAllSensoryItems
        ? sorted
        : sorted.where((i) => favoriteIds.contains(i.id)).toList();
    final hasHiddenItems = filtered.length > displayed.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _senseFilterChip('alle', l10n.skills.senseFilterLabel('alle')),
              _senseFilterChip('spüren', l10n.skills.senseFilterLabel('spüren')),
              _senseFilterChip('schmecken', l10n.skills.senseFilterLabel('schmecken')),
              _senseFilterChip('riechen', l10n.skills.senseFilterLabel('riechen')),
              _senseFilterChip('hören', l10n.skills.senseFilterLabel('hören')),
              _senseFilterChip('sehen', l10n.skills.senseFilterLabel('sehen')),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        if (displayed.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: LogbookGaps.medium),
            child: Text(
              l10n.skills.sensoryNoFavorites,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          )
        else
          for (final item in displayed) ...[
            _buildSenseItemCard(item, favoriteIds.contains(item.id), l10n),
            const SizedBox(height: LogbookGaps.small),
          ],
        if (_showAllSensoryItems) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: LogbookGaps.small),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showAddCustomSubSkillDialog(
                  parentSkillId: 'sensory_stimuli',
                  l10n: l10n,
                ),
                icon: Icon(Icons.add_rounded, size: 18, color: LogbookColors.aqua),
                label: Text(
                  l10n.skills.addCustomSubSkillButton,
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
        ],
        if (hasHiddenItems || _showAllSensoryItems)
          Padding(
            padding: const EdgeInsets.only(top: LogbookGaps.tiny),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => setState(
                  () => _showAllSensoryItems = !_showAllSensoryItems,
                ),
                icon: Icon(
                  _showAllSensoryItems
                      ? Icons.star_rounded
                      : Icons.unfold_more_rounded,
                  size: 18,
                  color: LogbookColors.aqua,
                ),
                label: Text(
                  _showAllSensoryItems
                      ? l10n.skills.sensoryShowFavoritesOnly
                      : l10n.skills.sensoryShowAll(filtered.length),
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _senseFilterChip(String senseKey, String label) {
    final isSelected = _selectedSense == senseKey;
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) {
          if (val) setState(() => _selectedSense = senseKey);
        },
        selectedColor: LogbookColors.aqua,
        backgroundColor: LogbookColors.panel,
        labelStyle: TextStyle(
          color: isSelected ? LogbookColors.ink : LogbookColors.mint,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          fontSize: LogbookFontSizes.textSmall,
        ),
        side: BorderSide.none,
      ),
    );
  }

  Widget _buildSenseItemCard(
    SenseItem item,
    bool isFavorite,
    AppLocalizations l10n,
  ) {
    final isCustom = item.id.startsWith('custom_sub_');
    final displayTitle = isCustom ? item.title : item.localizedTitle(l10n);
    final displayDesc =
        isCustom ? item.description : item.localizedDescription(l10n);
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(
          color: isFavorite ? LogbookColors.aqua : LogbookColors.panelLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: LogbookColors.aqua.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                ),
                child: Icon(item.icon, color: LogbookColors.aqua, size: 18),
              ),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayTitle,
                      style: TextStyle(
                        color: LogbookColors.mint,
                        fontSize: LogbookFontSizes.textMedium,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l10n.skills.senseFilterLabel(item.sense).toUpperCase(),
                      style: TextStyle(
                        color: LogbookColors.aqua,
                        fontSize: LogbookFontSizes.textTiny,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
                  color: isFavorite ? LogbookColors.amber : LogbookColors.muted,
                ),
                onPressed: () async {
                  final newFavs = List<String>.from(
                    _libraryState.favoriteSenseItems,
                  );
                  if (isFavorite) {
                    newFavs.remove(item.id);
                  } else {
                    newFavs.add(item.id);
                  }
                  final updated = _libraryState.copyWith(
                    favoriteSenseItems: newFavs,
                  );
                  setState(() {
                    _libraryState = updated;
                  });
                  await widget.onSave(updated);
                },
              ),
            ],
          ),
          if (displayDesc.isNotEmpty) ...[
            const SizedBox(height: LogbookGaps.tiny),
            Text(
              displayDesc,
              style: TextStyle(
                color: LogbookColors.mint,
                fontSize: LogbookFontSizes.textSmall,
                height: 1.35,
              ),
            ),
          ],
          if (item.id == 'augenbewegung' && _eyeController != null) ...[
            const SizedBox(height: LogbookGaps.small),
            Container(
              height: 36,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: LogbookColors.panel,
                borderRadius: BorderRadius.circular(LogbookRadii.small),
                border: Border.all(color: LogbookColors.panelLight),
              ),
              child: AnimatedBuilder(
                animation: _eyeController!,
                builder: (context, _) {
                  final t = Curves.easeInOut.transform(_eyeController!.value);
                  return Align(
                    alignment: Alignment(-1.0 + 2.0 * t, 0),
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: LogbookColors.aqua,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
          if (item.safetyWarning != null) ...[
            const SizedBox(height: LogbookGaps.small),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: LogbookColors.coral.withValues(alpha: .15),
                borderRadius: BorderRadius.circular(LogbookRadii.small),
                border: Border.all(
                  color: LogbookColors.coral.withValues(alpha: .5),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: LogbookColors.coral, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      item.localizedSafetyWarning(l10n) ?? item.safetyWarning!,
                      style: TextStyle(
                        color: LogbookColors.coral,
                        fontSize: LogbookFontSizes.textTiny,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (item.timerSeconds != null) ...[
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: () => _startTimer(item.timerSeconds!),
                  icon: const Icon(Icons.timer_outlined, size: 16),
                  label: Text(
                    '${l10n.skills.timerStartLabel} (${item.timerSeconds}s)',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: LogbookColors.aqua,
                    foregroundColor: LogbookColors.ink,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
                if (_timerRunning && _timerTotalSeconds == item.timerSeconds) ...[
                  const SizedBox(width: LogbookGaps.small),
                  Text(
                    '$_timerRemainingSeconds s',
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontWeight: FontWeight.w800,
                      fontSize: LogbookFontSizes.textLarge,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Beruhigende Atmung (Paced breathing)
  // ---------------------------------------------------------------------------
  Widget _buildPacedBreathingContent(AppLocalizations l10n) {
    return AnimatedBuilder(
      animation: _breathingController!,
      builder: (context, child) {
        // 10 second cycle:
        // 0.0 - 0.3: Inhale (3s) -> progress 0 to 1
        // 0.3 - 0.4: Hold (1s)   -> progress 1
        // 0.4 - 0.9: Exhale (5s) -> progress 1 to 0
        // 0.9 - 1.0: Hold (1s)   -> progress 0
        final t = _breathingController!.value;
        String phaseLabel;
        double circleScale;

        if (t < 0.3) {
          final progress = t / 0.3;
          phaseLabel = l10n.skills.pacedInhale;
          circleScale = 0.65 + 0.35 * progress;
        } else if (t < 0.4) {
          phaseLabel = l10n.skills.pacedHold;
          circleScale = 1.0;
        } else if (t < 0.9) {
          final progress = (t - 0.4) / 0.5;
          phaseLabel = l10n.skills.pacedExhale;
          circleScale = 1.0 - 0.35 * progress;
        } else {
          phaseLabel = l10n.skills.pacedPause;
          circleScale = 0.65;
        }

        return Column(
          children: [
            Text(
              l10n.skills.pacedBreathingRhythm,
              style: TextStyle(
                color: LogbookColors.aqua,
                fontWeight: FontWeight.w700,
                fontSize: 16.0,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: LogbookGaps.medium),
            SizedBox(
              height: 290,
              child: Center(
                child: Container(
                  width: 250 * circleScale,
                  height: 250 * circleScale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: LogbookColors.aqua.withValues(alpha: .25 + 0.45 * circleScale),
                    border: Border.all(color: LogbookColors.aqua, width: 4),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _breathingRunning ? phaseLabel : l10n.skills.pacedReady,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontWeight: FontWeight.w800,
                      fontSize: 22,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
            const SizedBox(height: LogbookGaps.medium),
            FilledButton.icon(
              onPressed: () {
                setState(() {
                  _breathingRunning = !_breathingRunning;
                  if (_breathingRunning) {
                    _breathingController?.repeat();
                  } else {
                    _breathingController?.stop();
                  }
                });
              },
              icon: Icon(
                _breathingRunning
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(
                _breathingRunning
                    ? l10n.skills.pacedStop
                    : l10n.skills.pacedStart,
              ),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            Text(
              l10n.skills.pacedVagusNote,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: 15.0,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // 3. Wallsits / Heißer Stuhl
  // ---------------------------------------------------------------------------
  // ---------------------------------------------------------------------------
  // 3. Körperliche Aktivität (Heißer Stuhl, Seilspringen, Sprinten, etc.)
  // ---------------------------------------------------------------------------
  Widget _buildPhysicalActivityContent(AppLocalizations l10n) {
    final allItems = _mergedSubItems(
      'wallsits',
      PredefinedSkills.physicalActivityItems,
    );
    final favoriteIds = _libraryState.favoriteSenseItems;

    final sorted = List<SenseItem>.from(allItems)
      ..sort((a, b) {
        final aFav = favoriteIds.contains(a.id);
        final bFav = favoriteIds.contains(b.id);
        if (aFav && !bFav) return -1;
        if (!aFav && bFav) return 1;
        return 0;
      });

    final displayed = _showAllPhysicalItems
        ? sorted
        : sorted.where((i) => favoriteIds.contains(i.id)).toList();
    final hasHiddenItems = allItems.length > displayed.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (displayed.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: LogbookGaps.medium),
            child: Text(
              l10n.skills.sensoryNoFavorites,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          )
        else
          for (final item in displayed) ...[
            _buildSenseItemCard(item, favoriteIds.contains(item.id), l10n),
            const SizedBox(height: LogbookGaps.small),
          ],
        if (_showAllPhysicalItems) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: LogbookGaps.small),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showAddCustomSubSkillDialog(
                  parentSkillId: 'wallsits',
                  l10n: l10n,
                ),
                icon: Icon(Icons.add_rounded, size: 18, color: LogbookColors.aqua),
                label: Text(
                  l10n.skills.addCustomSubSkillButton,
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
        ],
        if (hasHiddenItems || _showAllPhysicalItems)
          Padding(
            padding: const EdgeInsets.only(top: LogbookGaps.tiny),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => setState(
                  () => _showAllPhysicalItems = !_showAllPhysicalItems,
                ),
                icon: Icon(
                  _showAllPhysicalItems
                      ? Icons.star_rounded
                      : Icons.unfold_more_rounded,
                  size: 18,
                  color: LogbookColors.aqua,
                ),
                label: Text(
                  _showAllPhysicalItems
                      ? l10n.skills.sensoryShowFavoritesOnly
                      : l10n.skills.sensoryShowAll(allItems.length),
                  style: TextStyle(color: LogbookColors.aqua),
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Ablenkung & Hirn-Flick-Flacks
  // ---------------------------------------------------------------------------
  Widget _buildDistractionMathContent(AppLocalizations l10n) {
    return switch (_distractionMode) {
      0 => _buildDistractionMathMode(l10n),
      1 => _buildDistractionWordsMode(l10n),
      _ => _MiniRunnerGame(
        l10n: l10n,
        initialHighScore: _libraryState.runnerHighScore,
        onNewHighScore: (newBest) async {
          final updated = _libraryState.copyWith(runnerHighScore: newBest);
          _libraryState = updated;
          await widget.onSave(updated);
        },
      ),
    };
  }

  Widget _buildDistractionWordsMode(AppLocalizations l10n) {
    final categories = l10n.skills.distractionWordCategories;
    final category = categories[_wordCategoryIndex % categories.length];
    final letters = l10n.skills.distractionWordLetters;
    final letter = letters[_wordLetterIndex % letters.length];
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.aqua),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.spellcheck_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Text(
                l10n.skills.distractionWordsModeTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          Text(
            l10n.skills.distractionWordsPrompt(letter, category),
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textMedium,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDistractionMathMode(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.mathNote,
          style: TextStyle(
            color: LogbookColors.mint.withValues(alpha: .9),
            fontSize: 16.0,
            height: 1.4,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),

        // Box 1: Start
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.aqua),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flag_rounded, color: LogbookColors.aqua, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.skills.mathStartBoxTitle(_mathStartVal),
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.mathStartBoxInstruction,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Arrow from Box 1 to Box 2
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            child: Icon(
              Icons.arrow_downward_rounded,
              color: LogbookColors.aqua,
              size: 28,
            ),
          ),
        ),

        // Box 2: - N (3..9)
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: Column(
            children: [
              Text(
                '- $_mathSubtrahend',
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.distractionMathRule(_mathSubtrahend),
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 15.0,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Arrow from Box 2 to Box 3
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Center(
            child: Icon(
              Icons.arrow_downward_rounded,
              color: LogbookColors.aqua,
              size: 28,
            ),
          ),
        ),

        // Box 3: x 2
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: Column(
            children: [
              Text(
                l10n.skills.mathStep2BoxTitle,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.mathStep2BoxInstruction,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 15.0,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Cycle repeat indicator
        Container(
          margin: const EdgeInsets.only(top: LogbookGaps.medium),
          padding: LogbookInsets.cardTight,
          decoration: BoxDecoration(
            color: LogbookColors.panel,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(color: LogbookColors.aqua.withValues(alpha: .3)),
          ),
          child: Row(
            children: [
              Icon(Icons.loop_rounded, color: LogbookColors.aqua, size: 24),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.skills.mathCycleRepeatInstruction,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: 14.5,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 5. STOPP-Skill
  // ---------------------------------------------------------------------------
  Widget _buildStopSkillContent(AppLocalizations l10n) {
    const icons = [
      Icons.front_hand_rounded,
      Icons.speed_rounded,
      Icons.self_improvement_rounded,
      Icons.hub_rounded,
      Icons.psychology_alt_rounded,
    ];
    final rawSteps = l10n.skills.stopSteps;
    final steps = [
      for (int i = 0; i < rawSteps.length; i++)
        (rawSteps[i].$1, rawSteps[i].$2, icons[i % icons.length]),
    ];

    return Column(
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          InkWell(
            onTap: () => setState(() => _stopStep = i),
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            child: Container(
              padding: LogbookInsets.cardTight,
              decoration: BoxDecoration(
                color: _stopStep == i
                    ? LogbookColors.panel
                    : LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.card),
                border: Border.all(
                  color: _stopStep == i
                      ? LogbookColors.aqua
                      : LogbookColors.panelLight,
                  width: _stopStep == i ? 2 : 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(steps[i].$3, color: LogbookColors.aqua, size: 24),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          steps[i].$1,
                          style: TextStyle(
                            color: LogbookColors.mint,
                            fontSize: LogbookFontSizes.textMedium,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          steps[i].$2,
                          style: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textSmall,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 6. Progressive Muskelentspannung (PMR)
  // ---------------------------------------------------------------------------
  Widget _buildPmrContent(AppLocalizations l10n) {
    final bodyParts = l10n.skills.pmrBodyParts;
    final currentPart = bodyParts[_pmrBodyPartIndex % bodyParts.length];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            border: Border.all(
              color: _pmrPhase == 1 ? LogbookColors.coral : LogbookColors.aqua,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Text(
                currentPart,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w800,
                  fontSize: 18.0,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                _pmrPhase == 1
                    ? l10n.skills.pmrTenseTitle
                    : _pmrPhase == 2
                        ? l10n.skills.pmrReleaseTitle
                        : l10n.skills.pmrReadyTitle,
                style: TextStyle(
                  color: _pmrPhase == 1
                      ? LogbookColors.coral
                      : LogbookColors.aqua,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textTitle,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                _pmrPhase == 1
                    ? l10n.skills.pmrTenseDetail(_pmrRemaining)
                    : _pmrPhase == 2
                        ? l10n.skills.pmrReleaseDetail(_pmrRemaining)
                        : l10n.skills.pmrReadyDetail,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: 16.0,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: () {
                _activeTimer?.cancel();
                setState(() {
                  _pmrPhase = 1;
                  _pmrRemaining = 5;
                });
                _activeTimer =
                    Timer.periodic(const Duration(seconds: 1), (timer) {
                  if (_pmrPhase == 1) {
                    if (_pmrRemaining > 1) {
                      setState(() => _pmrRemaining--);
                    } else {
                      setState(() {
                        _pmrPhase = 2;
                        _pmrRemaining = 15;
                      });
                    }
                  } else if (_pmrPhase == 2) {
                    if (_pmrRemaining > 1) {
                      setState(() => _pmrRemaining--);
                    } else {
                      timer.cancel();
                      setState(() {
                        _pmrPhase = 0;
                        _pmrBodyPartIndex =
                            (_pmrBodyPartIndex + 1) % bodyParts.length;
                      });
                    }
                  }
                });
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.skills.pmrStartButton),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            OutlinedButton(
              onPressed: () {
                _activeTimer?.cancel();
                setState(() {
                  _pmrPhase = 0;
                  _pmrBodyPartIndex =
                      (_pmrBodyPartIndex + 1) % bodyParts.length;
                });
              },
              child: Text(l10n.skills.pmrNextGroup),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.large),
        Text(
          l10n.skills.pmrBodyPartsTitle,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: 15.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (int i = 0; i < bodyParts.length; i++) ...[
          InkWell(
            onTap: () {
              _activeTimer?.cancel();
              setState(() {
                _pmrPhase = 0;
                _pmrBodyPartIndex = i;
              });
            },
            borderRadius: BorderRadius.circular(LogbookRadii.medium),
            child: Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: i == _pmrBodyPartIndex
                    ? LogbookColors.aqua.withValues(alpha: .2)
                    : LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
                border: Border.all(
                  color: i == _pmrBodyPartIndex
                      ? LogbookColors.aqua
                      : LogbookColors.panelLight,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    i == _pmrBodyPartIndex
                        ? Icons.play_circle_filled_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: i == _pmrBodyPartIndex
                        ? LogbookColors.aqua
                        : LogbookColors.muted,
                    size: 18,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      bodyParts[i],
                      style: TextStyle(
                        color: i == _pmrBodyPartIndex
                            ? LogbookColors.mint
                            : LogbookColors.muted,
                        fontSize: 15.0,
                        fontWeight: i == _pmrBodyPartIndex
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 7. 5-4-3-2-1 Sinnes-Erdung
  // ---------------------------------------------------------------------------
  Widget _buildGroundingContent(AppLocalizations l10n) {
    final items = l10n.skills.groundingItems;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.groundingPrompt,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (int i = 0; i < items.length; i++) ...[
          CheckboxListTile(
            value: _checkedGrounding.contains('$i'),
            onChanged: (val) {
              setState(() {
                if (val == true) {
                  _checkedGrounding.add('$i');
                } else {
                  _checkedGrounding.remove('$i');
                }
              });
            },
            title: Text(
              items[i].$1,
              style: TextStyle(
                color: LogbookColors.mint,
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            subtitle: Text(
              items[i].$2,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textTiny,
              ),
            ),
            activeColor: LogbookColors.aqua,
            checkColor: LogbookColors.ink,
            contentPadding: EdgeInsets.zero,
          ),
        ],
      ],
    );
  }
  // ---------------------------------------------------------------------------
  // 8. Den Augenblick verändern (IMPROVE)
  // ---------------------------------------------------------------------------
  Widget _buildImproveMomentContent(AppLocalizations l10n) {
    final facets = l10n.skills.improveFacets;

    return Column(
      children: [
        for (final f in facets) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.stars_rounded, color: LogbookColors.aqua, size: 20),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f.$1,
                        style: TextStyle(
                          color: LogbookColors.mint,
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        f.$2,
                        style: TextStyle(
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
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 9. Entgegengesetztes Handeln (Opposite action)
  // ---------------------------------------------------------------------------
  Widget _buildOppositeActionContent(AppLocalizations l10n) {
    final emotions = l10n.skills.oppositeEmotions;

    if (_selectedOppositeEmotionKey != null &&
        emotions.containsKey(_selectedOppositeEmotionKey)) {
      final item = emotions[_selectedOppositeEmotionKey]!;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextButton.icon(
            onPressed: () => setState(() => _selectedOppositeEmotionKey = null),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: Text(l10n.skills.backToEmotions),
            style: TextButton.styleFrom(
              foregroundColor: LogbookColors.aqua,
              padding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Text(
            item.$1,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: LogbookFontSizes.textTitle,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Container(
            width: double.infinity,
            padding: LogbookInsets.card,
            decoration: BoxDecoration(
              color: LogbookColors.coral.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(
                color: LogbookColors.coral.withValues(alpha: .5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.bolt_rounded, color: LogbookColors.coral, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      l10n.skills.actionUrgeTitle,
                      style: TextStyle(
                        color: LogbookColors.coral,
                        fontWeight: FontWeight.w800,
                        fontSize: 16.0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
                Text(
                  item.$2,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: 16.0,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Container(
            width: double.infinity,
            padding: LogbookInsets.card,
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.aqua),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.swap_horiz_rounded, color: LogbookColors.aqua, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      l10n.skills.oppositeActionTitle,
                      style: TextStyle(
                        color: LogbookColors.aqua,
                        fontWeight: FontWeight.w800,
                        fontSize: 16.0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
                Text(
                  item.$3,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: 16.0,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.oppositePrompt,
          style: TextStyle(
            color: LogbookColors.mint.withValues(alpha: .9),
            fontSize: 16.0,
            height: 1.4,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        for (final entry in emotions.entries) ...[
          InkWell(
            onTap: () => setState(() => _selectedOppositeEmotionKey = entry.key),
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            child: Container(
              width: double.infinity,
              padding: LogbookInsets.card,
              margin: const EdgeInsets.only(bottom: 10),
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
                      color: LogbookColors.aqua.withValues(alpha: .15),
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                    ),
                    child: Icon(Icons.psychology_rounded, color: LogbookColors.aqua, size: 20),
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.value.$1,
                          style: TextStyle(
                            color: LogbookColors.mint,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.value.$2,
                          style: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: 14.0,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: LogbookColors.aqua),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 10. Fakten prüfen
  // ---------------------------------------------------------------------------
  Widget _buildCheckFactsContent(AppLocalizations l10n) {
    final steps = l10n.skills.checkFactsSteps;

    return Column(
      children: [
        for (final s in steps) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_outline_rounded, color: LogbookColors.aqua, size: 20),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    s,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 11. Gefühlswellen reiten (Emotion surfing)
  // ---------------------------------------------------------------------------
  Widget _buildEmotionWaveContent(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.skills.emotionWaveNote,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: LogbookGaps.large),
        Icon(Icons.tsunami_rounded, color: LogbookColors.aqua, size: 64),
        const SizedBox(height: LogbookGaps.small),
        Text(
          _timerRunning
              ? l10n.skills.emotionWaveRemaining(_timerRemainingSeconds)
              : l10n.skills.emotionWave90s,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: LogbookFontSizes.textTitle,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        FilledButton.icon(
          onPressed: () {
            if (_timerRunning) {
              _stopTimer();
            } else {
              _startTimer(90);
            }
          },
          icon: Icon(_timerRunning ? Icons.stop_rounded : Icons.play_arrow_rounded),
          label: Text(
            _timerRunning
                ? l10n.skills.emotionWaveStop
                : l10n.skills.emotionWaveStart,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: LogbookColors.aqua,
            foregroundColor: LogbookColors.ink,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 12. Radikale Akzeptanz
  // ---------------------------------------------------------------------------
  Widget _buildRadicalAcceptanceContent(AppLocalizations l10n) {
    final statements = l10n.skills.radicalAcceptanceStatements;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.skills.radicalAcceptanceFormulaTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w700,
                  fontSize: 16.0,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.radicalAcceptanceFormula,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.radicalAcceptanceDetail,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 15.0,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.large),
        Text(
          l10n.skills.radicalAcceptanceStatementsTitle,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: 16.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (final statement in statements) ...[
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: LogbookColors.panel,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.format_quote_rounded, color: LogbookColors.aqua, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    statement,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: 15.5,
                      fontStyle: FontStyle.italic,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 13a. Innere Bereitschaft
  // ---------------------------------------------------------------------------
  Widget _buildWillingnessContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.skills.willingHandsTitle,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.skills.willingHandsDetail,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: 15.0,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 13b. Leichtes Lächeln
  // ---------------------------------------------------------------------------
  Widget _buildHalfSmileContent(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.skills.halfSmileTitle,
            style: TextStyle(
              color: LogbookColors.aqua,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.skills.halfSmileDetail,
            style: TextStyle(
              color: LogbookColors.mint,
              fontSize: 15.0,
              height: 1.35,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          for (final sit in l10n.skills.halfSmileSituations) ...[
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: LogbookGaps.tiny),
                  padding: LogbookInsets.cardTight,
                  decoration: BoxDecoration(
                    color: LogbookColors.panel,
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                    border: Border.all(color: LogbookColors.panelLight),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sit.$1,
                        style: TextStyle(
                          color: LogbookColors.aqua,
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        sit.$2,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
  }

  Widget _buildWhatMakesDifferenceContent(AppLocalizations l10n) {
    final pairs = l10n.skills.whatMakesDifferencePairs;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.whatMakesDifferenceIntro,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        for (int i = 0; i < pairs.length; i++) ...[
          Container(
            width: double.infinity,
            padding: LogbookInsets.cardTight,
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pairs[i].$1,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pairs[i].$2,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textSmall,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          if (i < pairs.length - 1) const SizedBox(height: LogbookGaps.small),
        ],
      ],
    );
  }

  void _onProsConsChanged(String key, String value) {
    _prosConsDebounce?.cancel();
    _prosConsDebounce = Timer(const Duration(milliseconds: 350), () async {
      final updatedNotes = Map<String, String>.from(_libraryState.prosConsNotes);
      if (value.trim().isEmpty) {
        updatedNotes.remove(key);
      } else {
        updatedNotes[key] = value;
      }
      final updated = _libraryState.copyWith(prosConsNotes: updatedNotes);
      _libraryState = updated;
      await widget.onSave(updated);
    });
  }

  Widget _buildProsConsContent(AppLocalizations l10n) {
    Widget buildCell(String key, Color accent) {
      final ctrl = _prosConsControllers.putIfAbsent(
        key,
        () => TextEditingController(
          text: _libraryState.prosConsNotes[key] ?? '',
        ),
      );
      return TextField(
        controller: ctrl,
        minLines: 2,
        maxLines: null,
        style: TextStyle(
          color: LogbookColors.mint,
          fontSize: LogbookFontSizes.textSmall,
        ),
        decoration: InputDecoration(
          hintText: l10n.skills.prosConsEmptyHint,
          hintStyle: TextStyle(
            color: LogbookColors.muted.withValues(alpha: .6),
            fontSize: LogbookFontSizes.textTiny,
          ),
          isDense: true,
          contentPadding: const EdgeInsets.all(8),
          filled: true,
          fillColor: LogbookColors.panel,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(LogbookRadii.small),
            borderSide: BorderSide(color: accent.withValues(alpha: .35)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(LogbookRadii.small),
            borderSide: BorderSide(color: accent.withValues(alpha: .35)),
          ),
        ),
        onChanged: (v) => _onProsConsChanged(key, v),
      );
    }

    Widget buildMatrix({
      required String title,
      required Color accent,
      required String prefix,
    }) {
      return Container(
        width: double.infinity,
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: accent.withValues(alpha: .45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w800,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                const SizedBox(width: 72),
                Expanded(
                  child: Text(
                    l10n.skills.prosConsProsLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: LogbookColors.positiveGreen,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.skills.prosConsConsLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: LogbookColors.coral,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l10n.skills.prosConsShortTermLabel,
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textTiny,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: buildCell(
                    '${prefix}_short_pro',
                    LogbookColors.positiveGreen,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: buildCell('${prefix}_short_con', LogbookColors.coral),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l10n.skills.prosConsLongTermLabel,
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textTiny,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: buildCell(
                    '${prefix}_long_pro',
                    LogbookColors.positiveGreen,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: buildCell('${prefix}_long_con', LogbookColors.coral),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        buildMatrix(
          title: l10n.skills.prosConsProblemHeader,
          accent: LogbookColors.coral,
          prefix: 'prob',
        ),
        const SizedBox(height: LogbookGaps.small),
        buildMatrix(
          title: l10n.skills.prosConsSkillsHeader,
          accent: LogbookColors.positiveGreen,
          prefix: 'skill',
        ),
      ],
    );
  }

  Widget _buildStepListContent(
    List<(String, String)> steps,
    int selectedIndex,
    ValueChanged<int> onSelect,
  ) {
    return Column(
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          InkWell(
            onTap: () => onSelect(i),
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            child: Container(
              width: double.infinity,
              padding: LogbookInsets.cardTight,
              decoration: BoxDecoration(
                color: selectedIndex == i
                    ? LogbookColors.panel
                    : LogbookColors.deepTeal,
                borderRadius: BorderRadius.circular(LogbookRadii.card),
                border: Border.all(
                  color: selectedIndex == i
                      ? LogbookColors.aqua
                      : LogbookColors.panelLight,
                  width: selectedIndex == i ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    steps[i].$1,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textMedium,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    steps[i].$2,
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (i < steps.length - 1) const SizedBox(height: LogbookGaps.small),
        ],
      ],
    );
  }

  Widget _buildProblemSolutionAnalysisContent(AppLocalizations l10n) =>
      _buildStepListContent(
        l10n.skills.problemSolutionSteps,
        _problemSolutionStep,
        (i) => setState(() => _problemSolutionStep = i),
      );

  Widget _buildFourStepsNewWayContent(AppLocalizations l10n) =>
      _buildStepListContent(
        l10n.skills.fourStepsNewWay,
        _fourStepsIndex,
        (i) => setState(() => _fourStepsIndex = i),
      );

  // ---------------------------------------------------------------------------
  // 15. Positive Erlebnisse aufbauen
  // ---------------------------------------------------------------------------
  Widget _buildPositiveEventsContent(AppLocalizations l10n) {
    final suggestions = l10n.skills.positiveEventsSuggestions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.positiveEventsTitle,
          style: TextStyle(
            color: LogbookColors.mint,
            fontSize: LogbookFontSizes.textMedium,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (final s in suggestions) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Row(
              children: [
                Icon(Icons.wb_sunny_rounded, color: LogbookColors.amber, size: 20),
                const SizedBox(width: LogbookGaps.small),
                Expanded(
                  child: Text(
                    s,
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 16. Der Weise Geist (Wise Mind)
  // ---------------------------------------------------------------------------
  Widget _buildWiseMindContent(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.skills.wiseMindNote,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: LogbookGaps.medium),
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            children: [
              Icon(Icons.psychology_alt_rounded, color: LogbookColors.aqua, size: 48),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.wiseMindImpulseTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.skills.wiseMindImpulse,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textMedium,
                  fontStyle: FontStyle.italic,
                  height: 1.35,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        FilledButton.icon(
          onPressed: () => _startTimer(60),
          icon: const Icon(Icons.self_improvement_rounded),
          label: Text(
            _timerRunning
                ? l10n.skills.wiseMindSeconds(_timerRemainingSeconds)
                : l10n.skills.wiseMindButton,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: LogbookColors.aqua,
            foregroundColor: LogbookColors.ink,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 17. Verbundenheit spüren (Unsichtbares Band)
  // ---------------------------------------------------------------------------
  Widget _buildConnectionTetherContent(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.skills.connectionTetherTitle,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.skills.connectionTetherDetail,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 18. Wahrnehmen ohne Worte (Just notice)
  // ---------------------------------------------------------------------------
  Widget _buildJustNoticeContent(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.skills.justNoticeNote,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: LogbookGaps.large),
        Icon(Icons.hearing_rounded, color: LogbookColors.aqua, size: 56),
        const SizedBox(height: LogbookGaps.small),
        Text(
          _timerRunning
              ? l10n.skills.justNoticeSeconds(_timerRemainingSeconds)
              : l10n.skills.justNotice2Min,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontWeight: FontWeight.w800,
            fontSize: LogbookFontSizes.textTitle,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        FilledButton.icon(
          onPressed: () {
            if (_timerRunning) {
              _stopTimer();
            } else {
              _startTimer(120);
            }
          },
          icon: Icon(_timerRunning ? Icons.stop_rounded : Icons.play_arrow_rounded),
          label: Text(
            _timerRunning
                ? l10n.skills.justNoticeStop
                : l10n.skills.justNoticeStart,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: LogbookColors.aqua,
            foregroundColor: LogbookColors.ink,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 19. Beschreiben statt Bewerten
  // ---------------------------------------------------------------------------
  Widget _buildDescribeFactsContent(AppLocalizations l10n) {
    final comparisons = l10n.skills.describeFactsComparisons;

    return Column(
      children: [
        for (final c in comparisons) ...[
          Container(
            padding: LogbookInsets.cardTight,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.close_rounded, color: LogbookColors.coral, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      c.$2,
                      style: TextStyle(
                        color: LogbookColors.coral,
                        fontWeight: FontWeight.w600,
                        fontSize: LogbookFontSizes.textSmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.check_rounded, color: LogbookColors.positiveGreen, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      c.$4,
                      style: TextStyle(
                        color: LogbookColors.positiveGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textSmall,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 20. Eins nach dem anderen (One-mindfully)
  // ---------------------------------------------------------------------------
  Widget _buildOneMindfullyContent(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.skills.oneMindfullyNote,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: LogbookGaps.large),
        Icon(Icons.filter_1_rounded, color: LogbookColors.aqua, size: 56),
        const SizedBox(height: LogbookGaps.small),
        Text(
          _timerRunning
              ? l10n.skills.oneMindfullySeconds(_timerRemainingSeconds)
              : l10n.skills.oneMindfully3Min,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontWeight: FontWeight.w800,
            fontSize: LogbookFontSizes.textTitle,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        FilledButton.icon(
          onPressed: () {
            if (_timerRunning) {
              _stopTimer();
            } else {
              _startTimer(180);
            }
          },
          icon: Icon(_timerRunning ? Icons.stop_rounded : Icons.play_arrow_rounded),
          label: Text(
            _timerRunning
                ? l10n.skills.oneMindfullyStop
                : l10n.skills.oneMindfullyStart,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: LogbookColors.aqua,
            foregroundColor: LogbookColors.ink,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 21. Bodyscan / Körperreise
  // ---------------------------------------------------------------------------
  Widget _buildBodyscanContent(AppLocalizations l10n) {
    final stations = l10n.skills.bodyscanStations;
    final current = stations[_bodyscanIndex];

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: LogbookInsets.card,
          decoration: BoxDecoration(
            color: LogbookColors.deepTeal,
            borderRadius: BorderRadius.circular(LogbookRadii.card),
          ),
          child: Column(
            children: [
              Text(
                current.$1,
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w800,
                  fontSize: 18.0,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                current.$2,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: 16.0,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: _bodyscanIndex > 0
                  ? () => setState(() => _bodyscanIndex--)
                  : null,
              child: Text(l10n.skills.bodyscanBack),
            ),
            const SizedBox(width: LogbookGaps.small),
            FilledButton(
              onPressed: _bodyscanIndex < stations.length - 1
                  ? () => setState(() => _bodyscanIndex++)
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
              child: Text(l10n.skills.bodyscanNext),
            ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 22. Atembeobachtung
  // ---------------------------------------------------------------------------
  Widget _buildBreathAwarenessContent(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.skills.breathAwarenessNote,
          style: TextStyle(
            color: LogbookColors.mint.withValues(alpha: .9),
            fontSize: 16.0,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: LogbookGaps.large),
        InkWell(
          onTap: () {
            setState(() {
              if (_breathCount < 20) {
                _breathCount++;
              } else {
                _breathCount = 1;
              }
            });
          },
          customBorder: const CircleBorder(),
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: LogbookColors.aqua.withValues(alpha: .2),
              border: Border.all(color: LogbookColors.aqua, width: 3),
            ),
            alignment: Alignment.center,
            child: Text(
              '$_breathCount',
              style: TextStyle(
                color: LogbookColors.mint,
                fontWeight: FontWeight.w800,
                fontSize: 48,
              ),
            ),
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Text(
          l10n.skills.breathTapCircleHint,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        IconButton(
          icon: Icon(Icons.refresh_rounded, color: LogbookColors.muted),
          tooltip: l10n.reset,
          onPressed: () => setState(() => _breathCount = 1),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 23. Gedanken auf Blättern im Fluss
  // ---------------------------------------------------------------------------
  void _addLeafThought() {
    final text = _leafThoughtCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _activeStreamLeaves.add(
        _StreamLeaf(
          id: 'leaf_${DateTime.now().microsecondsSinceEpoch}',
          thought: text,
          createdAtMs: DateTime.now().millisecondsSinceEpoch,
          laneFraction: 0.15 + Random().nextDouble() * 0.7,
        ),
      );
      _leafThoughtCtrl.clear();
    });
  }

  Widget _buildFloatingLeafWidget(
    _StreamLeaf leaf,
    int nowMs,
    BoxConstraints constraints,
  ) {
    const totalDurationMs = 12000.0;
    final elapsed = (nowMs - leaf.createdAtMs).clamp(0, 14000);
    final progress = (elapsed / totalDurationMs).clamp(0.0, 1.0);

    final top = progress * (constraints.maxHeight - 48);
    final sway = 0.08 * sin(progress * 4 * pi);
    final leftFraction = (leaf.laneFraction + sway).clamp(0.05, 0.75);
    final left = leftFraction * (constraints.maxWidth - 130);

    double opacity = 1.0;
    if (progress < 0.1) {
      opacity = (progress / 0.1).clamp(0.0, 1.0);
    } else if (progress > 0.85) {
      opacity = ((1.0 - progress) / 0.15).clamp(0.0, 1.0);
    }

    return Positioned(
      top: top,
      left: left,
      child: Opacity(
        opacity: opacity,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 180),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF1B4D3E).withValues(alpha: .9),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: LogbookColors.positiveGreen.withValues(alpha: .8),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.eco_rounded, color: LogbookColors.positiveGreen, size: 16),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  leaf.thought,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeavesOnStreamContent(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.skills.leavesOnStreamNote,
          style: TextStyle(
            color: LogbookColors.mint.withValues(alpha: .9),
            fontSize: 16.0,
            height: 1.4,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _leafThoughtCtrl,
                onSubmitted: (_) => _addLeafThought(),
                decoration: InputDecoration(
                  hintText: l10n.skills.leavesOnStreamHint,
                  hintStyle: TextStyle(
                    color: LogbookColors.muted,
                    fontStyle: FontStyle.italic,
                  ),
                  filled: true,
                  fillColor: LogbookColors.deepTeal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                ),
                style: TextStyle(color: LogbookColors.mint),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            IconButton(
              icon: Icon(Icons.send_rounded, color: LogbookColors.aqua),
              onPressed: _addLeafThought,
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.medium),
        Container(
          width: double.infinity,
          height: 280,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(LogbookRadii.card),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF041920),
                Color(0xFF09313D),
                Color(0xFF0C4150),
                Color(0xFF06222B),
              ],
            ),
            border: Border.all(color: LogbookColors.panelLight),
          ),
          child: AnimatedBuilder(
            animation: _streamController!,
            builder: (context, child) {
              final nowMs = DateTime.now().millisecondsSinceEpoch;
              _activeStreamLeaves.removeWhere((l) => nowMs - l.createdAtMs > 14000);

              return LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _StreamWaterPainter(),
                        ),
                      ),
                      if (_activeStreamLeaves.isEmpty)
                        Center(
                          child: Text(
                            l10n.skills.leavesEmptyPrompt,
                            style: TextStyle(
                              color: LogbookColors.muted.withValues(alpha: .7),
                              fontSize: 14.5,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      for (final leaf in _activeStreamLeaves) ...[
                        _buildFloatingLeafWidget(leaf, nowMs, constraints),
                      ],
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Fallback Predefined
  // ---------------------------------------------------------------------------
  Widget _buildGenericPredefinedContent(AppLocalizations l10n) {
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Text(
        widget.skill.localizedDescription(l10n),
        style: TextStyle(
          color: LogbookColors.mint,
          fontSize: 16.5,
          height: 1.45,
        ),
      ),
    );
  }
}

class _StreamWaterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF145366).withValues(alpha: .18)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path1 = Path()
      ..moveTo(size.width * 0.25, 0)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.5,
        size.width * 0.2,
        size.height,
      );
    canvas.drawPath(path1, paint);

    final path2 = Path()
      ..moveTo(size.width * 0.5, 0)
      ..quadraticBezierTo(
        size.width * 0.6,
        size.height * 0.5,
        size.width * 0.45,
        size.height,
      );
    canvas.drawPath(path2, paint);

    final path3 = Path()
      ..moveTo(size.width * 0.75, 0)
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.5,
        size.width * 0.7,
        size.height,
      );
    canvas.drawPath(path3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MiniRunnerGame extends StatefulWidget {
  const _MiniRunnerGame({
    required this.l10n,
    required this.initialHighScore,
    required this.onNewHighScore,
  });

  final AppLocalizations l10n;
  final int initialHighScore;
  final Future<void> Function(int newHighScore) onNewHighScore;

  @override
  State<_MiniRunnerGame> createState() => _MiniRunnerGameState();
}

class _MiniRunnerGameState extends State<_MiniRunnerGame> {
  final Random _rng = Random();
  Timer? _loop;
  bool _running = false;
  bool _gameOver = false;
  double _playerY = 0; // 0 = ground, > 0 = height in px
  double _velY = 0;
  double _obstacleX = 1.05; // normalized across width (can spawn >1.0 for random gaps)
  double _obstacleSpeed = 0.022;
  int _score = 0;
  late int _highScore = widget.initialHighScore;
  Size _playSize = const Size(300, 130);

  @override
  void dispose() {
    _loop?.cancel();
    super.dispose();
  }

  void _startOrJump() {
    if (!_running || _gameOver) {
      _loop?.cancel();
      setState(() {
        _running = true;
        _gameOver = false;
        _playerY = 0;
        _velY = 0;
        _obstacleX = 1.05 + _rng.nextDouble() * 0.45;
        _obstacleSpeed = 0.018 + _rng.nextDouble() * 0.010;
        _score = 0;
      });
      _loop = Timer.periodic(const Duration(milliseconds: 24), (_) {
        if (!mounted) return;
        bool reachedNewBest = false;
        setState(() {
          // Physics
          _playerY += _velY;
          _velY -= 1.15;
          if (_playerY <= 0) {
            _playerY = 0;
            _velY = 0;
          }

          // Obstacle movement with randomized gaps & speed per block
          _obstacleX -= _obstacleSpeed;
          if (_obstacleX < -0.08) {
            _obstacleX = 1.02 + _rng.nextDouble() * 0.90;
            _obstacleSpeed = 0.017 + _rng.nextDouble() * 0.012;
            _score++;
            if (_score > _highScore) {
              _highScore = _score;
              reachedNewBest = true;
            }
          }

          // Exact visual hitbox collision check
          final pRect = _MiniRunnerPainter.playerRect(_playSize, _playerY);
          final oRect = _MiniRunnerPainter.obstacleRect(_playSize, _obstacleX);
          if (pRect.overlaps(oRect)) {
            _gameOver = true;
            _running = false;
            _loop?.cancel();
          }
        });
        if (reachedNewBest) {
          widget.onNewHighScore(_highScore);
        }
      });
      return;
    }

    if (_playerY <= 1) {
      setState(() {
        _velY = 12.5;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return Container(
      width: double.infinity,
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.aqua),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.videogame_asset_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.skills.distractionGameModeTitle,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontWeight: FontWeight.w800,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
              ),
              Text(
                l10n.skills.distractionGameScore(_score),
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          GestureDetector(
            onTap: _startOrJump,
            child: Container(
              height: 130,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: LogbookColors.panel,
                borderRadius: BorderRadius.circular(LogbookRadii.small),
                border: Border.all(color: LogbookColors.panelLight),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  _playSize = Size(constraints.maxWidth, constraints.maxHeight);
                  return Stack(
                    children: [
                      CustomPaint(
                        size: Size.infinite,
                        painter: _MiniRunnerPainter(
                          playerY: _playerY,
                          obstacleX: _obstacleX,
                        ),
                      ),
                      if (!_running)
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: LogbookColors.ink.withValues(alpha: .82),
                              borderRadius: BorderRadius.circular(
                                LogbookRadii.small,
                              ),
                            ),
                            child: Text(
                              _gameOver
                                  ? l10n.skills.distractionGameOver(_score)
                                  : l10n.skills.distractionGameStart,
                              style: TextStyle(
                                color: _gameOver
                                    ? LogbookColors.coral
                                    : LogbookColors.aqua,
                                fontWeight: FontWeight.w700,
                                fontSize: LogbookFontSizes.textSmall,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.skills.distractionGameHint,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ),
              Text(
                l10n.skills.distractionGameBest(_highScore),
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textTiny,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniRunnerPainter extends CustomPainter {
  const _MiniRunnerPainter({
    required this.playerY,
    required this.obstacleX,
  });

  final double playerY;
  final double obstacleX;

  static Rect playerRect(Size size, double playerY) {
    final groundY = size.height - 22;
    return Rect.fromLTWH(size.width * 0.14, groundY - 24 - playerY, 22, 24);
  }

  static Rect obstacleRect(Size size, double obstacleX) {
    final groundY = size.height - 22;
    return Rect.fromLTWH(size.width * obstacleX, groundY - 26, 16, 26);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height - 22;
    final groundPaint = Paint()
      ..color = LogbookColors.panelLight
      ..strokeWidth = 2;
    canvas.drawLine(Offset(0, groundY), Offset(size.width, groundY), groundPaint);

    // Player
    final pRect = RRect.fromRectAndRadius(
      playerRect(size, playerY),
      const Radius.circular(4),
    );
    canvas.drawRRect(pRect, Paint()..color = LogbookColors.aqua);

    // Obstacle
    final oRect = RRect.fromRectAndRadius(
      obstacleRect(size, obstacleX),
      const Radius.circular(3),
    );
    canvas.drawRRect(oRect, Paint()..color = LogbookColors.coral);
  }

  @override
  bool shouldRepaint(covariant _MiniRunnerPainter oldDelegate) =>
      oldDelegate.playerY != playerY || oldDelegate.obstacleX != obstacleX;
}
