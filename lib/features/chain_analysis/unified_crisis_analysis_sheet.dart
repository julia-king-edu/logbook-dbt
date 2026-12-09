import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/crisis_analysis.dart';
import '../../core/models/daily_log.dart';
import '../../core/models/dissociation_entry.dart';
import '../../l10n/app_localizations.dart';
import '../shared/goal_status_widgets.dart';

/// Category chosen for a high-tension (`>= 7`) crisis point.
enum CrisisAnalysisCategory { general, dissociation }

/// Opens a unified crisis-analysis modal that lets the user choose between the
/// general 5-step chain analysis and the dissociation diary questionnaire (or
/// jumps directly to Page 1 when editing an existing entry, with Back returning
/// to the chooser).
Future<void> showUnifiedCrisisAnalysisSheet(
  BuildContext context, {
  required LogbookDatabase database,
  required String crisisKey,
  required int dayKey,
  required int hour,
  required int tension,
  required DateTime occurredAt,
  required String hourLabel,
  required int dayStartHour,
  required bool enableDissociationChoice,
  CrisisAnalysisCategory? initialCategory,
}) async {
  final savedCrisis = await database.loadCrisisAnalysis(crisisKey);
  final savedDissociation = await database.loadDissociationEntryByMillis(
    occurredAt.millisecondsSinceEpoch,
    dayStartHour: dayStartHour,
  );
  if (!context.mounted) return;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _UnifiedCrisisAnalysisWizard(
      database: database,
      crisisKey: crisisKey,
      dayKey: dayKey,
      hour: hour,
      tension: tension,
      occurredAt: occurredAt,
      hourLabel: hourLabel,
      dayStartHour: dayStartHour,
      enableDissociationChoice: enableDissociationChoice,
      initialCategory: initialCategory,
      initialCrisisAnalysis: savedCrisis,
      initialDissociation: savedDissociation,
    ),
  );
}

enum _SheetStage { chooser, general, dissociation }

class _UnifiedCrisisAnalysisWizard extends StatefulWidget {
  const _UnifiedCrisisAnalysisWizard({
    required this.database,
    required this.crisisKey,
    required this.dayKey,
    required this.hour,
    required this.tension,
    required this.occurredAt,
    required this.hourLabel,
    required this.dayStartHour,
    required this.enableDissociationChoice,
    this.initialCategory,
    this.initialCrisisAnalysis,
    this.initialDissociation,
  });

  final LogbookDatabase database;
  final String crisisKey;
  final int dayKey;
  final int hour;
  final int tension;
  final DateTime occurredAt;
  final String hourLabel;
  final int dayStartHour;
  final bool enableDissociationChoice;
  final CrisisAnalysisCategory? initialCategory;
  final CrisisAnalysis? initialCrisisAnalysis;
  final DissociationEntry? initialDissociation;

  @override
  State<_UnifiedCrisisAnalysisWizard> createState() =>
      _UnifiedCrisisAnalysisWizardState();
}

class _UnifiedCrisisAnalysisWizardState
    extends State<_UnifiedCrisisAnalysisWizard> {
  // General questionnaire state (5 pages)
  late final List<TextEditingController> _generalCtrls = List.generate(
    5,
    (index) => TextEditingController(
      text: widget.initialCrisisAnalysis?.answers[index] ?? '',
    ),
  );
  late final List<FocusNode> _generalNodes = List.generate(
    5,
    (_) => FocusNode(),
  );

  // Dissociation questionnaire state (5 pages, 6 text controllers)
  late final TextEditingController _symptomsCtrl = TextEditingController(
    text: widget.initialDissociation?.symptoms ?? '',
  );
  late final TextEditingController _triggersCtrl = TextEditingController(
    text: widget.initialDissociation?.triggers ?? '',
  );
  late final TextEditingController _vulnerabilityCtrl = TextEditingController(
    text: widget.initialDissociation?.vulnerability ?? '',
  );
  late final TextEditingController _earlyWarningsCtrl = TextEditingController(
    text: widget.initialDissociation?.earlyWarnings ?? '',
  );
  late final TextEditingController _skillsTriedCtrl = TextEditingController(
    text: widget.initialDissociation?.skillsTried ?? '',
  );
  late final TextEditingController _dissConsequencesCtrl =
      TextEditingController(
    text: widget.initialDissociation?.consequences ?? '',
  );
  late final List<FocusNode> _dissNodes = List.generate(
    6,
    (_) => FocusNode(),
  );
  late GoalStatus? _skillsHelpful =
      (widget.initialDissociation?.skillsTried.trim().isNotEmpty ?? false)
          ? widget.initialDissociation?.skillsHelpful
          : null;

  late _SheetStage _stage;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    if (!widget.enableDissociationChoice) {
      _stage = _SheetStage.general;
    } else if (widget.initialCategory == CrisisAnalysisCategory.general) {
      _stage = _SheetStage.general;
    } else if (widget.initialCategory == CrisisAnalysisCategory.dissociation) {
      _stage = _SheetStage.dissociation;
    } else {
      _stage = _SheetStage.chooser;
    }
    if (_stage != _SheetStage.chooser) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusCurrentPage();
        }
      });
    }
  }

  @override
  void dispose() {
    for (final ctrl in _generalCtrls) {
      ctrl.dispose();
    }
    for (final node in _generalNodes) {
      node.dispose();
    }
    _symptomsCtrl.dispose();
    _triggersCtrl.dispose();
    _vulnerabilityCtrl.dispose();
    _earlyWarningsCtrl.dispose();
    _skillsTriedCtrl.dispose();
    _dissConsequencesCtrl.dispose();
    for (final node in _dissNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _focusCurrentPage() {
    if (_stage == _SheetStage.general) {
      _generalNodes[_page].requestFocus();
      _generalCtrls[_page].selection = TextSelection.fromPosition(
        TextPosition(offset: _generalCtrls[_page].text.length),
      );
    } else if (_stage == _SheetStage.dissociation) {
      final nodeIndex = switch (_page) {
        0 => 0,
        1 => 1,
        2 => 2,
        3 => 4,
        4 => 5,
        _ => 0,
      };
      final ctrl = switch (_page) {
        0 => _symptomsCtrl,
        1 => _triggersCtrl,
        2 => _vulnerabilityCtrl,
        3 => _skillsTriedCtrl,
        4 => _dissConsequencesCtrl,
        _ => _symptomsCtrl,
      };
      _dissNodes[nodeIndex].requestFocus();
      ctrl.selection = TextSelection.fromPosition(
        TextPosition(offset: ctrl.text.length),
      );
    }
  }

  void _selectCategory(CrisisAnalysisCategory category) {
    setState(() {
      _stage = category == CrisisAnalysisCategory.general
          ? _SheetStage.general
          : _SheetStage.dissociation;
      _page = 0;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusCurrentPage();
      }
    });
  }

  Future<void> _next() async {
    if (_page == 4) {
      if (_stage == _SheetStage.general) {
        await widget.database.saveCrisisAnalysis(
          CrisisAnalysis(
            crisisKey: widget.crisisKey,
            dayKey: widget.dayKey,
            hour: widget.hour,
            tension: widget.tension,
            occurredAt: widget.occurredAt,
            situation: _generalCtrls[0].text.trim(),
            thoughts: _generalCtrls[1].text.trim(),
            feelings: _generalCtrls[2].text.trim(),
            behavior: _generalCtrls[3].text.trim(),
            consequences: _generalCtrls[4].text.trim(),
          ),
        );
        // Preserve any previously written dissociation answers while switching category.
        await widget.database.deactivateDissociationPoint(
          widget.dayKey,
          widget.hour,
          dayStartHour: widget.dayStartHour,
        );
      } else if (_stage == _SheetStage.dissociation) {
        final hasSkills = _skillsTriedCtrl.text.trim().isNotEmpty;
        await widget.database.saveDissociationEntry(
          DissociationEntry(
            dayKey: widget.dayKey,
            hour: widget.hour,
            occurredAt: widget.occurredAt,
            active: true,
            linkedHighTension: true,
            intensity: widget.tension,
            symptoms: _symptomsCtrl.text.trim(),
            triggers: _triggersCtrl.text.trim(),
            vulnerability: _vulnerabilityCtrl.text.trim(),
            earlyWarnings: _earlyWarningsCtrl.text.trim(),
            skillsTried: _skillsTriedCtrl.text.trim(),
            skillsHelpful: hasSkills ? _skillsHelpful : null,
            consequences: _dissConsequencesCtrl.text.trim(),
          ),
        );
      }
      if (!mounted) return;
      Navigator.pop(context);
      return;
    }

    setState(() => _page++);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusCurrentPage();
      }
    });
  }

  void _back() {
    if (_page > 0) {
      setState(() => _page--);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusCurrentPage();
        }
      });
    } else if (widget.enableDissociationChoice) {
      FocusScope.of(context).unfocus();
      setState(() => _stage = _SheetStage.chooser);
    }
  }

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      color: LogbookColors.muted.withValues(alpha: kHintTextOpacity),
      fontSize: LogbookFontSizes.textSmall,
      fontStyle: FontStyle.italic,
    ),
    filled: true,
    fillColor: LogbookColors.editableFieldFill,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LogbookRadii.medium),
      borderSide: BorderSide(color: LogbookColors.panelLight),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(LogbookRadii.medium),
      borderSide: BorderSide(color: LogbookColors.panelLight),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          LogbookPaddings.padLarge,
          LogbookPaddings.padSmall,
          LogbookPaddings.padLarge,
          MediaQuery.viewInsetsOf(context).bottom + LogbookPaddings.padLarge,
        ),
        child: SingleChildScrollView(
          child: switch (_stage) {
            _SheetStage.chooser => _buildChooser(l10n),
            _SheetStage.general => _buildGeneralWizard(l10n),
            _SheetStage.dissociation => _buildDissociationWizard(l10n),
          },
        ),
      ),
    );
  }

  Widget _buildChooser(AppLocalizations l10n) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Icon(Icons.assignment_rounded, color: LogbookColors.aqua),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Text(
              l10n.analysisTypeChooserTitle,
              style: const TextStyle(
                fontSize: LogbookFontSizes.textHuge,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: LogbookGaps.small),
      Text(
        l10n.deferredAnalysisTrigger(widget.hourLabel, widget.tension),
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
          height: 1.35,
        ),
      ),
      const SizedBox(height: LogbookGaps.large),
      _ChooserOptionCard(
        key: const ValueKey('choose_analysis_general'),
        icon: Icons.show_chart_rounded,
        accent: LogbookColors.purple,
        title: l10n.analysisTypeGeneralTitle,
        subtitle: l10n.analysisTypeGeneralSubtitle,
        onTap: () => _selectCategory(CrisisAnalysisCategory.general),
      ),
      const SizedBox(height: LogbookGaps.medium),
      _ChooserOptionCard(
        key: const ValueKey('choose_analysis_dissociation'),
        icon: Icons.blur_on_rounded,
        accent: LogbookColors.amber,
        title: l10n.analysisTypeDissociationTitle,
        subtitle: l10n.analysisTypeDissociationSubtitle,
        onTap: () => _selectCategory(CrisisAnalysisCategory.dissociation),
      ),
    ],
  );

  Widget _buildGeneralWizard(AppLocalizations l10n) {
    final pages = [
      (l10n.stepSituationTitle, l10n.stepSituationQuestion),
      (l10n.stepThoughtsTitle, l10n.stepThoughtsQuestion),
      (l10n.stepFeelingsTitle, l10n.stepFeelingsQuestion),
      (l10n.stepBehaviorTitle, l10n.stepBehaviorQuestion),
      (l10n.stepConsequencesTitle, l10n.stepConsequencesQuestion),
    ];
    final current = pages[_page];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.show_chart_rounded, color: LogbookColors.purple),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.deferredAnalysisTitle,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textHuge,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              '${_page + 1} / ${pages.length}',
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        Text(
          l10n.deferredAnalysisTrigger(widget.hourLabel, widget.tension),
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        LinearProgressIndicator(
          value: (_page + 1) / pages.length,
          backgroundColor: LogbookColors.panelLight,
          color: LogbookColors.aqua,
          minHeight: 4,
          borderRadius: BorderRadius.circular(LogbookRadii.small),
        ),
        const SizedBox(height: LogbookGaps.large),
        Text(
          current.$1,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: LogbookFontSizes.textSmall,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: LogbookGaps.tiny),
        Text(
          current.$2,
          style: const TextStyle(
            fontSize: LogbookFontSizes.textLarge,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        TextField(
          key: ValueKey('general_page_$_page'),
          controller: _generalCtrls[_page],
          focusNode: _generalNodes[_page],
          minLines: 3,
          maxLines: 6,
          textInputAction: _page == pages.length - 1
              ? TextInputAction.done
              : TextInputAction.next,
          onSubmitted: (_) => _next(),
          textCapitalization: TextCapitalization.sentences,
          decoration: _inputDecoration(l10n.analysisInputHint),
        ),
        const SizedBox(height: LogbookGaps.medium),
        _buildWizardActions(l10n, totalPages: pages.length),
      ],
    );
  }

  Widget _buildDissociationWizard(AppLocalizations l10n) {
    const totalPages = 5;
    final sectionTag = switch (_page) {
      0 => l10n.dissociationSymptomsTitle,
      1 => l10n.dissociationTriggersTitle,
      2 => l10n.dissociationVulnerabilityEarlyTitle,
      3 => l10n.dissociationSkillsTriedTitle,
      _ => l10n.stepConsequencesTitle,
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.blur_on_rounded, color: LogbookColors.amber),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.dissociationHeader,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textHuge,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              '${_page + 1} / $totalPages',
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        Text(
          l10n.deferredAnalysisTrigger(widget.hourLabel, widget.tension),
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        LinearProgressIndicator(
          value: (_page + 1) / totalPages,
          backgroundColor: LogbookColors.panelLight,
          color: LogbookColors.aqua,
          minHeight: 4,
          borderRadius: BorderRadius.circular(LogbookRadii.small),
        ),
        const SizedBox(height: LogbookGaps.large),
        Text(
          sectionTag,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: LogbookFontSizes.textSmall,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        if (_page == 0)
          TextField(
            key: const ValueKey('dissociation_symptoms'),
            controller: _symptomsCtrl,
            focusNode: _dissNodes[0],
            minLines: 3,
            maxLines: 5,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _next(),
            textCapitalization: TextCapitalization.sentences,
            decoration: _inputDecoration(l10n.dissociationSymptomsHint),
          )
        else if (_page == 1)
          TextField(
            key: const ValueKey('dissociation_triggers'),
            controller: _triggersCtrl,
            focusNode: _dissNodes[1],
            minLines: 3,
            maxLines: 6,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _next(),
            textCapitalization: TextCapitalization.sentences,
            decoration: _inputDecoration(l10n.dissociationTriggersHint),
          )
        else if (_page == 2) ...[
          Text(
            l10n.dissociationVulnerabilityLabel,
            style: const TextStyle(
              fontSize: LogbookFontSizes.textMedium,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          TextField(
            key: const ValueKey('dissociation_vulnerability'),
            controller: _vulnerabilityCtrl,
            focusNode: _dissNodes[2],
            minLines: 2,
            maxLines: 4,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _dissNodes[3].requestFocus(),
            textCapitalization: TextCapitalization.sentences,
            decoration: _inputDecoration(l10n.dissociationVulnerabilityHint),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            l10n.dissociationEarlyWarningsLabel,
            style: const TextStyle(
              fontSize: LogbookFontSizes.textMedium,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          TextField(
            key: const ValueKey('dissociation_early_warnings'),
            controller: _earlyWarningsCtrl,
            focusNode: _dissNodes[3],
            minLines: 2,
            maxLines: 4,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _next(),
            textCapitalization: TextCapitalization.sentences,
            decoration: _inputDecoration(l10n.dissociationEarlyWarningsHint),
          ),
        ] else if (_page == 3) ...[
          TextField(
            key: const ValueKey('dissociation_skills_tried'),
            controller: _skillsTriedCtrl,
            focusNode: _dissNodes[4],
            minLines: 3,
            maxLines: 5,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _next(),
            textCapitalization: TextCapitalization.sentences,
            onChanged: (text) {
              setState(() {
                if (text.trim().isEmpty) {
                  _skillsHelpful = null;
                }
              });
            },
            decoration: _inputDecoration(l10n.dissociationSkillsTriedHint),
          ),
          const SizedBox(height: LogbookGaps.medium),
          GoalStatusSelector(
            title: l10n.dissociationSkillsHelpfulLabel,
            value: _skillsHelpful,
            enabled: _skillsTriedCtrl.text.trim().isNotEmpty,
            allowPartial: true,
            onChanged: (val) => setState(() => _skillsHelpful = val),
          ),
        ] else ...[
          Text(
            l10n.stepConsequencesQuestion,
            style: const TextStyle(
              fontSize: LogbookFontSizes.textLarge,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          TextField(
            key: const ValueKey('dissociation_consequences'),
            controller: _dissConsequencesCtrl,
            focusNode: _dissNodes[5],
            minLines: 3,
            maxLines: 6,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _next(),
            textCapitalization: TextCapitalization.sentences,
            decoration: _inputDecoration(l10n.analysisInputHint),
          ),
        ],
        const SizedBox(height: LogbookGaps.medium),
        _buildWizardActions(l10n, totalPages: totalPages),
      ],
    );
  }

  Widget _buildWizardActions(
    AppLocalizations l10n, {
    required int totalPages,
  }) =>
      Row(
        children: [
          if (_page > 0 || widget.enableDissociationChoice)
            TextButton(
              onPressed: _back,
              child: Text(
                l10n.back,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
          const Spacer(),
          FilledButton.icon(
            onPressed: _next,
            icon: Icon(
              _page == totalPages - 1
                  ? Icons.check_rounded
                  : Icons.arrow_forward_rounded,
            ),
            label: Text(
              _page == totalPages - 1 ? l10n.finish : l10n.continueAction,
              style: const TextStyle(
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.aqua,
              foregroundColor: LogbookColors.ink,
            ),
          ),
        ],
      );
}

class _ChooserOptionCard extends StatelessWidget {
  const _ChooserOptionCard({
    super.key,
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(LogbookRadii.card),
    onTap: onTap,
    child: Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: accent.withValues(alpha: .55)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: .16),
              borderRadius: BorderRadius.circular(LogbookRadii.small),
            ),
            child: Icon(icon, color: accent),
          ),
          const SizedBox(width: LogbookGaps.medium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: LogbookGaps.small),
          Icon(Icons.chevron_right_rounded, color: LogbookColors.muted),
        ],
      ),
    ),
  );
}
