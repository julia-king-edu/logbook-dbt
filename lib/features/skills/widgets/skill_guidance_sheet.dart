import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';
import '../../shared/app_snackbar.dart';
import '../data/predefined_skills.dart';
import '../models/skill_models.dart';
import 'custom_skill_dialog.dart';
import 'mini_runner_game.dart';

part 'guidance_crisis_exercises.dart';
part 'guidance_emotion_exercises.dart';
part 'guidance_mindfulness_exercises.dart';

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

  // Distraction state (math / words)
  int _mathStartVal = 25;
  int _mathSubtrahend = 3;
  int _wordLetterIndex = 0;
  int _wordCategoryIndex = 0;

  // Wise Mind Meditation audio player state
  AudioPlayer? _wiseMindPlayer;
  StreamSubscription<Duration>? _wiseMindPosSub;
  StreamSubscription<Duration>? _wiseMindDurSub;
  StreamSubscription<PlayerState>? _wiseMindStateSub;
  StreamSubscription<void>? _wiseMindCompleteSub;
  Duration _wiseMindPosition = Duration.zero;
  Duration _wiseMindDuration = Duration.zero;
  bool _wiseMindPlaying = false;
  bool _wiseMindLoading = false;
  String? _wiseMindLoadedPath;
  late double _wiseMindVolume = widget.libraryState.wiseMindAudioVolume;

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

  // Problem & Solution Analysis step
  int _problemSolutionStep = 0;

  // PMR state
  int _pmrPhase = 0; // 0: bereit, 1: 5s anspannen, 2: 15s loslassen
  int _pmrRemaining = 0;
  int _pmrBodyPartIndex = 0;

  // Leaves on stream
  final TextEditingController _leafThoughtCtrl = TextEditingController();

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
    } else if (widget.skill.id == 'distraction_math' ||
        widget.skill.id == 'distraction_words') {
      _randomizeDistraction();
    } else if (widget.skill.id == 'wise_mind') {
      _initWiseMindPlayer();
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
        _prosConsControllers[k] = TextEditingController();
      }
    }
  }

  void _randomizeDistraction() {
    final rng = Random();
    _mathStartVal = rng.nextInt(21) + 20;
    _mathSubtrahend = 3 + rng.nextInt(7); // 3..9
    _wordLetterIndex = rng.nextInt(1000);
    _wordCategoryIndex = rng.nextInt(1000);
  }

  void _initWiseMindPlayer() {
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    final player = AudioPlayer();
    _wiseMindPlayer = player;
    player.setReleaseMode(ReleaseMode.stop);
    player.setPlayerMode(PlayerMode.mediaPlayer);
    _wiseMindPosSub = player.onPositionChanged.listen((pos) {
      if (mounted) setState(() => _wiseMindPosition = pos);
    });
    _wiseMindDurSub = player.onDurationChanged.listen((dur) {
      if (mounted && dur > Duration.zero) {
        setState(() => _wiseMindDuration = dur);
      }
    });
    _wiseMindStateSub = player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() => _wiseMindPlaying = state == PlayerState.playing);
      }
    });
    _wiseMindCompleteSub = player.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() {
          _wiseMindPlaying = false;
          _wiseMindPosition = Duration.zero;
        });
      }
    });
    final existingPath = _libraryState.wiseMindAudioPath;
    if (existingPath != null && existingPath.isNotEmpty) {
      _loadWiseMindSource(existingPath);
    }
  }

  Future<bool> _loadWiseMindSource(String path) async {
    final player = _wiseMindPlayer;
    if (player == null) return false;
    final file = File(path);
    if (!file.existsSync()) return false;
    if (mounted) setState(() => _wiseMindLoading = true);
    try {
      await player
          .setSource(DeviceFileSource(file.path))
          .timeout(const Duration(seconds: 5));
      await player.setVolume(_wiseMindVolume);
      final duration = await player
          .getDuration()
          .timeout(const Duration(seconds: 3), onTimeout: () => null);
      _wiseMindLoadedPath = file.path;
      if (mounted) {
        setState(() {
          _wiseMindDuration = duration ?? Duration.zero;
          _wiseMindPosition = Duration.zero;
          _wiseMindPlaying = false;
          _wiseMindLoading = false;
        });
      }
      return true;
    } catch (_) {
      _wiseMindLoadedPath = null;
      if (mounted) setState(() => _wiseMindLoading = false);
      return false;
    }
  }

  @override
  void dispose() {
    _wiseMindPosSub?.cancel();
    _wiseMindDurSub?.cancel();
    _wiseMindStateSub?.cancel();
    _wiseMindCompleteSub?.cancel();
    _wiseMindPlayer?.dispose();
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

  bool get _hasNestedSubScreen =>
      (widget.skill.id == 'sensory_stimuli' && _showAllSensoryItems) ||
      (widget.skill.id == 'wallsits' && _showAllPhysicalItems);

  void _handleNestedBack() {
    setState(() {
      if (widget.skill.id == 'sensory_stimuli' && _showAllSensoryItems) {
        _showAllSensoryItems = false;
      } else if (widget.skill.id == 'wallsits' && _showAllPhysicalItems) {
        _showAllPhysicalItems = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return PopScope(
      canPop: !_hasNestedSubScreen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleNestedBack();
        }
      },
      child: SafeArea(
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
              if (!widget.skill.isCustom &&
                  widget.skill.localizedDescription(l10n).isNotEmpty) ...[
                Text(
                  widget.skill.localizedDescription(l10n),
                  style: TextStyle(
                    color: LogbookColors.mint.withValues(alpha: 0.95),
                    fontSize: LogbookFontSizes.textLarge,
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
      'distraction_math' => _buildDistractionMathMode(l10n),
      'distraction_words' => _buildDistractionWordsMode(l10n),
      'distraction_game' => MiniRunnerGame(
        l10n: l10n,
        initialHighScore: _libraryState.runnerHighScore,
        onNewHighScore: (newBest) async {
          final updated = _libraryState.copyWith(runnerHighScore: newBest);
          _libraryState = updated;
          await widget.onSave(updated);
        },
      ),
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
      'half_smile' => _buildHalfSmileContent(l10n),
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
                  fontSize: LogbookFontSizes.textLarge,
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


  void _updateState(VoidCallback fn) => setState(fn);
}
